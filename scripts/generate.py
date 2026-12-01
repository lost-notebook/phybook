#!/usr/bin/env python3
"""Update the generated parts of every note: tags, facts and links.

Usage: python3 scripts/generate.py          update the notes
       python3 scripts/generate.py --check  list out-of-date notes, change nothing

Generated text goes between BEGIN GENERATED and END GENERATED comments, and
tags go in the properties at the top. Everything else is handwritten and is
never changed. Missing home, sector, topic and field notes are created.
"""

from __future__ import annotations

import os
import re
import sys
from pathlib import Path

from library import Entry, Library, LoadError, Object, load, situation_rules

BLOCK = "<!-- BEGIN GENERATED: {0} -->\n{1}\n<!-- END GENERATED: {0} -->"
PROPERTIES = re.compile(r"\A---\n.*?\n---\n+", re.S)
KINDS = {"law": "Law", "definition": "Definition", "derived": "Derived formula",
         "experimental": "Experimental formula"}
LEAN = {"stated": "Stated, not proved", "proved": "Proved from its stated assumptions",
        "not_proved_yet": "Not proved yet"}
REVIEW = {"pending": "pending", "approved": "approved", "changes_requested": "changes requested"}
PRIORITIES = ["essential", "high", "medium", "low"]


def put_block(text: str, name: str, body: str, at_end: bool) -> str:
    """Replace a generated block. If it's missing, add it."""
    block = BLOCK.format(name, body.strip())
    pattern = re.compile(rf"<!-- BEGIN GENERATED: {name} -->.*?<!-- END GENERATED: {name} -->",
                         re.S)
    if pattern.search(text):
        return pattern.sub(lambda _: block, text, count=1)
    if at_end:
        return text.rstrip("\n") + "\n\n" + block + "\n"
    title, _, rest = text.partition("\n")
    return f"{title}\n\n{block}\n\n{rest.lstrip(chr(10))}".rstrip("\n") + "\n"


def put_tags(text: str, tags: list[str]) -> str:
    body = PROPERTIES.sub("", text, count=1)
    return "---\ntags: [" + ", ".join(tags) + "]\n---\n\n" + body.lstrip("\n")


def cell(value) -> str:
    return str(value).replace("|", "\\|").replace("\n", " ")


