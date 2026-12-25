# Guitar site

    uv run build
    python3 -m http.server -d docs 8000                  # http://localhost:8000

Use the local server: YouTube embeds usually fail from a file:// page.

## Adding things
- Song: `content/songs/<slug>.md`, then list the slug in a setlist.
- Liner notes: write below the second `---`. Empty credit fields are hidden.
- Scores: `scores/<slug>-chords.ly`. For MIDI, the `\score` block needs both `\layout {}` and `\midi {}`.
- Audio: `media/<slug>-2026-12-24.m4a` (also .mp3, .wav).
- YouTube: `youtube: ["https://youtu.be/VIDEO_ID"]`

To hear a score, open its .midi from `docs/media/` in GarageBand, export the audio
and save it as `media/<slug>-midi.m4a`, then build again.
Included .ly files must not be named `<slug>-*.ly`, or they are engraved on their own.
