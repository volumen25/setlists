# Lily Pond

This webpage is built with Claude on 2026-12-24 using this prompt:

> Develop a single-page website designed to consolidate audio recordings and YouTube performances. The interface should feature a minimalist aesthetic and operate within a single browser window. The site will be generated from Markdown files, LilyPond-produced MIDI and PDF files, and UV-powered Python scripts. Songs will be organized into setlists, each accompanied by metadata analogous to traditional CD and LP liner notes.

## Requirements

[uv](https://docs.astral.sh/uv/) and [LilyPond](https://lilypond.org/).

## Build and preview

    uv run build
    python3 -m http.server -d docs 8000     # http://localhost:8000

Use the local server: YouTube embeds usually fail from a file:// page.

## Layout

    build.py               site generator
    template.html          page design and player
    pyproject.toml         dependencies and the `build` command
    favicon.ico            browser tab icon
    content/intro.md       home page paragraph
    content/setlists/      one Markdown file per setlist
    content/songs/         one Markdown file per song
    scores/                LilyPond sources
    docs/                  generated site, served by GitHub Pages
    docs/fonts/            Courier Prime, self-hosted (SIL Open Font License)
    docs/media/            audio recordings (originals), plus generated PDF and MIDI

## Adding things

- **Setlist:** `content/setlists/<name>.md` with `title`, `year` and a `songs` list. The text below is its note.
- **Song:** `content/songs/<slug>.md`, then list the slug in a setlist.
- **Liner notes:** write below the second `---`. Empty credit fields are hidden.
- **Scores:** `scores/<slug>.ly` or `scores/<slug>-chords.ly`. For MIDI, the `\score` block needs both `\layout {}` and `\midi {}`. Don't name included files `<slug>-*.ly`, or they are engraved on their own.
- **Audio:** `docs/media/<slug>-2026-12-24.m4a` (also .mp3, .wav). These are the originals, so don't delete `docs/`.
- **YouTube:** a list under `youtube:`, each a URL or `Label: URL`.
- **MIDI playback:** open the .midi from `docs/media/` in GarageBand, export the audio as `docs/media/<slug>-midi.m4a`, then build again.

## Publish

Run `uv run build`, commit and push. In GitHub, **Settings → Pages** should deploy from your branch's `/docs` folder.
