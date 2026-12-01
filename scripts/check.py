#!/usr/bin/env python3
"""Check the library's files, data and links.

Usage: python3 scripts/check.py
Lists every problem and exits with status 1, or prints "OK".
"""

from __future__ import annotations

import re
import sys
from collections import Counter
from pathlib import Path
from urllib.parse import unquote

import units
from library import (Entry, Library, LoadError, Object, lean_imports, load, module_name,
                     notes, source_allowed, strip_comments)

ID = re.compile(r"^[a-z][a-z0-9_]*$")
LINK = re.compile(r"\]\(([^)\s]+)\)")
ENTRY_KEYS = ["id", "title", "kind", "fields", "formula", "unit_check", "symbols", "constraints",
              "assumes", "does_not_apply_to", "derived_from", "same_effect_as", "related",
              "lean_status", "sources", "review"]
RULE_KEYS = ["sector", "topic", "also_in"]
LIST_KEYS = ["fields", "also_in", "constraints", "assumes", "does_not_apply_to", "derived_from",
             "same_effect_as", "related", "sources"]
OBJECT_KEYS = ["id", "title", "fields", "directions", "parts", "properties", "rules",
               "situations", "results", "missing_rules"]
SITUATION_KEYS = ["id", "title", "conditions", "effects", "other_rules", "results",
                  "missing_rules"]
SECTIONS = ["## What it means", "## Worked example", "## When it works", "## Common mistakes"]
BANNED = [(re.compile(rf"\b{word}\b"), word) for word in
          ("sorry", "admit", "axiom", "native_decide", "unsafe", "implemented_by", "sorryAx")]


