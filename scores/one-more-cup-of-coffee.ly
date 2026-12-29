\version "2.24.0"

% Converted from One_More_Cup_of_Coffee.pdf. Sounding pitches; treble_8 clef.
% Alternate: E major (G sharp) in the E bars; F bass (not G) in the F bars.

\header {
  title = "One More Cup of Coffee"
  poet = "Bob Dylan"
  composer = "Bob Dylan"
  tagline = ##f
}

% One-bar strum pattern: full chord, bass pair, upper three strings
amStrum = {
  <e' c' a e a,>8 <e a,> <e' c' a e a,> <e' c' a e a,>16 <e' c' a>~
  <e' c' a> <e' c' a> <e' c' a e a,>8 <e' c' a e a,> <e' c' a e a,> |
}
gStrum = {
  <g' b g d b, g,>8 <b, g,> <g' b g d b, g,> <g' b g d b, g,>16 <g' b g>~
  <g' b g> <g' b g> <g' b g d b, g,>8 <g' b g d b, g,> <g' b g d b, g,> |
}
fStrum = {
  <f' c' a f c f,>8 <c f,> <f' c' a f c f,> <f' c' a f c f,>16 <f' c' a>~
  <f' c' a> <f' c' a f> <f' a f c f,>8 <f' c' a f c f,> <f' c' a f c f,> |
}
eStrum = {
  <e' b gis e b, e,>8 <b, e,> <e' b gis e b, e,> <e' b gis e b, e,>16 <e' b gis>~
  <e' b gis> <e' b gis> <e' b gis e b, e,>8 <e' b gis e b, e,> <e' b gis e b, e,> |
}

music = {
  \time 4/4
  \tempo 4 = 70
  % 1
  e,8 g, a,4 <e' c' a e a,> <e' c' a e a,>8 <e' c' a e a,> |
  \repeat volta 2 {
    % 2
    <e' c' a e a,>8 <e' c' a e a,> <g'\1 b\2 a\3 d\4 b,\5 g,\6> <b,\5 g,\6>
    a\4 b\4 a\4 g\4 |
    % 3
    f8\4 g\4 a\4 g\4 f\4 e\4 <gis\3 e\4 b,\5>4 |
    % 4
    e,8 g, a,4 <e' c' a e a,>2:16 |
    \break
    % 5-8
    \amStrum \gStrum \fStrum \eStrum
    \break
    % 9
    e,8 f, fis,2.:16 |
    % 10-12
    \amStrum \gStrum \fStrum
    \break
    % 13
    \eStrum
    % 14-17
    <f' c' a f c f,>1 |
    <e' b gis e b, e,>2 <e' b gis e b, e,> |
    <f' c' a f c f,>1 |
    <e' b gis e b, e,>2 <e' c' a e a,> |
  }
}

harmony = \chordmode {
  s1*4 |
  a1:m | g | f | e |
  s1 |
  a1:m | g | f | e |
  f1 | e | f | e2 a:m |
}

\score {
  <<
    \new ChordNames \harmony
    \new StaffGroup <<
      \new Staff \with { instrumentName = "Acoustic Guitar" \omit StringNumber } {
        \clef "treble_8" \music
      }
      \new TabStaff \with { stringTunings = #guitar-tuning } {
        \clef moderntab \tabFullNotation \music
      }
    >>
  >>
  \layout { indent = 30\mm }
}

% MIDI only: repeats and tremolos written out, one guitar part (no doubling)
\score {
  \unfoldRepeats
  \new Staff \with { midiInstrument = "acoustic guitar (steel)" } \music
  \midi { }
}
