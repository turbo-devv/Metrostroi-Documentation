#!/usr/bin/env python3
"""Builds index.html and api/v1/*.json from content/ and examples/. Run: python3 build.py"""
import hashlib, html, json, re, shutil
from datetime import date
from pathlib import Path

ROOT = Path(__file__).parent
URL = "https://turbo-devv.github.io/Metrostroi-Documentation/"
API = ROOT / "api" / "v1"
LANGS = ("ru", "en")


def read_sections():
    out = []
    for ru in sorted((ROOT / "content").glob("*.ru.md")):
        s = {"id": re.match(r"\d+-(.+)\.ru\.md", ru.name)[1], "title": {}}
        for l in LANGS:
            head, body = ru.with_name(ru.name.replace(".ru.", f".{l}.")).read_text("utf8").split("\n", 1)
            s["title"][l] = head.lstrip("# ").strip()
            s[l] = body.strip("\n")
        out.append(s)
    return out


def language(code):
    if re.search(r"^\s*<(?!-- *(client|server))", code, re.M):
        return "html"
    if re.search(r"^\s*(@[\w-]+|[.#]?[\w-]+)\s*\{[^=]*:[^=]*;", code):
        return "css"
    return "lua"


def blocks(text):
    """Paragraphs and code: code is moved by four spaces. Neighbouring pieces of code are one block."""
    out = []
    for part in re.split(r"\n\n+", text):
        code = part.startswith("    ")
        if code:
            part = re.sub(r"^    ", "", part, flags=re.M)
            if out and out[-1]["type"] == "code":
                out[-1]["text"] += "\n\n" + part
                continue
        out.append({"type": "code" if code else "text", "text": part})
    for b in out:
        if b["type"] == "code":
            b["language"] = language(b["text"])
    return out


def read_examples():
    out = []
    for d in sorted((ROOT / "examples").iterdir()):
        if not (d / "meta.json").exists():
            continue
        m = json.loads((d / "meta.json").read_text("utf8"))
        m = {"id": d.name.split("-", 1)[1], **m}
        m["files"] = [{"name": f["name"], "kind": f["kind"], "text": (d / f["path"]).read_text("utf8")} for f in m["files"]]
        if (ROOT / "images" / f'{m["id"]}.jpg').exists():
            m["image"] = f'{URL}images/{m["id"]}.jpg'
        out.append(m)
    return out


def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", "utf8")


TOKEN = {
    "lua": r"(?P<c>--[^\n]*)|(?P<s>\"[^\"\n]*\"|'[^'\n]*')|(?P<k>\b(?:local|function|end|if|then|else|elseif|for|in|do|while|return|not|and|or|nil|true|false|continue|break)\b)|(?P<n>\b\d[\d.]*\b)",
    "html": r"(?P<c><!--.*?-->|(?<![:\"'])//[^\n]*)|(?P<s>\"[^\"\n]*\"|'[^'\n]*')|(?P<k></?[a-zA-Z][\w-]*|(?<=[\w\"'])/?>|\b(?:const|let|async|await|return|function|for|of)\b)",
    "css": r"(?P<c>/\*.*?\*/)|(?P<s>\"[^\"\n]*\")|(?P<k>@[\w-]+|[\w-]+(?=\s*:))",
}


COPY = '<svg viewBox="0 0 24 24"><path d="M16 1H4a2 2 0 0 0-2 2v14h2V3h12V1zm3 4H8a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h11a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2zm0 16H8V7h11v14z"/></svg>'


def paint(code, lang):
    out, at = [], 0
    for m in re.finditer(TOKEN[lang], code, re.S if lang != "lua" else 0):
        out.append(html.escape(code[at:m.start()], False))
        out.append(f'<i class="{m.lastgroup}">{html.escape(m[0], False)}</i>')
        at = m.end()
    return "".join(out) + html.escape(code[at:], False)


