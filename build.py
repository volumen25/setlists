"""Build docs/index.html from content/, scores/ and media/.  Usage: uv run build"""

import html
import re
import shutil
import subprocess
from pathlib import Path

import markdown
import yaml

ROOT = Path(__file__).parent
DIST, OUT = ROOT / "docs", ROOT / "docs" / "media"
FIELDS = [
    "composer",
    "arranger",
    "performer",
    "key",
    "tempo",
    "form",
    "recorded",
    "gear",
]
AUDIO = {".m4a", ".mp3", ".wav"}
YOUTUBE_ID = r"(?:v=|youtu\.be/|shorts/|embed/|live/)([\w-]{11})"


def e(value):
    return html.escape(str(value))


def load(path):
    text, meta = path.read_text(encoding="utf-8"), {}
    if m := re.match(r"---\n(.*?)\n---\n?(.*)", text, re.DOTALL):
        meta, text = yaml.safe_load(m[1]) or {}, m[2]
    meta.setdefault("title", path.stem.replace("-", " ").title())
    return meta, markdown.markdown(text, extensions=["tables", "smarty"])


def matches(folder, slug):
    """slug.ext or slug-anything.ext"""
    return sorted(
        p
        for p in folder.glob(f"{slug}*")
        if p.stem == slug or p.stem.startswith(slug + "-")
    )


def newer(src, target):
    return not target.exists() or src.stat().st_mtime > target.stat().st_mtime


def run(cmd):
    try:
        subprocess.run(cmd, check=True)
        return True
    except (OSError, subprocess.CalledProcessError) as err:
        print(f"  skipped: {cmd[0]} failed ({err})")
        return False


def engrave(ly):
    pdf = OUT / f"{ly.stem}.pdf"
    if newer(ly, pdf):
        output = str(OUT / ly.stem)
        run(["lilypond", "-dno-point-and-click", "-o", output, str(ly)])
    midis = (OUT / f"{ly.stem}{ext}" for ext in (".midi", ".mid"))
    midi = next((p for p in midis if p.exists()), None)
    return pdf if pdf.exists() else None, midi


def link(p):
    return f"media/{e(p.name)}"


def take(path, label, title):
    return (
        f'<button class="take" data-src="{link(path)}" '
        f'data-title="{e(title)} ({e(label)})">Play {e(label)}</button>'
    )


def song_html(slug, meta, notes):
    title = meta["title"]
    takes, scores = [], []
    for src in matches(ROOT / "media", slug):
        if src.suffix.lower() in AUDIO:
            shutil.copy2(src, OUT / src.name)
            label = src.stem.removeprefix(slug).strip("-") or "recording"
            takes.append(take(OUT / src.name, label, title))
    for ly in (p for p in matches(ROOT / "scores", slug) if p.suffix == ".ly"):
        pdf, midi = engrave(ly)
        name = ly.stem.removeprefix(slug).strip("-") or "score"
        if midi:
            scores.append(
                f'<p><a href="{link(midi)}" download>Download {e(name)} MIDI</a></p>'
            )
        if pdf:
            scores.append(
                f"<details><summary>Show {e(name)}</summary>"
                f'<p><a href="{link(pdf)}" target="_blank">Open the PDF</a></p>'
                f'<iframe loading="lazy" title="{e(title)} {e(name)}" '
                f'src="{link(pdf)}"></iframe></details>'
            )
    videos = []
    entries = meta.get("youtube") or []
    for entry in entries if isinstance(entries, list) else [entries]:
        # either a bare URL, or "Label: URL"
        pairs = entry.items() if isinstance(entry, dict) else [(None, entry)]
        for label, url in pairs:
            if m := re.search(YOUTUBE_ID, str(url)):
                text = e(label) if label else f"performance {len(videos) + 1}"
                videos.append(
                    f'<button class="video" data-id="{m[1]}">Watch {text}</button>'
                )
            else:
                print(f"  {slug}: not a YouTube video link: {url}")
    credits = "".join(
        f"<dt>{f.title()}</dt><dd>{e(meta[f])}</dd>" for f in FIELDS if meta.get(f)
    )
    empty = "" if takes or videos else '<p class="empty">No recordings yet.</p>'
    return (
        f'<article id="{e(slug)}" hidden><h2>{e(title)}</h2><dl>{credits}</dl>'
        f'<div class="actions">{"".join(takes + videos)}</div>{empty}'
        f'<div class="screen"></div><div class="notes">{notes}</div>'
        f"{''.join(scores)}</article>"
    )


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    (DIST / ".nojekyll").touch()  # GitHub Pages: serve files as they are
    nav, articles, done = [], [], set()
    setlists = [(p, *load(p)) for p in (ROOT / "content/setlists").glob("*.md")]
    setlists.sort(key=lambda s: str(s[1].get("year", "")), reverse=True)
    for path, meta, notes in setlists:
        sid = f"set-{path.stem}"
        items = []
        first = len(articles)  # setlist page goes ahead of its songs
        for slug in meta.get("songs", []):
            song = ROOT / "content/songs" / f"{slug}.md"
            if not song.exists():
                print(f"  missing song file: {song.name}")
                continue
            smeta, snotes = load(song)
            items.append(f'<li><a href="#{e(slug)}">{e(smeta["title"])}</a></li>')
            if slug not in done:
                back = f'<p><a href="#{e(sid)}">Back to {e(meta["title"])}</a></p>'
                articles.append(
                    song_html(slug, smeta, snotes).replace("<h2>", back + "<h2>", 1)
                )
                done.add(slug)
        heading = f'<a href="#{e(sid)}">{e(meta["title"])}</a>'
        nav.append(f"<section><h3>{heading}</h3></section>")
        articles.insert(
            first,
            f'<article id="{e(sid)}" hidden><h2>{e(meta["title"])}</h2>'
            f'<div class="notes">{notes}</div><ol>{"".join(items)}</ol></article>',
        )
    _, intro = load(ROOT / "content/intro.md")
    articles.insert(
        0,
        f'<article id="home"><h2>Lily Pond</h2><div class="notes">{intro}</div>'
        '<footer>&copy; <span id="year">2026</span></footer></article>',
    )
    if (icon := ROOT / "favicon.ico").exists():
        shutil.copy2(icon, DIST / icon.name)
    page = (ROOT / "template.html").read_text(encoding="utf-8")
    page = page.replace("{{nav}}", "".join(nav)).replace(
        "{{articles}}", "".join(articles)
    )
    (DIST / "index.html").write_text(page, encoding="utf-8")
    print(f"Built {DIST / 'index.html'} with {len(done)} songs")


if __name__ == "__main__":
    main()
