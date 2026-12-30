"""Lily Pond site generator.

uv run build               build and validate docs/
uv run publish "message"   pull, build, validate, commit and push
"""

import functools
import hashlib
import html
import re
import shutil
import subprocess
import sys
import tomllib
import xml.etree.ElementTree as ET
from datetime import UTC, datetime
from email.utils import format_datetime
from pathlib import Path

import html5lib
import yaml

ROOT = Path(__file__).parent
DOCS = ROOT / "docs"
MEDIA = DOCS / "media"
CACHE = ROOT / ".cache"
AUDIO = {".m4a": "audio/mp4", ".mp3": "audio/mpeg", ".wav": "audio/wav"}
FIELDS = [
    "composer",
    "arranger",
    "performer",
    "key",
    "tuning",
    "tempo",
    "form",
    "recorded",
    "gear",
]
YOUTUBE_ID = r"(?:v=|youtu\.be/|shorts/|embed/|live/)([\w-]{11})"


def e(value):
    return html.escape(str(value))


def run(*cmd, **kwargs):
    """Run a command and stop with a readable message if it fails."""
    try:
        return subprocess.run(cmd, check=True, cwd=ROOT, text=True, **kwargs)
    except FileNotFoundError:
        sys.exit(f"{cmd[0]} is not installed (try: brew install {cmd[0]})")
    except subprocess.CalledProcessError as err:
        sys.exit(f"{' '.join(cmd[:2])} failed with exit code {err.returncode}")


def digest(data):
    return hashlib.sha256(data).hexdigest()


@functools.cache
def pandoc_version():
    """For example 'pandoc 3.8', taken from the first line of --version."""
    return run("pandoc", "--version", capture_output=True).stdout.splitlines()[0]


def load(path):
    """Return front matter and HTML; pandoc runs only for new or changed text."""
    text, meta = path.read_text(encoding="utf-8"), {}
    if m := re.match(r"---\n(.*?)\n---\n?(.*)", text, re.DOTALL):
        meta, text = yaml.safe_load(m[1]) or {}, m[2]
    meta.setdefault("title", path.stem.replace("-", " ").title())
    key = digest(f"{pandoc_version()}\n{text}".encode())
    cached = CACHE / f"{key}.html"
    if not cached.exists():
        print(f"  pandoc: {path.relative_to(ROOT)}")
        result = run(
            "pandoc", "-f", "markdown-auto_identifiers", "-t", "html5",
            input=text, capture_output=True,
        )  # fmt: skip
        cached.write_text(result.stdout, encoding="utf-8")
    return meta, cached.read_text(encoding="utf-8")


def matches(folder, slug):
    """Files named slug.ext or slug-anything.ext."""
    return sorted(
        p
        for p in folder.glob(f"{slug}*")
        if p.stem == slug or p.stem.startswith(f"{slug}-")
    )


def engrave(ly):
    """Run LilyPond when the source differs from the last engraved version."""
    pdf = MEDIA / f"{ly.stem}.pdf"
    stamp = MEDIA / f"{ly.stem}.sha256"
    new = digest(ly.read_bytes())
    if not pdf.exists() or not stamp.exists() or stamp.read_text() != new:
        run("lilypond", "-dno-point-and-click", "-o", str(MEDIA / ly.stem), str(ly))
        stamp.write_text(new)
    midis = (MEDIA / f"{ly.stem}{ext}" for ext in (".midi", ".mid"))
    return pdf, next((p for p in midis if p.exists()), None)


def link(path):
    return f"media/{e(path.name)}"


def scores_html(slug, title):
    parts = []
    for ly in matches(ROOT / "scores", slug):
        if ly.suffix != ".ly":
            continue
        pdf, midi = engrave(ly)
        name = e(ly.stem.removeprefix(slug).strip("-") or "score")
        if midi:
            parts.append(f'<p><a href="{link(midi)}" download>{name} MIDI</a></p>')
        parts.append(
            f"<details><summary>Show {name}</summary>"
            f'<p><a href="{link(pdf)}" target="_blank">Open the PDF</a></p>'
            f'<iframe loading="lazy" title="{e(title)} {name}" '
            f'src="{link(pdf)}"></iframe></details>'
        )
    return "".join(parts)


