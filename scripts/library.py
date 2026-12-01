"""Load the library. Used by the other scripts."""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path
from urllib.parse import urlparse

import yaml

ROOT = Path(__file__).resolve().parents[1]


class LoadError(Exception):
    """A YAML file is missing, unreadable or in the wrong format."""


def load_yaml(path: Path) -> dict:
    try:
        data = yaml.safe_load(path.read_text(encoding="utf-8"))
    except (OSError, yaml.YAMLError) as exc:
        raise LoadError(f"{path}: {exc}") from exc
    if not isinstance(data, dict):
        raise LoadError(f"{path}: must contain named fields")
    return data


@dataclass
class Entry:
    """A rule in Book 1, or an object's result in Book 2."""

    path: Path
    meta: dict
    object_id: str | None = None  # set only for results

    @property
    def id(self) -> str:
        return self.path.name

    @property
    def note(self) -> Path:
        return self.path / f"{self.id}.md"

    @property
    def is_rule(self) -> bool:
        return self.object_id is None

    def get(self, key: str) -> list:
        return self.meta.get(key) or []


@dataclass
class Object:
    path: Path
    meta: dict

    @property
    def id(self) -> str:
        return self.path.name

    @property
    def note(self) -> Path:
        return self.path / f"{self.id}.md"

    def get(self, key: str) -> list:
        return self.meta.get(key) or []

    @property
    def situations(self) -> list[dict]:
        return self.get("situations")

    def situation_note(self, situation: dict) -> Path:
        return self.path / "situations" / f"{situation['id']}.md"


def situation_rules(situation: dict) -> list[str]:
    """Every rule a situation links to, in order and without repeats."""
    ids: list[str] = []
    for effect in situation.get("effects") or []:
        if effect.get("calculate_with"):
            ids.append(effect["calculate_with"])
        ids += effect.get("also_described_by") or []
    ids += situation.get("other_rules") or []
    return list(dict.fromkeys(ids))


@dataclass
class Library:
    root: Path
    taxonomy: dict
    source_hosts: list[str]
    source_pages: list[str] = field(default_factory=list)
    entries: dict[str, Entry] = field(default_factory=dict)
    objects: dict[str, Object] = field(default_factory=dict)
    checklists: dict[str, dict] = field(default_factory=dict)
    duplicates: list[str] = field(default_factory=list)

    @property
    def rules(self) -> dict[str, Entry]:
        return {i: e for i, e in self.entries.items() if e.is_rule}

    @property
    def results(self) -> dict[str, Entry]:
        return {i: e for i, e in self.entries.items() if not e.is_rule}

    def object_rules(self, obj: Object) -> list[str]:
        """Rules used directly by an object, its situations or its results."""
        ids = list(obj.get("rules"))
        for situation in obj.situations:
            ids += situation_rules(situation)
        for result in obj.get("results"):
            if result in self.entries:
                ids += self.entries[result].get("derived_from")
        return [i for i in dict.fromkeys(ids) if i in self.rules]

    def rel(self, path: Path) -> str:
        return path.relative_to(self.root).as_posix()


def load(root: Path = ROOT) -> Library:
    approved = load_yaml(root / "sources.yaml")
    sources = approved.get("sources") or []
    lib = Library(root, load_yaml(root / "taxonomy.yaml"), [s["host"] for s in sources],
                  approved.get("pages") or [])

    def add(entry: Entry) -> None:
        if entry.id in lib.entries:
            lib.duplicates.append(entry.id)
        lib.entries[entry.id] = entry

    for path in sorted(root.glob("physics/*/*/*/meta.yaml")):
        add(Entry(path.parent, load_yaml(path)))
    for path in sorted(root.glob("objects/*/object.yaml")):
        obj = Object(path.parent, load_yaml(path))
        lib.objects[obj.id] = obj
    for path in sorted(root.glob("objects/*/results/*/meta.yaml")):
        add(Entry(path.parent, load_yaml(path), path.parents[2].name))
    for path in sorted(root.glob("physics/*/checklist.yaml")):
        lib.checklists[path.parent.name] = load_yaml(path)
    return lib


def notes(root: Path) -> list[Path]:
    """Every library note. This leaves out project files and templates."""
    found = [root / "home.md"] if (root / "home.md").is_file() else []
    for folder in ("fields", "physics", "objects"):
        found += sorted((root / folder).rglob("*.md"))
    return found


def source_allowed(url: str, hosts: list[str], pages: list[str]) -> bool:
    """Allow any HTTPS page on a listed host, or an exact listed page."""
    parsed = urlparse(str(url))
    host = parsed.hostname or ""
    return parsed.scheme == "https" and (
        url in pages or any(host == h or host.endswith("." + h) for h in hosts))


IMPORT = re.compile(r"^\s*(?:public\s+)?(?:meta\s+)?import\s+(?:all\s+)?(\S+)", re.M)


def strip_comments(code: str) -> str:
    """Remove Lean comments, including nested block comments."""
    out, depth, i = [], 0, 0
    while i < len(code):
        pair = code[i:i + 2]
        if pair == "/-":
            depth, i = depth + 1, i + 2
        elif pair == "-/" and depth:
            depth, i = depth - 1, i + 2
        elif depth:
            i += 1
        elif pair == "--":
            end = code.find("\n", i)
            i = len(code) if end < 0 else end
        else:
            out.append(code[i])
            i += 1
    return "".join(out)


def lean_imports(entry: Entry) -> set[str]:
    """Ids of the other library entries that an entry's Lean files import."""
    found: set[str] = set()
    for name in ("Formula.lean", "Proof.lean"):
        path = entry.path / name
        if path.is_file():
            code = strip_comments(path.read_text(encoding="utf-8"))
            for module in IMPORT.findall(code):
                parts = module.split(".")
                if parts[0] in ("physics", "objects") and len(parts) >= 3:
                    found.add(parts[-2])
    return found - {entry.id}


def module_name(lib: Library, path: Path) -> str:
    return ".".join(path.relative_to(lib.root).with_suffix("").parts)