class Generator:
    def __init__(self, lib: Library):
        self.lib = lib
        self.root = lib.root
        self.sectors = lib.taxonomy["sectors"]
        self.fields = lib.taxonomy["fields"]
        self.output: dict[Path, str] = {}

    # --- Paths and links ---------------------------------------------------

    def sector_note(self, sector: str) -> Path:
        return self.root / "physics" / sector / f"{sector}.md"

    def topic_note(self, sector: str, topic: str) -> Path:
        return self.root / "physics" / sector / topic / f"{topic}.md"

    def field_note(self, name: str) -> Path:
        return self.root / "fields" / f"field_{name}.md"

    def link(self, page: Path, target: Path, title: str) -> str:
        path = os.path.relpath(target, page.parent).replace(os.sep, "/")
        return f"[{title}]({path})"

    def entry_link(self, page: Path, i: str) -> str:
        entry = self.lib.entries.get(i)
        return self.link(page, entry.note, entry.meta["title"]) if entry else f"`{i}`"

    def object_link(self, page: Path, i: str) -> str:
        obj = self.lib.objects.get(i)
        return self.link(page, obj.note, obj.meta["title"]) if obj else f"`{i}`"

    def entry_links(self, page: Path, ids: list[str]) -> str:
        return ", ".join(self.entry_link(page, i) for i in ids)

    def by_title(self, ids) -> list[str]:
        return sorted(ids, key=lambda i: self.lib.entries[i].meta["title"].lower())

    # --- Writing notes -----------------------------------------------------

    def save(self, path: Path, tags: list[str], blocks: list[tuple[str, str, bool]],
             default: str | None = None) -> None:
        if path.is_file():
            text = path.read_text(encoding="utf-8")
        elif default is not None:
            text = default
        else:
            return  # check.py reports missing handwritten notes
        body = PROPERTIES.sub("", text, count=1).lstrip("\n")
        for name, content, at_end in blocks:
            body = put_block(body, name, content, at_end)
        self.output[path] = put_tags(body, tags)

    def run(self) -> dict[Path, str]:
        for entry in self.lib.entries.values():
            self.entry(entry)
        for obj in self.lib.objects.values():
            self.object(obj)
            for situation in obj.situations:
                self.situation(obj, situation)
        for sector, info in self.sectors.items():
            self.sector(sector, info)
        for name, info in self.fields.items():
            self.field(name, info)
        self.books()
        self.home()
        return self.output

    # --- Rules and results -------------------------------------------------

    def entry(self, e: Entry) -> None:
        m, page = e.meta, e.note
        lines = [f"**{KINDS[m['kind']]}**", "", "```text",
                 *[part.strip() for part in m["formula"].split(";")], "```", "",
                 "| Symbol | Meaning | Unit |", "|---|---|---|"]
        lines += [f"| `{cell(n)}` | {cell(s['meaning'])} | {self.unit(s['unit'])} |"
                  for n, s in m["symbols"].items()]
        lines.append("")
        for label, key in (("Conditions", "constraints"), ("Assumes", "assumes"),
                           ("Doesn't apply to", "does_not_apply_to")):
            if m[key]:
                values = [f"`{v}`" if key == "constraints" else str(v) for v in m[key]]
                lines.append(f"- **{label}:** {'; '.join(values)}")
        files = [self.link(page, e.path / name, name)
                 for name in ("Formula.lean", "Proof.lean") if (e.path / name).is_file()]
        lines.append(f"- **Lean:** {LEAN[m['lean_status']]} ({', '.join(files)})")
        checked = "checked automatically" if m["unit_check"] == "automatic" \
            else "need checking by a person"
        lines.append(f"- **Units:** {checked}")
        lines.append(f"- **Human review:** physics {REVIEW[m['review']['physics']]}, "
                     f"Lean meaning {REVIEW[m['review']['lean_meaning']]}")
        kind = "rule" if e.is_rule else "result"
        self.save(page, [kind, m["kind"]],
                  [("facts", "\n".join(lines), False), ("links", self.entry_connections(e), True)])

    def unit(self, text: str) -> str:
        return "none" if str(text) == "1" else f"`{cell(text)}`"

    def entry_connections(self, e: Entry) -> str:
        m, page, lines = e.meta, e.note, ["## Connections", ""]
        if e.is_rule:
            sector, topic = m["sector"], m["topic"]
            lines.append("- **Topic:** " + self.link(
                page, self.topic_note(sector, topic), self.sectors[sector]["topics"][topic]))
            if m["also_in"]:
                lines.append("- **Also in:** " + ", ".join(
                    self.link(page, self.sector_note(s), self.sectors[s]["name"])
                    for s in m["also_in"]))
        else:
            lines.append("- **Object:** " + self.object_link(page, e.object_id))
        lines.append("- **Fields:** " + ", ".join(
            self.link(page, self.field_note(f), self.fields[f]["name"]) for f in m["fields"]))
        entries = self.lib.entries.items()
        groups = [
            ("Builds on", m["derived_from"]),
            ("Used to derive", [i for i, x in entries
                                if x.is_rule and e.id in x.get("derived_from")]),
            ("Used in results", [i for i, x in entries
                                 if not x.is_rule and e.id in x.get("derived_from")]),
            ("Describes the same effect as", self.both_ways(e, "same_effect_as")),
            ("Related", self.both_ways(e, "related")),
        ]
        for label, ids in groups:
            if ids:
                lines.append(f"- **{label}:** {self.entry_links(page, ids)}")
        situations, objects = [], []
        for obj in self.lib.objects.values():
            for s in obj.situations:
                if e.id in situation_rules(s) or e.id in (s.get("results") or []):
                    situations.append(self.link(page, obj.situation_note(s),
                                                f"{obj.meta['title']}: {s['title']}"))
            if e.is_rule and e.id in self.lib.object_rules(obj):
                objects.append(self.object_link(page, obj.id))
        if situations:
            lines.append(f"- **Situations:** {', '.join(situations)}")
        if objects:
            lines.append(f"- **Objects:** {', '.join(objects)}")
        lines += ["", "## Sources", ""]
        lines += [f"- <{s['url']}>: {s['supports']}" for s in m["sources"]]
        return "\n".join(lines)

    def both_ways(self, e: Entry, key: str) -> list[str]:
        ids = list(e.get(key)) + [i for i, x in self.lib.entries.items() if e.id in x.get(key)]
        return list(dict.fromkeys(ids))

    # --- Objects -----------------------------------------------------------

    def object(self, o: Object) -> None:
        m, page = o.meta, o.note
        facts = [f"**Directions and signs:** {m['directions']}", ""]
        if m["properties"]:
            facts += ["| Property | Meaning | Unit |", "|---|---|---|"]
            facts += [f"| `{cell(n)}` | {cell(p['meaning'])} | {self.unit(p['unit'])} |"
                      for n, p in m["properties"].items()]
        lines = ["## Connections", ""]
        if o.get("parts"):
            lines.append("- **Parts:** " + ", ".join(
                self.object_link(page, p) for p in o.get("parts")))
        used_in = [i for i, x in self.lib.objects.items() if o.id in x.get("parts")]
        if used_in:
            lines.append("- **Part of:** " + ", ".join(self.object_link(page, i) for i in used_in))
        lines.append("- **Fields:** " + ", ".join(
            self.link(page, self.field_note(f), self.fields[f]["name"]) for f in m["fields"]))
        if o.situations:
            lines += ["", "### Situations", ""]
            for s in o.situations:
                ids = situation_rules(s)
                rules = f": {self.entry_links(page, ids)}" if ids else ""
                lines.append(f"- {self.link(page, o.situation_note(s), s['title'])}{rules}")
        rules = self.lib.object_rules(o)
        if rules:
            lines += ["", "### Physics by sector", ""]
            for sector, info in self.sectors.items():
                ids = [i for i in rules if self.lib.rules[i].meta["sector"] == sector]
                if ids:
                    name = self.link(page, self.sector_note(sector), info["name"])
                    lines.append(f"- **{name}:** {self.entry_links(page, ids)}")
        if o.get("results"):
            lines += ["", "### Results", ""]
            for i in o.get("results"):
                if i in self.lib.entries:
                    status = LEAN[self.lib.entries[i].meta["lean_status"]]
                    lines.append(f"- {self.entry_link(page, i)} ({status})")
        missing = list(o.get("missing_rules"))
        for s in o.situations:
            missing += s.get("missing_rules") or []
        if missing:
            lines += ["", "### Missing rules", ""]
            lines += [f"- {x}" for x in dict.fromkeys(missing)]
        self.save(page, ["object"], [("facts", "\n".join(facts), False),
                                     ("links", "\n".join(lines), True)])

    def situation(self, o: Object, s: dict) -> None:
        page = o.situation_note(s)
        lines = [f"**Object:** {self.object_link(page, o.id)}", "",
                 f"**Conditions:** {'; '.join(s['conditions'])}"]
        if s["effects"]:
            lines += ["", "| Effect | Direction | Calculate with | Also described by "
                          "(don't add again) |", "|---|---|---|---|"]
            for x in s["effects"]:
                rule = x.get("calculate_with")
                lines.append(
                    f"| {cell(x['name'])} | {cell(x['direction'])} | "
                    f"{self.entry_link(page, rule) if rule else '**missing**'} | "
                    f"{self.entry_links(page, x.get('also_described_by') or []) or '–'} |")
        for label, key in (("Other rules", "other_rules"), ("Results", "results")):
            if s[key]:
                lines += ["", f"**{label}:** {self.entry_links(page, s[key])}"]
        if s["missing_rules"]:
            lines += ["", f"**Missing rules:** {'; '.join(s['missing_rules'])}"]
        self.save(page, ["situation"], [("links", "\n".join(lines), False)])

    # --- Sectors, topics, fields and home ------------------------------------

    def rule_table(self, page: Path, ids: list[str]) -> list[str]:
        lines = ["| Rule | Formula | Kind | Lean |", "|---|---|---|---|"]
        for i in ids:
            m = self.lib.entries[i].meta
            lines.append(f"| {self.entry_link(page, i)} | `{cell(m['formula'])}` | "
                         f"{KINDS[m['kind']]} | {LEAN[m['lean_status']]} |")
        return lines

    def progress(self, sector: str) -> tuple[int, int]:
        items = self.lib.checklists.get(sector, {}).get("rules") or []
        return sum(x.get("status") == "done" for x in items), len(items)

    def reviewed(self, ids) -> int:
        return sum(set(self.lib.entries[i].meta["review"].values()) == {"approved"} for i in ids)

    def sector(self, sector: str, info: dict) -> None:
        page = self.sector_note(sector)
        rules = [i for i, e in self.lib.rules.items() if e.meta["sector"] == sector]
        done, total = self.progress(sector)
        agreed = self.lib.checklists.get(sector, {}).get("status") == "agreed"
        if agreed:
            lines = [f"**Core checklist:** {done} of {total} rules done. "
                     f"**Reviewed by a person:** {self.reviewed(rules)} of {len(rules)}."]
        else:
            lines = ["**Core checklist:** not agreed yet."]
        lines += ["", "## Topics", ""]
        for topic, name in info["topics"].items():
            ids = [i for i in rules if self.lib.rules[i].meta["topic"] == topic]
            if not ids:
                lines.append(f"- {name}: no rules yet")
                continue
            topic_page = self.topic_note(sector, topic)
            lines.append(f"- {self.link(page, topic_page, name)}: "
                         f"{len(ids)} rule{'s' if len(ids) != 1 else ''}")
            body = [f"**Sector:** {self.link(topic_page, page, info['name'])}", "",
                    *self.rule_table(topic_page, self.by_title(ids))]
            self.save(topic_page, ["topic"], [("links", "\n".join(body), False)], f"# {name}\n")
        items = self.lib.checklists.get(sector, {}).get("rules") or []
        waiting = [x for x in items if x.get("status") != "done"]
        if waiting:
            lines += ["", "## Not done yet", ""]
            lines += [f"- `{x['id']}` ({str(x['status']).replace('_', ' ')})" for x in waiting]
        also = [i for i, e in self.lib.rules.items() if sector in e.get("also_in")]
        if also:
            lines += ["", "## Related rules stored elsewhere", ""]
            lines += [f"- {self.entry_link(page, i)}" for i in self.by_title(also)]
        self.save(page, ["sector"], [("links", "\n".join(lines), False)], f"# {info['name']}\n")

    def field(self, name: str, info: dict) -> None:
        page = self.field_note(name)
        ids = [i for i, e in self.lib.rules.items() if name in e.get("fields")]
        lines = [f"**Priority:** {info['priority']} · **Order:** {info['order']} of "
                 f"{len(self.fields)}", "", "## Rules"]
        if not ids:
            lines += ["", "No rules yet."]
        for sector, sector_info in self.sectors.items():
            group = [i for i in ids if self.lib.rules[i].meta["sector"] == sector]
            if group:
                heading = self.link(page, self.sector_note(sector), sector_info["name"])
                lines += ["", f"### {heading}", "",
                          *self.rule_table(page, self.by_title(group))]
        objects = [i for i, o in self.lib.objects.items() if name in o.get("fields")]
        lines += ["", "## Objects", ""]
        lines += [f"- {self.object_link(page, i)}" for i in objects] or ["No objects yet."]
        self.save(page, ["field"], [("links", "\n".join(lines), False)], f"# {info['name']}\n")

    def books(self) -> None:
        page = self.root / "physics" / "physics.md"
        lines = ["| Sector | Core checklist |", "|---|---|"]
        for sector, info in self.sectors.items():
            done, total = self.progress(sector)
            status = f"{done} of {total} done" if total else "not agreed yet"
            lines.append(f"| {self.link(page, self.sector_note(sector), info['name'])} "
                         f"| {status} |")
        self.save(page, ["book"], [("links", "\n".join(lines), True)], "# Book 1: Physics\n")
        page = self.root / "objects" / "objects.md"
        lines = [f"- {self.object_link(page, i)}" for i in self.lib.objects] \
            or ["No objects yet."]
        self.save(page, ["book"], [("links", "\n".join(lines), True)], "# Book 2: Objects\n")

    def home(self) -> None:
        page = self.root / "home.md"
        rules, results = self.lib.rules, self.lib.results
        derived = [e for e in self.lib.entries.values() if e.meta["kind"] == "derived"]
        proved = sum(e.meta["lean_status"] == "proved" for e in derived)
        lines = [
            f"- {self.link(page, self.root / 'physics' / 'physics.md', 'Book 1: Physics')}: "
            f"{len(rules)} rules",
            f"- {self.link(page, self.root / 'objects' / 'objects.md', 'Book 2: Objects')}: "
            f"{len(self.lib.objects)} objects and {len(results)} results",
            "",
            f"**Lean:** {proved} of {len(derived)} derived formulas and results proved. "
            f"**Reviewed by a person:** {self.reviewed(self.lib.entries)} of "
            f"{len(self.lib.entries)} entries.",
            "", "## Fields",
        ]
        for priority in PRIORITIES:
            names = sorted((f for f, x in self.fields.items() if x["priority"] == priority),
                           key=lambda f: self.fields[f]["order"])
            if names:
                lines += ["", f"### {priority.capitalize()}", ""]
                lines += [f"{n}. {self.link(page, self.field_note(f), self.fields[f]['name'])}"
                          for n, f in enumerate(names, 1)]
        self.save(page, ["home"], [("links", "\n".join(lines), True)], "# Phybook\n")


def generate(root: Path | None = None, check_only: bool = False) -> list[str]:
    """Return the notes that are out of date. Update them unless check_only is set."""
    lib = load(root) if root else load()
    changed = []
    for path, text in sorted(Generator(lib).run().items()):
        if not path.is_file() or path.read_text(encoding="utf-8") != text:
            changed.append(lib.rel(path))
            if not check_only:
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(text, encoding="utf-8")
    return changed


def main() -> int:
    check_only = "--check" in sys.argv[1:]
    try:
        changed = generate(check_only=check_only)
    except (LoadError, KeyError, TypeError) as exc:
        print(f"Can't update the notes ({type(exc).__name__}: {exc}). Run check.py first.")
        return 1
    if check_only and changed:
        print(f"{len(changed)} note(s) out of date. Run python3 scripts/generate.py:")
        for path in changed:
            print(f"  - {path}")
        return 1
    print("OK: every note is up to date." if not changed else f"Updated {len(changed)} note(s).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