def render(bs):
    out = []
    for b in bs:
        if b["type"] == "code":
            out.append(f'<div class="code"><button class="copy" type="button">{COPY}</button><pre><code>{paint(b["text"], b["language"])}</code></pre></div>')
        else:
            out.append("<p>" + html.escape(b["text"], False).replace("\n", "<br>") + "</p>")
    return "\n".join(out)


def both(ru, en, tag="span"):
    return f'<{tag} lang="ru">{ru}</{tag}><{tag} lang="en">{en}</{tag}>'


def page(sections, examples, version, updated):
    nav, body = [], []
    for s in sections:
        nav.append(f'<li><a href="#{s["id"]}">{both(html.escape(s["title"]["ru"]), html.escape(s["title"]["en"]))}</a></li>')
        inner = "".join(f'<div lang="{l}"><h2><a href="#{s["id"]}">{html.escape(s["title"][l])}</a></h2>{render(blocks(s[l]))}</div>' for l in LANGS)
        body.append(f'<section id="{s["id"]}" class="card">{inner}</section>')
    ex = []
    for e in examples:
        files = "".join(
            f'<details><summary>{html.escape(f["name"])} <small>{f["kind"]}</small></summary><div class="code"><button class="copy" type="button">' + COPY + '</button><pre><code>'
            + paint(f["text"], "css" if f["kind"] == "css" else "html" if f["kind"] in ("html", "js") else "lua") + "</code></pre></div></details>" for f in e["files"])
        picture = f'<img src="images/{e["id"]}.jpg" alt="{html.escape(e["name"]["en"])}" loading="lazy">' if e.get("image") else ""
        ex.append(f'<article id="example-{e["id"]}"><h3>{both(html.escape(e["name"]["ru"]), html.escape(e["name"]["en"]))}</h3><p>{both(html.escape(e["about"]["ru"]), html.escape(e["about"]["en"]))}</p>{picture}{files}</article>')
    t = (ROOT / "template.html").read_text("utf8")
    for k, v in {"NAV": "\n".join(nav), "BODY": "\n".join(body), "EXAMPLES": "\n".join(ex), "VERSION": version, "UPDATED": updated, "URL": URL, "COPY": COPY}.items():
        t = t.replace("{{" + k + "}}", v)
    (ROOT / "index.html").write_text(t, "utf8")


def main():
    sections, examples = read_sections(), read_examples()
    version = hashlib.sha256(json.dumps([sections, examples], ensure_ascii=False, sort_keys=True).encode()).hexdigest()[:12]
    old = API / "index.json"
    updated = date.today().isoformat()
    if old.exists():
        o = json.loads(old.read_text("utf8"))
        if o.get("version") == version:
            updated = o["updated"]
    if API.exists():
        shutil.rmtree(API)
    head = {"format": 1, "version": version, "updated": updated}
    write(API / "docs.json", {**head, "sections": sections})
    write(API / "examples.json", {**head, "examples": examples})
    for i, s in enumerate(sections):
        write(API / "sections" / f'{s["id"]}.json', {**head, "id": s["id"], "number": i + 1, "title": s["title"], "blocks": {l: blocks(s[l]) for l in LANGS}})
    for e in examples:
        write(API / "examples" / f'{e["id"]}.json', {**head, **e})
    write(old, {**head, "name": "Metrostroi Documentation", "url": URL, "languages": list(LANGS),
                "endpoints": {"docs": URL + "api/v1/docs.json", "examples": URL + "api/v1/examples.json",
                              "section": URL + "api/v1/sections/{id}.json", "example": URL + "api/v1/examples/{id}.json"},
                "sections": [{"id": s["id"], "title": s["title"], "url": f'{URL}api/v1/sections/{s["id"]}.json', "page": f'{URL}#{s["id"]}'} for s in sections],
                "examples": [{"id": e["id"], "name": e["name"], "url": f'{URL}api/v1/examples/{e["id"]}.json'} for e in examples]})
    page(sections, examples, version, updated)
    print(len(sections), "sections,", len(examples), "examples, version", version)


if __name__ == "__main__":
    main()