def videos_of(slug, meta):
    """Yield (label, video id) from bare URLs or 'Label: URL' entries."""
    entries = meta.get("youtube") or []
    count = 0
    for entry in entries if isinstance(entries, list) else [entries]:
        pairs = entry.items() if isinstance(entry, dict) else [(None, entry)]
        for label, url in pairs:
            if found := re.search(YOUTUBE_ID, str(url)):
                count += 1
                yield label or f"performance {count}", found[1]
            else:
                print(f"  {slug}: not a YouTube video link: {url}")


def song_html(slug, meta, notes):
    """Return the article for a song, plus what the feed needs to know."""
    title = meta["title"]
    audio = [p for p in matches(MEDIA, slug) if p.suffix.lower() in AUDIO]
    videos = list(videos_of(slug, meta))
    buttons = []
    for path in audio:
        label = e(path.stem.removeprefix(slug).strip("-") or "recording")
        buttons.append(
            f'<button class="take" data-src="{link(path)}" '
            f'data-title="{e(title)} ({label})">Play {label}</button>'
        )
    buttons += [
        f'<button class="video" data-id="{vid}">Watch {e(label)}</button>'
        for label, vid in videos
    ]
    credit_list = "".join(
        f"<dt>{f.title()}</dt><dd>{e(meta[f])}</dd>" for f in FIELDS if meta.get(f)
    )
    empty = "" if buttons else '<p class="empty">No recordings yet.</p>'
    article = (
        f"<h2>{e(title)}</h2><dl>{credit_list}</dl>"
        f'<div class="actions">{"".join(buttons)}</div>{empty}'
        f'<div class="screen"></div><div class="notes">{notes}</div>'
        f"{scores_html(slug, title)}</article>"
    )
    entry = {"slug": slug, "title": title, "audio": audio, "videos": videos}
    entry["recorded"] = str(meta.get("recorded") or "")
    return article, entry


def site_url():
    """[tool.site] url in pyproject.toml, else derived from the GitHub remote."""
    config = tomllib.loads((ROOT / "pyproject.toml").read_text())
    if url := config.get("tool", {}).get("site", {}).get("url"):
        return url.rstrip("/") + "/"
    remote = subprocess.run(
        ["git", "remote", "get-url", "origin"],
        check=False, cwd=ROOT, text=True, capture_output=True,
    ).stdout.strip()  # fmt: skip
    if found := re.search(r"github\.com[:/]([^/]+)/(.+?)(?:\.git)?$", remote):
        user, repo = found[1].lower(), found[2]
        root = f"https://{user}.github.io/"
        return root if repo.lower() == f"{user}.github.io" else f"{root}{repo}/"
    sys.exit("Set url under [tool.site] in pyproject.toml")


def write_feed(entries):
    """One item per song that has a recording or video. Output is deterministic."""
    base = site_url()
    rss = ET.Element("rss", version="2.0")
    channel = ET.SubElement(rss, "channel")
    ET.SubElement(channel, "title").text = "Lily Pond"
    ET.SubElement(channel, "link").text = base
    ET.SubElement(channel, "description").text = "Practice and performance recordings"
    dated = []
    for song in entries:
        if not (song["audio"] or song["videos"]):
            continue
        names = [p.name for p in song["audio"]] + [v for _, v in song["videos"]]
        text = " ".join([song["recorded"], *names])
        days = re.findall(r"\d{4}-\d{2}-\d{2}", text)
        dated.append((max(days, default=""), names, song))
    for day, names, song in sorted(dated, key=lambda d: d[0], reverse=True):
        item = ET.SubElement(channel, "item")
        url = f"{base}#{song['slug']}"
        ET.SubElement(item, "title").text = str(song["title"])
        ET.SubElement(item, "link").text = url
        guid = ET.SubElement(item, "guid", isPermaLink="false")
        guid.text = f"{url}:{digest('|'.join(names).encode())[:12]}"
        if day:
            stamp = datetime.fromisoformat(day).replace(tzinfo=UTC)
            ET.SubElement(item, "pubDate").text = format_datetime(stamp)
        if song["audio"]:
            latest = song["audio"][-1]
            ET.SubElement(
                item, "enclosure", url=f"{base}media/{latest.name}",
                length=str(latest.stat().st_size), type=AUDIO[latest.suffix.lower()],
            )  # fmt: skip
    ET.indent(rss)
    ET.ElementTree(rss).write(DOCS / "feed.xml", "utf-8", xml_declaration=True)


