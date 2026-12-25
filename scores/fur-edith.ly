\version "2.26.0"

\header {
  title = "Für Edith"
  composer = "Serhat Beyenir"
  poet = "Open D tuning: D-A-D-F♯-A-D"
  copyright = "June 2021"
  tagline = ##f
}

% Layout switch: ##t = standard notation + tab, ##f = tab only.
showStandardStaff = ##f

% Converted from MuseScore 4 (FurEdithJuly2026.mscz).
% Open D tuning, low to high: D2 A2 D3 F#3 A3 D4. Notes are entered at
% sounding pitch with explicit string numbers (1 = high D ... 6 = low D),
% so the tab frets match the MuseScore file exactly.

openD = \stringTuning <d, a, d fis a d'>

melody = {
  \key d \major
  \time 4/4
  \tempo 4 = 80

  \mark "Theme A" <d,\6 d'\1>8 fis8\3 <a,\5 a\2>8 fis8\3 <d\4 fis'\1>8 fis8\3 <a,\5 a\2>8 fis8\3 |   % bar 1
  <d,\6 g'\1>8 b8\3 <a,\5 d'\2>8 b8\3 <g\4 g'\1>8 b8\3 <a,\5 d'\2>8 b8\3 |   % bar 2
  <d,\6 a'\1>8 cis'8\3 <a,\5 e'\2>8 cis'8\3 <a\4 a'\1>8 cis'8\3 <a,\5 e'\2>8 cis'8\3 |   % bar 3
  <d\4 a'\1>4 <d\4 gis'\1>8 <d\4 g'\1>8 <d\4 fis'\1>4 <d\4 d'\1>4 | \break   % bar 4
  <d\6 fis'\3>8 <d\6 fis'\3>8 <cis\6 e'\3>8 <cis\6 e'\3>8 <b,\6 d'\3>8 <b,\6 d'\3>8 <g,\6 b\3>8 <g,\6 b\3>8 |   % bar 5
  <fis,\6 a\3>8 <fis,\6 a\3>8 <e,\6 g\3>8 <e,\6 g\3>8 <a,\6 cis'\3>8 <g,\6 b\3>8 <fis,\6 a\3>8 <e,\6 g\3>8 |   % bar 6
  <d,\6 fis\3>8 <e,\6 g\3>8 <fis,\6 a\3>8 <e,\6 g\3>8 <d,\6 fis\3>8 <e,\6 g\3>8 <d,\6 fis\3>4 | \break   % bar 7
  \mark "Theme B" <d\6 d'\1>4 d8\4 fis'8\3 d8\6 d'8\1 d4\4 |   % bar 8
  <b,\6 d'\1>4 d8\4 d'8\3 b,8\6 d'8\1 d4\4 |   % bar 9
  <g,\6 d'\1>4 d8\4 b8\3 g,8\6 d'8\1 d4\4 |   % bar 10
  <a,\6 d'\1>4 d8\4 cis'8\3 a,8\6 d'8\1 d4\4 | \break   % bar 11
  <d\6 fis'\3>8 r8 d'8\1 a8\2 <b,\6 d'\3>8 r8 d'8\1 a8\2 |   % bar 12
  <g,\6 b\3>8 r8 d'8\1 a8\2 <a,\6 cis'\3>8 r8 d'8\1 cis'8\3 |   % bar 13
  <d\6 fis'\3>8 r8 d'8\1 a8\2 <b,\6 d'\3>8 r8 d'8\1 a8\2 |   % bar 14
  <g,\6 b\3>8 r8 d'8\1 a8\2 <a,\6 cis'\3>8 r8 d'8\1 cis'8\3 | \break   % bar 15
  \mark "Theme A" <d,\6 d'\1>8 fis8\3 <a,\5 a\2>8 fis8\3 <d\4 fis'\1>8 fis8\3 <a,\5 a\2>8 fis8\3 |   % bar 16
  <d,\6 g'\1>8 b8\3 <a,\5 d'\2>8 b8\3 <g\4 g'\1>8 b8\3 <a,\5 d'\2>8 b8\3 |   % bar 17
  <d,\6 a'\1>8 cis'8\3 <a,\5 e'\2>8 cis'8\3 <a\4 a'\1>8 cis'8\3 <a,\5 e'\2>8 cis'8\3 |   % bar 18
  <d\4 a'\1>4 <d\4 gis'\1>8 <d\4 g'\1>8 <d\4 fis'\1>4 <d\4 d'\1>4 | \break   % bar 19
  \mark "Theme C" <a\4 a'\1>4 cis'4\3 <a\4 e'\2>8 cis'8\3 e'8\2 cis'8\3 |   % bar 20
  <cis'\4 cis''\1>4 e'4\3 <cis'\4 gis'\2>8 e'8\3 gis'8\2 f'8\3 |   % bar 21
  <d'\4 d''\1>4 fis'4\3 <d'\4 a'\2>8 fis'8\3 a'8\2 fis'8\3 |   % bar 22
  <d'\4 d''\1>4 f'4\3 <d'\4 a'\2>8 f'8\3 a'8\2 fis'8\3 | \break   % bar 23
  <cis'\4 cis''\1>4 e'4\3 <cis'\4 gis'\2>8 e'8\3 gis'8\2 f'8\3 |   % bar 24
  <b\4 b'\1>4 d'4\3 <b\4 fis'\2>8 d'8\3 fis'8\2 ees'8\3 |   % bar 25
  <gis\4 gis'\1>2 <a\4 a'\1>2 |   % bar 26
  <a\4 a'\1>4 cis'4\3 e'4\2 a'4\1 |   % bar 27
  \bar "|."
}

\score {
  \removeWithTag #(if showStandardStaff 'tabOnly 'withStaff)
  <<
    % Standard notation, hidden when showStandardStaff = ##f
    \tag #'withStaff
    \new Staff \with {
      midiInstrument = "electric guitar (clean)"
    } {
      \clef "treble_8"
      \melody
    }
    \tag #'withStaff \new TabStaff \with {
      stringTunings = \openD
    } \melody
    % Tab only: stems, beams and the time signature are added to the tab staff
    \tag #'tabOnly \new TabStaff \with {
      \consists "Time_signature_engraver"
      midiInstrument = "electric guitar (clean)"
      stringTunings = \openD
    } {
      \tabFullNotation
      \melody
    }
  >>
  \layout {
    \context { \Voice \omit StringNumber }
  }
  \midi { }
}
