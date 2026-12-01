"""Check that both sides of a simple formula have the same SI units.

Supported: numbers, pi, + - * / **, sqrt, abs, min, max, and exp, log, sin,
cos, tan, asin, acos, atan, sinh, cosh and tanh of plain numbers. Separate
several formulas with ";". Anything else raises UnitError, so it must be
marked `unit_check: manual`.

Angles, turns and other pure numbers have no dimension. This means the check
can't notice a missing factor such as 1/2, or turns used instead of radians.
"""

from __future__ import annotations

import ast
from fractions import Fraction

BASE = ("m", "kg", "s", "A", "K", "mol", "cd")
Dim = tuple  # one exponent for each unit in BASE
NONE: Dim = (Fraction(0),) * 7


class UnitError(Exception):
    """The units don't match, or the formula can't be checked."""


def _dim(**exps: int) -> Dim:
    return tuple(Fraction(exps.get(b, 0)) for b in BASE)


UNITS: dict[str, Dim] = {b: _dim(**{b: 1}) for b in BASE}
UNITS.update({
    "rad": NONE, "sr": NONE, "rev": NONE, "dB": NONE,
    "Hz": _dim(s=-1), "Bq": _dim(s=-1),
    "N": _dim(kg=1, m=1, s=-2), "Pa": _dim(kg=1, m=-1, s=-2),
    "J": _dim(kg=1, m=2, s=-2), "W": _dim(kg=1, m=2, s=-3),
    "C": _dim(A=1, s=1), "V": _dim(kg=1, m=2, s=-3, A=-1),
    "ohm": _dim(kg=1, m=2, s=-3, A=-2), "S": _dim(kg=-1, m=-2, s=3, A=2),
    "F": _dim(kg=-1, m=-2, s=4, A=2), "H": _dim(kg=1, m=2, s=-2, A=-2),
    "T": _dim(kg=1, s=-2, A=-1), "Wb": _dim(kg=1, m=2, s=-2, A=-1),
    "Gy": _dim(m=2, s=-2), "Sv": _dim(m=2, s=-2),
})
PLAIN_FUNCTIONS = {"exp", "log", "sin", "cos", "tan", "asin", "acos", "atan",
                   "sinh", "cosh", "tanh"}


def _mul(a: Dim, b: Dim, sign: int = 1) -> Dim:
    return tuple(x + sign * y for x, y in zip(a, b))


def _pow(a: Dim, n: Fraction) -> Dim:
    return tuple(x * n for x in a)


def _parse(text: str) -> ast.expr:
    try:
        return ast.parse(text.strip().replace("^", "**"), mode="eval").body
    except SyntaxError as exc:
        raise UnitError(f"can't read `{text.strip()}`") from exc


def _number(node: ast.expr) -> Fraction | None:
    """The exact value of a number such as 2, -1, 0.5 or 3/2, if it is one."""
    if isinstance(node, ast.Constant) and type(node.value) in (int, float):
        return Fraction(str(node.value))
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, (ast.USub, ast.UAdd)):
        value = _number(node.operand)
        if value is None:
            return None
        return -value if isinstance(node.op, ast.USub) else value
    if isinstance(node, ast.BinOp):
        a, b = _number(node.left), _number(node.right)
        if a is None or b is None:
            return None
        if isinstance(node.op, ast.Div) and b != 0:
            return a / b
        if isinstance(node.op, ast.Mult):
            return a * b
        if isinstance(node.op, ast.Add):
            return a + b
        if isinstance(node.op, ast.Sub):
            return a - b
    return None


def _walk(node: ast.expr, names: dict[str, Dim]) -> Dim | None:
    """Find a formula's dimension. None means zero, which fits any unit."""
    value = _number(node)
    if value is not None:
        return None if value == 0 else NONE
    if isinstance(node, ast.Name):
        if node.id in names:
            return names[node.id]
        if node.id == "pi":
            return NONE
        raise UnitError(f"unknown name `{node.id}`")
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, (ast.USub, ast.UAdd)):
        return _walk(node.operand, names)
    if isinstance(node, ast.BinOp):
        if isinstance(node.op, ast.Pow):
            return _power(node, names)
        left, right = _walk(node.left, names), _walk(node.right, names)
        if isinstance(node.op, (ast.Add, ast.Sub)):
            return _same([left, right], "added or subtracted")
        if isinstance(node.op, ast.Mult):
            return None if left is None or right is None else _mul(left, right)
        if isinstance(node.op, ast.Div):
            if right is None:
                raise UnitError("division by zero")
            return None if left is None else _mul(left, right, -1)
    if (isinstance(node, ast.Call) and isinstance(node.func, ast.Name)
            and not node.keywords and node.args):
        return _call(node.func.id, [_walk(a, names) for a in node.args])
    raise UnitError("this kind of formula isn't supported; use `unit_check: manual`")


def _power(node: ast.BinOp, names: dict[str, Dim]) -> Dim | None:
    base, exponent = _walk(node.left, names), _number(node.right)
    if exponent is not None:
        return None if base is None else _pow(base, exponent)
    if (base or NONE) != NONE or (_walk(node.right, names) or NONE) != NONE:
        raise UnitError("a power that isn't a fixed number needs plain numbers")
    return NONE


def _call(name: str, args: list[Dim | None]) -> Dim | None:
    if name in ("min", "max"):
        return _same(args, f"used in `{name}`")
    if len(args) != 1:
        raise UnitError(f"`{name}` takes one value")
    if name == "sqrt":
        return None if args[0] is None else _pow(args[0], Fraction(1, 2))
    if name == "abs":
        return args[0]
    if name in PLAIN_FUNCTIONS:
        if (args[0] or NONE) != NONE:
            raise UnitError(f"`{name}` needs a plain number, not {show(args[0])}")
        return NONE
    raise UnitError(f"unknown function `{name}`")


def _same(dims: list[Dim | None], action: str) -> Dim | None:
    known = [d for d in dims if d is not None]
    for d in known[1:]:
        if d != known[0]:
            raise UnitError(f"{show(known[0])} and {show(d)} can't be {action}")
    return known[0] if known else None


def show(dim: Dim) -> str:
    parts = [b if e == 1 else f"{b}^{e}" for b, e in zip(BASE, dim) if e]
    return "*".join(parts) or "1"


def unit(text: str) -> Dim:
    """Turn a unit such as "N*s^2/m" into a dimension. Use "1" for none."""
    result = _walk(_parse(str(text)), UNITS)
    if result is None:
        raise UnitError(f"`{text}` isn't a unit")
    return result


def check(formula: str, symbol_units: dict[str, str]) -> None:
    """Raise UnitError unless the units match in every equation."""
    names = {name: unit(u) for name, u in symbol_units.items()}
    for equation in formula.split(";"):
        sides = equation.split("=")
        if len(sides) < 2 or any(c in equation for c in "<>!"):
            raise UnitError(f"`{equation.strip()}` isn't an equation")
        _same([_walk(_parse(side), names) for side in sides], "equal")


def names_in(formula: str) -> set[str]:
    """The symbols used in a formula, not counting functions or pi."""
    found: set[str] = set()
    for equation in formula.split(";"):
        for side in equation.split("="):
            tree = _parse(side)
            functions = {id(n.func) for n in ast.walk(tree) if isinstance(n, ast.Call)}
            found |= {n.id for n in ast.walk(tree)
                      if isinstance(n, ast.Name) and id(n) not in functions}
    return found - {"pi"}