def generate():
    MEDIA.mkdir(parents=True, exist_ok=True)
    CACHE.mkdir(exist_ok=True)
    (DOCS / ".nojekyll").touch()
    nav, articles, entries, done = [], [], [], set()
    setlists = [(p, *load(p)) for p in (ROOT / "content/setlists").glob("*.md")]
    setlists.sort(key=lambda s: str(s[1].get("year", "")), reverse=True)
    for path, meta, notes in setlists:
        sid, name = e(f"set-{path.stem}"), e(meta["title"])
        items, first = [], len(articles)
        for slug in meta.get("songs") or []:
            song = ROOT / "content/songs" / f"{slug}.md"
            if not song.exists():
                print(f"  missing song file: {song.name}")
                continue
            song_meta, song_notes = load(song)
            items.append(f'<li><a href="#{e(slug)}">{e(song_meta["title"])}</a></li>')
            if slug not in done:
                body, entry = song_html(slug, song_meta, song_notes)
                articles.append(
                    f'<article id="{e(slug)}" hidden>'
                    f'<p><a href="#{sid}">Back to {name}</a></p>{body}'
                )
                entries.append(entry)
                done.add(slug)
        nav.append(f'<section><h3><a href="#{sid}">{name}</a></h3></section>')
        articles.insert(
            first,
            f'<article id="{sid}" hidden><h2>{name}</h2>'
            f'<div class="notes">{notes}</div><ol>{"".join(items)}</ol></article>',
        )
    _, intro = load(ROOT / "content/intro.md")
    articles.insert(
        0,
        f'<article id="home"><h2>Lily Pond</h2><div class="notes">{intro}</div>'
        '<footer>Lily Pond <span id="year">2026</span></footer></article>',
    )
    if (icon := ROOT / "favicon.ico").exists():
        shutil.copy2(icon, DOCS / icon.name)
    page = (ROOT / "template.html").read_text(encoding="utf-8")
    page = page.replace("{{generator}}", e(pandoc_version()))
    page = page.replace("{{nav}}", "".join(nav))
    page = page.replace("{{articles}}", "".join(articles))
    (DOCS / "index.html").write_text(page, encoding="utf-8")
    write_feed(entries)
    print(f"Built {len(done)} songs")


def validate():
    """Check HTML syntax, ids, local links and the feed; use vnu if installed."""
    source = (DOCS / "index.html").read_text(encoding="utf-8")
    parser = html5lib.HTMLParser(namespaceHTMLElements=False)
    tree = parser.parse(source)
    errors = [f"HTML line {pos[0]}: {code}" for pos, code, _ in parser.errors]
    seen = set()
    for node in tree.iter():
        if ident := node.get("id"):
            if ident in seen:
                errors.append(f"duplicate id: {ident}")
            seen.add(ident)
        for attr in ("src", "href", "data-src"):
            ref = node.get(attr, "")
            local = ref and not ref.startswith(("#", "http", "mailto:", "data:"))
            if local and ref != "favicon.ico" and not (DOCS / ref).exists():
                errors.append(f"missing file: {ref}")
    try:
        channel = ET.parse(DOCS / "feed.xml").find("channel")
    except ET.ParseError as err:
        errors.append(f"RSS is not well-formed: {err}")
    else:
        for tag in ("title", "link", "description"):
            if channel is None or not channel.findtext(tag):
                errors.append(f"RSS channel has no {tag}")
    if errors:
        sys.exit("Validation failed:\n  " + "\n  ".join(errors))
    if shutil.which("vnu"):
        run("vnu", "--errors-only", str(DOCS / "index.html"))
    print("Validation passed")


def main():
    generate()
    validate()


def publish():
    run("git", "pull", "--rebase", "--autostash")
    unmerged = run("git", "diff", "--name-only", "--diff-filter=U", capture_output=True)
    if unmerged.stdout:
        sys.exit(f"Resolve these conflicts first:\n{unmerged.stdout}")
    main()
    run("git", "add", "-A")
    if run("git", "status", "--porcelain", capture_output=True).stdout:
        run("git", "status", "--short")
        if input("Commit and push these? [y/N] ").strip().lower() != "y":
            sys.exit("Stopped before commit; changes are staged.")
        message = sys.argv[1] if len(sys.argv) > 1 else "Update site"
        run("git", "commit", "-m", message)
    run("git", "push")


if __name__ == "__main__":
    main()
