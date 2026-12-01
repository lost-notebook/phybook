import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import units
from units import UnitError, check, unit


class UnitTests(unittest.TestCase):
    def ok(self, formula, **symbols):
        check(formula, symbols)

    def bad(self, formula, **symbols):
        with self.assertRaises(UnitError):
            check(formula, symbols)

    def test_derived_units(self):
        self.assertEqual(unit("N"), unit("kg*m/s^2"))
        self.assertEqual(unit("W"), unit("V*A"))
        self.assertEqual(unit("ohm"), unit("V/A"))
        self.assertEqual(unit("F"), unit("C/V"))
        self.assertEqual(unit("H"), unit("V*s/A"))
        self.assertEqual(unit("T"), unit("N/(A*m)"))
        self.assertEqual(unit("Wb"), unit("V*s"))
        self.assertEqual(unit("S"), unit("1/ohm"))
        self.assertEqual(unit("rad/s"), unit("Hz"))
        self.assertEqual(unit("1"), units.NONE)

    def test_correct_formulas(self):
        self.ok("F = m * a", F="N", m="kg", a="m/s^2")
        self.ok("v = sqrt(T / (2 * rho * A))", v="m/s", T="N", rho="kg/m^3", A="m^2")
        self.ok("T = C * rho * n**2 * D**4", T="N", C="1", rho="kg/m^3", n="rev/s", D="m")
        self.ok("K = m * v**2 / 2 ; p = m * v", K="J", p="kg*m/s", m="kg", v="m/s")
        self.ok("N = N0 * exp(-t / tau)", N="1", N0="1", t="s", tau="s")
        self.ok("F = 0", F="N")
        self.ok("F - W = 0", F="N", W="N")
        self.ok("r = (p1 / p2)**(1 - 1 / g)", r="1", p1="Pa", p2="Pa", g="1")
        self.ok("f = min(a, b)", f="N", a="N", b="N")

    def test_wrong_formulas(self):
        self.bad("F = m * v", F="N", m="kg", v="m/s")
        self.bad("F = m + a", F="N", m="kg", a="m/s^2")
        self.bad("y = sin(x)", y="1", x="m")
        self.bad("y = x**z", y="m", x="m", z="1")
        self.bad("P = T * sqrt(T / (rho * A**2))", P="W", T="N", rho="kg/m^3", A="m^2")
        self.bad("f = max(a, b)", f="N", a="N", b="J")

    def test_one_wrong_equation_is_enough(self):
        self.bad("K = m * v**2 / 2; p = m * v**2", K="J", p="kg*m/s", m="kg", v="m/s")

    def test_unsupported_formulas(self):
        self.bad("F = q")
        self.bad("F", F="N")
        self.bad("F <= N", F="N", N="N")
        self.bad("F = diff(p, t)", F="N", p="kg*m/s", t="s")
        self.bad("F = x[0]", F="N", x="N")
        self.bad("F = (", F="N")
        self.bad("F = m", F="N", m="pound")

    def test_names(self):
        self.assertEqual(units.names_in("v = sqrt(2 * pi * h) ; a = b"),
                         {"v", "h", "a", "b"})


if __name__ == "__main__":
    unittest.main()
