# setlists-lilypond

The source for **Lily Pond**, a repository of setlists and recordings.

This webpage is built with Claude on 2026-12-24 using this prompt:

> Develop a single-page website designed to consolidate audio recordings and YouTube performances. The interface should feature a minimalist aesthetic and operate within a single browser window. The site will be generated from Markdown files, LilyPond-produced MIDI and PDF files, and UV-powered Python scripts. Songs will be organized into setlists, each accompanied by metadata analogous to traditional CD and LP liner notes.

## Requirements

[uv](https://docs.astral.sh/uv/), [LilyPond](https://lilypond.org/) and [pandoc](https://pandoc.org/). Optional: `brew install vnu` for full HTML validation.

## Build and publish

```txt
uv run build                  # generate and validate docs/
python3 -m http.server -d docs 8000
uv run publish "message"      # pull, build, validate, commit, push
```

`index.html` records the Pandoc version in its `generator` meta tag.

Pandoc and LilyPond run only for changed sources. Delete `docs/media/<name>.sha256` to force a score to re-engrave. The feed is `docs/feed.xml`; dates come from `recorded:` or `YYYY-MM-DD` in recording names.

## Layout

```txt
build.py               site generator
template.html          page structure and player
docs/style.css         page design (edit here)
pyproject.toml         dependencies and the `build` command
favicon.ico            browser tab icon
content/intro.md       home page paragraph
content/setlists/      one Markdown file per setlist
content/songs/         one Markdown file per song
scores/                LilyPond sources
docs/                  generated site, served by GitHub Pages
docs/fonts/            Courier Prime, self-hosted (SIL Open Font License)
docs/media/            audio recordings (originals), plus generated PDF and MIDI
```

## Adding things

- **Setlist:** `content/setlists/<name>.md` with `title`, `year` and a `songs` list. The text below is its note.
- **Song:** `content/songs/<slug>.md`, then list the slug in a setlist.
- **Liner notes:** write below the second `---`. Empty credit fields are hidden.
- **Scores:** `scores/<slug>.ly` or `scores/<slug>-chords.ly`. For MIDI, the `\score` block needs both `\layout {}` and `\midi {}`. Don't name included files `<slug>-*.ly`, or they are engraved on their own.
- **Audio:** `docs/media/<slug>-2026-12-24.m4a` (also .mp3, .wav). These are the originals, so don't delete `docs/`.
- **YouTube:** a list under `youtube:`, each a URL or `Label: URL`. For example:

```txt
youtube:
 - https://youtu.be/OftGntNSKcE
 - https://youtu.be/s2iD1PJiJK0
```

- **MIDI playback:** open the .midi from `docs/media/` in GarageBand, export the audio as `docs/media/<slug>-midi.m4a`, then build again.

## Hosting

In GitHub, **Settings → Pages** should deploy from your branch's `/docs` folder.
