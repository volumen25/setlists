\version "2.26.0"

\header {
  title = "Honne & Tatemae"
  poet = "Étude in D Dorian"
  composer = "Serhat Beyenir"
  copyright = "August 2019"
  tagline = ##f
}

% Layout switch: ##t = standard notation + tab, ##f = tab only.
showStandardStaff = ##t

% Converted from MuseScore 4 (honne_and_tatemae.mscz).
% Guitar: standard tuning, notes entered at sounding pitch with explicit string
% numbers (1 = high E ... 6 = low E), so the tab frets match the MuseScore file.
% Repeats: bars 26-31 are played twice; after bar 24 play D.C. al Coda
% (back to bar 1, take the coda at "To Coda" in bar 16, which leads to bar 25).

global = {
  \time 4/4
}

guitar = {
  \global
  \tempo 4 = 110
  % The file spells the guitar pitches enharmonically (E double flat for D, and so on).
  % Here they are spelled in D minor. For D Dorian (no key signature),
  % change the next line to \key d \dorian and add a natural before the B flats.
  \key d \minor

  d2\4 e4\4 f4\4 |   % bar 1
  a4\4 bes4\4 c'2\4 |   % bar 2
  bes4\4 a4\4 d'2\4 |   % bar 3
  c'4\4 bes4\4 a4\4 g4\4 | \break   % bar 4
  a4\4 bes2.\4 |   % bar 5
  c'4\4 bes4\4 a4\4 g4\4 |   % bar 6
  bes4\4 a2.\4 |   % bar 7
  d1\4 | \break   % bar 8
  d2\4 e4\4 f4\4 |   % bar 9
  a4\4 bes4\4 c'2\4 |   % bar 10
  bes4\4 a4\4 d'2\4 |   % bar 11
  c'4\4 bes4\4 a4\4 g4\4 | \break   % bar 12
  bes4\4 a2.\4 |   % bar 13
  c'4\4 bes4\4 a4\4 g4\4 |   % bar 14
  f8\4 e8\4 f8\4 e8\4 f4\4 e4\4 |   % bar 15
  d1\4 \tag #'marks \textEndMark "To Coda" | \break   % bar 16
  d4\4 f'8\3 a'8\2 a'8\2 g'8\3 f'8\3 d'8\4 |   % bar 17
  d'8\4 f'8\3 e'8\3 f'8\3 g'2\3 |   % bar 18
  d'8\4 f'8\3 a'8\2 g'8\3 f'8\3 e'8\3 f'8\3 g'8\3 |   % bar 19
  a'8\2 g'8\3 e'8\3 f'8\3 d'2\4 | \break   % bar 20
  d'4\4 f'8\3 a'8\2 a'8\2 g'8\3 f'8\3 d'8\4 |   % bar 21
  a'8\2 g'8\3 e'8\3 f'8\3 d'2\4 |   % bar 22
  d'8\4 f'8\3 a'8\2 g'8\3 f'8\3 e'8\3 f'8\3 d'8\4 |   % bar 23
  a'8\2 g'8\3 e'8\3 f'8\3 d'2\4 \tag #'marks \textEndMark "D.C. al Coda" | \break   % bar 24
  \tag #'marks \mark \markup { \musicglyph "scripts.coda" } a4\4 bes2.\4 |   % bar 25
  \repeat volta 2 {
    c'4\4 bes4\4 a4\4 g4\4 |   % bar 26
    bes4\4 a2.\4 |   % bar 27
    d1\4 | \break   % bar 28
    d2\4 e4\4 f4\4 |   % bar 29
    a4\4 bes4\4 c'2\4 |   % bar 30
    bes4\4 a4\4 d'2\4 |   % bar 31
  }
  d1\4 |   % bar 32
  \bar "|."
}

% Pipe organ (staff 2 of the file; its other two staves are empty).
% Hidden in the MuseScore score, it supplies the backing chords.
organ = {
  \global
  \key ces \major
  \clef bass

  <des fes aes>2 <des fes aes>2 |   % bar 1
  \repeat percent 2 { <des fes aes>8 <des fes aes>8 <des fes aes>8 <des fes aes>16 <des~ fes~ aes>16 <des fes aes>16 <des fes aes>16 <des fes aes>8 <des fes aes>4 |}   % bar 2, repeated in bar 3
  <des fes aes>2 <des fes aes>2 |   % bar 4
  \repeat percent 2 { <ges beses des'>4 <ges beses des'>4 <ges beses des'>4 <ges beses des'>8 <ges beses des'>8 |}   % bar 5, repeated in bar 6
  <des fes aes>8 <des fes aes>8 <des fes aes>8 <des fes aes>16 <des~ fes~ aes>16 <des fes aes>16 <des fes aes>16 <des fes aes>8 <des fes aes>4 |   % bar 7
  <des fes aes>2 <des fes aes>2 |   % bar 8
  R1*2 |   % bars 9-10
  <des fes aes>8 <des fes aes>8 <des fes aes>8 <des fes aes>16 <des~ fes~ aes>16 <des fes aes>16 <des fes aes>16 <des fes aes>8 <des fes aes>4 |   % bar 11
  <des fes aes>2 <des fes aes>2 |   % bar 12
  R1 |   % bar 13
  <ges beses des'>4 <ges beses des'>4 <ges beses des'>4 <ges beses des'>8 <ges beses des'>8 |   % bar 14
  R1 |   % bar 15
  <des fes aes>2 <des fes aes>2 |   % bar 16
  R1*3 |   % bars 17-19
  <des fes aes>2 <des fes aes>2 |   % bar 20
  R1*3 |   % bars 21-23
  <des fes aes>2 <des fes aes>2 |   % bar 24
  R1*8 |   % bars 25-32
  \bar "|."
}

organChords = \chordmode {
  des1*4:m |   % bar 1-4
  ges1*2:m |   % bar 5-6
  des1*4:m |   % bar 7-10
  des1*3:m |   % bar 11-13
  ges1*2:m |   % bar 14-15
  des1*4:m |   % bar 16-19
  des1*4:m |   % bar 20-23
  des1:m |   % bar 24
  s1*8 |
}

\score {
  \removeWithTag #(if showStandardStaff 'tabOnly 'withStaff)
  <<
    \new ChordNames \organChords
    % Standard notation, hidden when showStandardStaff = ##f
    \tag #'withStaff
    \new Staff \with {
      midiInstrument = "electric guitar (clean)"
    } {
      \clef "treble_8"
      \guitar
    }
    % The marks (coda, D.C.) are tagged so they print once, above the staff.
    \tag #'withStaff \new TabStaff \removeWithTag #'marks \guitar
    % Tab only: stems, beams and the time signature are added to the tab staff
    \tag #'tabOnly \new TabStaff \with {
      \consists "Time_signature_engraver"
      midiInstrument = "electric guitar (clean)"
    } {
      \tabFullNotation
      \guitar
    }
    % Delete the next staff for a guitar-only score.
    \new Staff \with {
      instrumentName = "Organ"
      midiInstrument = "church organ"
    } \organ
  >>
  \layout {
    \context { \Voice \omit StringNumber }
  }
  \midi { }
}
