"""A feladatbank ellenőrzése: python tools/check.py"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
# Nyelv, adatbázis-kezelő vagy keretrendszer; a több változatban megoldható lapokon ez a blokk címe.
LANGUAGES = {
    "python": "Pythonban", "csharp": "C#-ban", "winforms": "WinFormsban", "wpf": "WPF-ben", "maui": "MAUI-ban",
    "sql": "", "mariadb": "MariaDB-ben", "tsql": "T-SQL-ben", "sqlite": "SQLite-ban",
    "html-css": "", "javascript": "JavaScriptben", "typescript": "TypeScriptben",
}
LEVELS = ("kezdő", "alapvizsga", "középhaladó", "vizsgaszint", "haladó")
errors = []

topics = json.loads((ROOT / "topics.json").read_text(encoding="utf-8"))["topics"]
listed = set()
index = (ROOT / "README.md").read_text(encoding="utf-8")

for topic in topics:
    for task in topic["tasks"]:
        path = f"{topic['id']}/{task['id']}"
        listed.add(path)
        languages = task.get("languages", topic.get("languages", []))
        unknown = [language for language in languages if language not in LANGUAGES]
        if unknown:
            errors.append(f"{path}: ismeretlen nyelv: {', '.join(unknown)}")
            continue
        sheet = ROOT / path / "README.md"
        if not sheet.is_file():
            errors.append(f"{path}: nincs README.md")
            continue
        text = sheet.read_text(encoding="utf-8")
        if not text.startswith(f"# {task['title']}\n\n**{task['summary']}** Ajánlott idő: {task['time']}.\n"):
            errors.append(f"{path}: a cím, a rövid leírás vagy az idő nem egyezik a topics.json tartalmával")
        if task["level"] not in LEVELS:
            errors.append(f"{path}: ismeretlen szint: {task['level']}")
        if f"({path}/README.md)" not in index:
            errors.append(f"{path}: hiányzik a főoldali listából")
        linked = set()
        for target in re.findall(r"\]\(([^)\s]+)\)", text):
            if target.startswith("http"):
                continue
            linked.add((sheet.parent / target).resolve())
            if not (sheet.parent / target).is_file():
                errors.append(f"{path}: nem létező fájlra mutat: {target}")
        for file in sheet.parent.rglob("*"):
            if file.is_file() and file != sheet and file.resolve() not in linked:
                errors.append(f"{path}: a leírás nem hivatkozik erre a fájlra: {file.name}")
        if re.search(r"\[`[^`\]]*\]\(", text):
            errors.append(f"{path}: lezáratlan kódjelölés egy hivatkozásban")
        names = [LANGUAGES[language] for language in languages]
        several = len(names) > 1 and all(names)  # html-css és javascript egy lapon: nincs választó
        code = re.sub(r"(?ms)^```.*?^```", "", text)
        blocks = [h for h in re.findall(r"(?m)^### (.+?)\s*$", code) if several and h in names]
        if several and blocks != names * (len(blocks) // len(names)):
            errors.append(f"{path}: a blokkok nem ebben a sorrendben, hiánytalanul állnak: {', '.join(names)}")
        if several and "is megoldhatod." not in text:
            errors.append(f"{path}: hiányzik a mondat, hogy melyik változatokban oldható meg")
        if text.count("```") % 2:
            errors.append(f"{path}: lezáratlan kódblokk")

for sheet in ROOT.glob("*/*/README.md"):
    path = sheet.parent.relative_to(ROOT).as_posix()
    if path not in listed:
        errors.append(f"{path}: hiányzik a topics.json fájlból")

print("\n".join(errors) or f"Rendben: {len(topics)} téma, {len(listed)} feladat.")
sys.exit(1 if errors else 0)