class Checker:
    def __init__(self, lib: Library):
        self.lib = lib
        self.errors: list[str] = []
        tax = lib.taxonomy
        self.sectors = tax["sectors"]
        self.fields = tax["fields"]

    def err(self, where: str, message: str) -> None:
        self.errors.append(f"{where}: {message}")

    def run(self) -> list[str]:
        for entry in self.lib.entries.values():
            self.entry(entry)
        for obj in self.lib.objects.values():
            self.object(obj)
        self.names()
        self.loops()
        self.checklists()
        self.links()
        return self.errors

    # --- Rules and results -------------------------------------------------

    def entry(self, e: Entry) -> None:
        where, m = self.lib.rel(e.path), e.meta
        missing = [k for k in ENTRY_KEYS + (RULE_KEYS if e.is_rule else ["object"]) if k not in m]
        if missing:
            self.err(where, f"missing {', '.join(missing)}")
            return
        not_lists = [k for k in LIST_KEYS if k in m and not isinstance(m[k], list)]
        if not_lists:
            self.err(where, f"{', '.join(not_lists)} must be a list")
            return
        if m["id"] != e.id or not ID.match(e.id):
            self.err(where, f"id `{m['id']}` must be snake_case and match its folder name")
        self.allowed(where, "kind", m["kind"], self.lib.taxonomy["kinds"])
        self.allowed(where, "lean_status", m["lean_status"], self.lib.taxonomy["lean_statuses"])
        self.allowed(where, "unit_check", m["unit_check"], self.lib.taxonomy["unit_checks"])
        if not m["fields"]:
            self.err(where, "must list at least one field")
        for f in m["fields"]:
            self.allowed(where, "field", f, self.fields)
        if e.is_rule:
            self.place(where, e)
        else:
            if m["kind"] != "derived":
                self.err(where, "an object's result must have kind `derived`")
            if m["object"] != e.object_id:
                self.err(where, f"object must be `{e.object_id}`")
            if e.id not in self.lib.objects[e.object_id].get("results") \
                    if e.object_id in self.lib.objects else True:
                self.err(where, "isn't listed in its object's results")
        if not m["assumes"]:
            self.err(where, "must say what it assumes")
        self.symbols(where, m)
        self.sources(where, m)
        review = m["review"] if isinstance(m["review"], dict) else {}
        for key in ("physics", "lean_meaning"):
            self.allowed(where, f"review.{key}", review.get(key),
                         self.lib.taxonomy["review_statuses"])
        for key in ("derived_from", "same_effect_as", "related"):
            for other in m[key]:
                if other not in self.lib.entries or other == e.id:
                    self.err(where, f"{key} has `{other}`, which isn't another library entry")
        if not e.note.is_file():
            self.err(where, f"missing note `{e.note.name}`")
        else:
            text = e.note.read_text(encoding="utf-8")
            for section in SECTIONS:
                if not re.search(rf"^{section}$", text, re.M):
                    self.err(where, f"the note has no `{section}` section")
        self.lean(where, e)

    def place(self, where: str, e: Entry) -> None:
        sector, topic = e.path.parents[1].name, e.path.parent.name
        if (e.meta["sector"], e.meta["topic"]) != (sector, topic):
            self.err(where, f"sector and topic must match its folders (`{sector}/{topic}`)")
        if topic not in self.sectors.get(sector, {}).get("topics", {}):
            self.err(where, f"`{sector}/{topic}` isn't in taxonomy.yaml")
        for other in e.meta["also_in"]:
            self.allowed(where, "also_in sector", other, self.sectors)
            if other == sector:
                self.err(where, "also_in must not repeat its main sector")

    def allowed(self, where: str, what: str, value, options) -> None:
        if not isinstance(value, str) or value not in options:
            self.err(where, f"{what} `{value}` isn't allowed")

    def symbols(self, where: str, m: dict) -> None:
        symbols = m["symbols"]
        if not isinstance(symbols, dict) or not symbols:
            self.err(where, "must list its symbols")
            return
        for name, info in symbols.items():
            if not isinstance(info, dict) or not info.get("meaning") or not info.get("unit"):
                self.err(where, f"symbol `{name}` needs a meaning and a unit")
                return
        if m["unit_check"] != "automatic":
            return
        try:
            units.check(m["formula"], {n: s["unit"] for n, s in symbols.items()})
            unused = set(symbols) - units.names_in(m["formula"])
            if unused:
                self.err(where, f"symbols not in the formula: {', '.join(sorted(unused))}")
        except units.UnitError as exc:
            self.err(where, f"unit check failed: {exc}")

    def sources(self, where: str, m: dict) -> None:
        if not m["sources"]:
            self.err(where, "needs at least one source")
        for source in m["sources"]:
            if not isinstance(source, dict) or not source.get("supports"):
                self.err(where, "each source needs a url and what it supports")
            elif not source_allowed(source.get("url", ""), self.lib.source_hosts,
                                    self.lib.source_pages):
                self.err(where, f"source `{source.get('url')}` isn't approved")

    def lean(self, where: str, e: Entry) -> None:
        derived, status = e.meta["kind"] == "derived", e.meta["lean_status"]
        formula, proof = e.path / "Formula.lean", e.path / "Proof.lean"
        if derived and status == "stated":
            self.err(where, "a derived entry must be `proved` or `not_proved_yet`")
        if not derived and status != "stated":
            self.err(where, "only derived entries can be `proved` or `not_proved_yet`")
        if (status == "proved") != proof.is_file():
            self.err(where, "must have Proof.lean if, and only if, it's `proved`")
        if not formula.is_file():
            self.err(where, "missing Formula.lean")
            return
        for path in (formula, proof):
            if not path.is_file():
                continue
            code = strip_comments(path.read_text(encoding="utf-8"))
            for pattern, word in BANNED:
                if pattern.search(code):
                    self.err(where, f"{path.name} uses banned `{word}`")
            if not re.search(rf"^namespace Phybook\.{e.id}$", code, re.M):
                self.err(where, f"{path.name} must use `namespace Phybook.{e.id}`")
        code = strip_comments(formula.read_text(encoding="utf-8"))
        needed = [(r"\bdef formula\b", "def formula")]
        if derived:
            needed += [(r"\bdef assumptions\b", "def assumptions"),
                       (r"\babbrev statement\s*:\s*Prop\s*:=[\s\S]*\bassumptions\b"
                        r"[\s\S]*→[\s\S]*\bformula\b",
                        "abbrev statement : Prop := ... assumptions ... → formula ...")]
        for pattern, text in needed:
            if not re.search(pattern, code):
                self.err(where, f"Formula.lean needs `{text}`")
        if proof.is_file():
            code = strip_comments(proof.read_text(encoding="utf-8"))
            if not re.search(r"\btheorem proof\s*:\s*statement\b", code):
                self.err(where, "Proof.lean needs `theorem proof : statement`")
            if not re.search(r"\btheorem assumptions_possible\s*:\s*∃[^=]*?,\s*"
                             r"(?:Nonempty\s*\(\s*)?assumptions\b", code):
                self.err(where, "Proof.lean needs "
                                "`theorem assumptions_possible : ∃ ..., assumptions ...`")
            own = module_name(self.lib, formula)
            if not re.search(rf"^public import {re.escape(own)}$", code, re.M):
                self.err(where, "Proof.lean must import its own Formula.lean")
        imports, listed = lean_imports(e), set(e.meta["derived_from"])
        if imports != listed:
            self.err(where, "derived_from doesn't match the Lean imports (only in Lean: "
                            f"{sorted(imports - listed)}, only in derived_from: "
                            f"{sorted(listed - imports)})")
        for other in sorted(imports | listed):
            found = self.lib.entries.get(other)
            if found and found.meta.get("lean_status") == "not_proved_yet":
                self.err(where, f"relies on `{other}`, which isn't proved yet")

    # --- Objects -----------------------------------------------------------

    def object(self, o: Object) -> None:
        where, m = self.lib.rel(o.path), o.meta
        missing = [k for k in OBJECT_KEYS if k not in m]
        if missing:
            self.err(where, f"missing {', '.join(missing)}")
            return
        if m["id"] != o.id or not ID.match(o.id):
            self.err(where, f"id `{m['id']}` must be snake_case and match its folder name")
        if not o.note.is_file():
            self.err(where, f"missing note `{o.note.name}`")
        if not m["directions"]:
            self.err(where, "must state its directions and signs")
        if not m["fields"]:
            self.err(where, "must list at least one field")
        for f in o.get("fields"):
            self.allowed(where, "field", f, self.fields)
        for part in o.get("parts"):
            if part not in self.lib.objects:
                self.err(where, f"part `{part}` isn't in the library")
        for name, info in (m["properties"] or {}).items():
            if not isinstance(info, dict) or not info.get("meaning") or not info.get("unit"):
                self.err(where, f"property `{name}` needs a meaning and a unit")
                continue
            try:
                units.unit(info["unit"])
            except units.UnitError as exc:
                self.err(where, f"property `{name}`: {exc}")
        self.rules_exist(where, o.get("rules"))
        self.results_exist(where, o, o.get("results"))
        used = set()
        for s in o.situations:
            used |= self.situation(where, o, s)
        unused = set(o.get("results")) - used
        if unused:
            self.err(where, f"results not used in any situation: {', '.join(sorted(unused))}")
        listed = {s.get("id") for s in o.situations}
        for path in sorted((o.path / "situations").glob("*.md")):
            if path.stem not in listed:
                self.err(where, f"situation note `{path.name}` isn't in object.yaml")

    def situation(self, where: str, o: Object, s: dict) -> set[str]:
        missing = [k for k in SITUATION_KEYS if k not in s]
        if missing:
            self.err(where, f"situation `{s.get('id')}` is missing {', '.join(missing)}")
            return set()
        where = f"{where}, situation `{s['id']}`"
        if not ID.match(str(s["id"])) or not str(s["id"]).startswith(o.id + "_"):
            self.err(where, f"its id must start with `{o.id}_`")
        if not o.situation_note(s).is_file():
            self.err(where, "its note is missing")
        if not s["conditions"]:
            self.err(where, "must list its conditions")
        effects = s["effects"] or []
        names = [str(x.get("name", "")).strip().lower() for x in effects]
        for name, count in Counter(names).items():
            if count > 1:
                self.err(where, f"effect `{name}` is listed {count} times")
        main = set()
        for effect in effects:
            if not all(effect.get(k) for k in ("name", "direction")):
                self.err(where, "each effect needs a name and a direction")
            rule = effect.get("calculate_with")
            if not rule and not s["missing_rules"]:
                self.err(where, f"effect `{effect.get('name')}` has no rule, "
                                "and no missing rule is listed")
            if rule:
                main.add(rule)
            self.rules_exist(where, ([rule] if rule else [])
                             + (effect.get("also_described_by") or []))
        for effect in effects:
            for other in effect.get("also_described_by") or []:
                if other in main:
                    self.err(where, f"`{other}` describes `{effect.get('name')}`, "
                                    "so it can't be a separate effect too")
        for rule in sorted(main):
            same = set(self.lib.entries[rule].get("same_effect_as")) \
                if rule in self.lib.entries else set()
            for other in sorted(main & same):
                self.err(where, f"`{rule}` and `{other}` describe the same effect")
        self.rules_exist(where, s["other_rules"] or [])
        self.results_exist(where, o, s["results"] or [])
        for result in s["results"] or []:
            if result not in o.get("results"):
                self.err(where, f"result `{result}` isn't listed in the object's results")
        return set(s["results"] or [])

    def rules_exist(self, where: str, ids: list[str]) -> None:
        for i in ids:
            if i not in self.lib.rules:
                self.err(where, f"uses `{i}`, which isn't a rule in the library. "
                                "List known gaps under missing_rules")

    def results_exist(self, where: str, o: Object, ids: list[str]) -> None:
        for i in ids:
            entry = self.lib.results.get(i)
            if entry is None or entry.object_id != o.id:
                self.err(where, f"result `{i}` doesn't exist for this object")
            elif not i.startswith(o.id + "_"):
                self.err(where, f"result id `{i}` must start with `{o.id}_`")

    # --- The whole library -------------------------------------------------

    def names(self) -> None:
        for i in self.lib.duplicates:
            self.err(i, "this id is used more than once")
        ids = Counter(list(self.lib.entries) + list(self.lib.objects)
                      + [str(s.get("id")) for o in self.lib.objects.values()
                         for s in o.situations])
        for i, count in ids.items():
            if count > 1:
                self.err(i, f"this id is used {count} times")
        stems: dict[str, list[str]] = {}
        for path in notes(self.lib.root):
            stems.setdefault(path.stem.lower(), []).append(self.lib.rel(path))
        for stem, paths in stems.items():
            if len(paths) > 1:
                self.err(stem, f"several notes have this name: {', '.join(paths)}")
        for topic_dir in sorted(self.lib.root.glob("physics/*/*/")):
            if not any(topic_dir.glob("*/meta.yaml")):
                self.err(self.lib.rel(topic_dir), "this topic folder has no rules")

    def loops(self) -> None:
        self.find_loops({i: e.get("derived_from") for i, e in self.lib.entries.items()},
                        "derived_from")
        self.find_loops({i: o.get("parts") for i, o in self.lib.objects.items()}, "parts")

    def find_loops(self, graph: dict[str, list[str]], what: str) -> None:
        finished: set[str] = set()

        def visit(node: str, trail: list[str]) -> None:
            if node in trail:
                loop = trail[trail.index(node):] + [node]
                self.err(node, f"loop in {what}: {' → '.join(loop)}")
            elif node not in finished:
                for other in graph.get(node, []):
                    visit(other, trail + [node])
                finished.add(node)

        for start in graph:
            visit(start, [])

    def checklists(self) -> None:
        for sector in self.sectors:
            if sector not in self.lib.checklists:
                self.err(f"physics/{sector}", "missing checklist.yaml")
        listed: set[str] = set()
        for sector, data in self.lib.checklists.items():
            where = f"physics/{sector}/checklist.yaml"
            if sector not in self.sectors:
                self.err(where, "this sector isn't in taxonomy.yaml")
                continue
            if data.get("status") not in ("agreed", "not_agreed_yet"):
                self.err(where, "status must be `agreed` or `not_agreed_yet`")
            for item in data.get("rules") or []:
                self.checklist_item(where, sector, item, listed)
        for i in sorted(set(self.lib.rules) - listed):
            self.err(self.lib.rel(self.lib.rules[i].path), "isn't on its sector's checklist")

    def checklist_item(self, where: str, sector: str, item: dict, listed: set[str]) -> None:
        i = item.get("id")
        if i in listed:
            self.err(where, f"`{i}` is listed more than once")
        listed.add(i)
        status = item.get("status")
        self.allowed(where, f"`{i}` status", status, self.lib.taxonomy["checklist_statuses"])
        self.allowed(where, f"`{i}` kind", item.get("kind"), self.lib.taxonomy["kinds"])
        self.allowed(where, f"`{i}` topic", item.get("topic"), self.sectors[sector]["topics"])
        rule = self.lib.rules.get(i)
        if rule is None:
            if status == "done":
                self.err(where, f"`{i}` is marked done, but it doesn't exist")
            return
        for key, actual in (("kind", rule.meta.get("kind")), ("topic", rule.meta.get("topic"))):
            if item.get(key) != actual:
                self.err(where, f"`{i}` has a different {key} in its meta.yaml")
        if rule.path.parents[1].name != sector:
            self.err(where, f"`{i}` is stored in another sector")
        finished = rule.meta.get("lean_status") in ("stated", "proved")
        if status == "done" and not finished:
            self.err(where, f"`{i}` is marked done, but its Lean work isn't finished")
        if status == "planned":
            self.err(where, f"`{i}` exists, so it can't still be `planned`")

    def links(self) -> None:
        pages = notes(self.lib.root)
        for name in ("README.md", "CHANGELOG.md"):
            if (self.lib.root / name).is_file():
                pages.append(self.lib.root / name)
        for page in pages:
            text = page.read_text(encoding="utf-8")
            text = re.sub(r"```.*?```|`[^`\n]*`", "", text, flags=re.S)
            if "[[" in text:
                self.err(self.lib.rel(page), "use normal Markdown links, not [[wiki links]]")
            for target in LINK.findall(text):
                if target.startswith(("http://", "https://", "#", "mailto:")):
                    continue
                if not (page.parent / unquote(target.split("#")[0])).exists():
                    self.err(self.lib.rel(page), f"broken link `{target}`")


def check(root: Path | None = None) -> list[str]:
    try:
        lib = load(root) if root else load()
    except LoadError as exc:
        return [str(exc)]
    return Checker(lib).run()


def main() -> int:
    errors = check()
    if errors:
        print(f"{len(errors)} problem(s) found:")
        for error in errors:
            print(f"  - {error}")
        return 1
    lib = load()
    print(f"OK: {len(lib.rules)} rules, {len(lib.objects)} objects, {len(lib.results)} results.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
