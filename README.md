# setlists-lilypond

The source for **Lily Pond**, a repository of setlists and recordings.

This webpage was built with Claude on 2026-12-24 using this prompt:

> Develop a single-page website designed to consolidate audio recordings and YouTube performances. The interface should feature a minimalist aesthetic, use external CSS and operate within a single browser window.
>
> The site will be generated from Markdown files and LilyPond-produced MIDI and PDF files by UV-powered, ruff-compliant Python scripts, using pandoc for efficiency and readability. Songs will be organized into setlists, each accompanied by metadata analogous to traditional CD and LP liner notes.
>
> The build process should:
>
> - sync with Git (pull)
> - generate HTML for new or changed content
> - generate an RSS feed
> - validate the HTML and RSS
> - commit and push to Git

## Requirements

[uv](https://docs.astral.sh/uv/), [LilyPond](https://lilypond.org/) and [Pandoc](https://pandoc.org/).

## Build and publish

```bash
uv run build                  # generate and validate docs/
python3 -m http.server -d docs 8000
uv run publish "message"      # pull, build, validate, commit, push
```

Pandoc and LilyPond run only for changed sources. Delete `docs/media/<name>.sha256` to force a score to re-engrave. `index.html` records the Pandoc version in its `generator` meta tag.

The feed is `docs/feed.xml`. Its dates come from `recorded:` or recording filenames, in `YYYY-MM-DD` form.

## Layout

```text
build.py               site generator
template.html          page structure and player
pyproject.toml         dependencies and the `build` and `publish` commands
favicon.ico            browser tab icon
content/intro.md       home page paragraph
content/setlists/      one Markdown file per setlist
content/songs/         one Markdown file per song
scores/                LilyPond sources
docs/                  generated site, served by GitHub Pages
docs/style.css         page design (edit here)
docs/fonts/            Courier Prime, self-hosted (SIL Open Font License)
docs/media/            audio recordings (originals), plus generated PDF and MIDI
```

## Adding things

- **Setlist:** `content/setlists/<name>.md` with `title`, `year` and a `songs` list. The text below is its note.
- **Song:** `content/songs/<slug>.md`, then list the slug in a setlist. See the template below.
- **Liner notes:** write below the second `---`. Empty credit fields are hidden.
- **Scores:** `scores/<slug>.ly` or `scores/<slug>-chords.ly`. For MIDI, the `\score` block needs both `\layout {}` and `\midi {}`. Don't name included files `<slug>-*.ly`, or they are engraved on their own.
- **Audio:** `docs/media/<slug>-2026-12-24.m4a` (also .mp3, .wav). These are the originals, so don't delete `docs/`.
- **MIDI playback:** open the .midi from `docs/media/` in GarageBand, export the audio as `docs/media/<slug>-midi.m4a`, then build again.
- **YouTube:** a list under `youtube:`, each item a URL or `Label: URL`.

## Song template

```markdown
---
title: "Arbutus Trail"
composer: Marcus
arranger:
performer: Marcus
key:
tuning: "DADF#AD EADGBE"
tempo:
form:
recorded: "2021-06-15"
gear: "Jaguar, Blues Junior III amp"
youtube:
  - https://youtu.be/OftGntNSKcE
  - https://youtu.be/s2iD1PJiJK0
---

Arbutus Trail, written by me, is a tribute to life’s journey and experiences.
```
