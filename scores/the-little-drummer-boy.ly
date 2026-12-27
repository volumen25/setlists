\version "2.24.0"

\header {
  title = "The Little Drummer Boy"
  composer = "Katherine Kennicott Davis"
  arranger = "Solo guitar arrangement"
  tagline = ##f
}

global = {
  \time 4/4
  \key c \major
  \tempo 4 = 120
}

guitarMusic = {
  \global
  <g,\6>2 <g,\6>2 |  % 1
    <g,\6>2 <g,\6>2 |  % 2
  \repeat volta 2 {
    <g\3>2. <a\3>4 |  % 3
    <b\2>2 <b\2>4 <b\2>4 |  % 4
    <c'\2>8[ <b\2>8] <c'\2>4 <b\2>2 |  % 5
    <g,\6>2 <g,\6>2 |  % 6
    <a,\5>4 <g\3>4 <g\3>4 <a\3>4 |  % 7
    <b\2>4 <b\2>4 <b\2>4 <b\2>4 |  % 8
    <c'\2>8[ <b\2>8] <c'\2>4 <b\2>2 |  % 9
    <g,\6>2 <g,\6>2 |  % 10
    <a,\5>4 <a\3>4 <b\2>4 <c'\2>4 |  % 11
    <d'\2>4 <d'\2>4 <d'\2>4 <e'\1>4 |  % 12
    <d'\2>8[ <c'\2>8] <b\2>4 <a\3>2 |  % 13
    <a,\5>2 <a,\5>2 |  % 14
    <a,\5>4 <a\3>4 <b\2>4 <c'\2>4 |  % 15
    <d'\2>4 <d'\2>4 <d'\2>4 <e'\1>4 |  % 16
    <f'\1>8[ <e'\1>8] <d'\2>4 <c'\2>2 |  % 17
    <e'\1>8[ <d'\2>8] <c'\2>4 <b\2>2 |  % 18
    <d'\2>8[ <c'\2>8] <b\2>4 <a\3>2 |  % 19
    <a,\5>2 <a,\5>2 |  % 20
    <g\3>2. <a\3>4 |  % 21
    <b\2>4 <b\2>4 <b\2>4 <b\2>4 |  % 22
    <c'\2>8[ <b\2>8] <c'\2>4 <b\2>2 |  % 23
    <g,\6>2 <g,\6>2 |  % 24
    <a\3>8[ <g\3>8] <a\3>4 <g\3>2 |  % 25
    <g,\6>2 <g,\6>2 |  % 26
    <g,\6>2 <g,\6>4 <g,\6>4 |  % 27
    <g,\6>2 <g,\6>4 <g,\6>4 |  % 28
  }
  <g\3>2. <a\3>4 |  % 29
    <b\2>4 <b\2>4 <b\2>4 <b\2>4 |  % 30
    <c'\2>8[ <b\2>8] <c'\2>4 <b\2>2 |  % 31
    <g,\6>2 <g,\6>2 |  % 32
    <a\3>8[ <g\3>8] <a\3>4 <g\3>2 |  % 33
    <g,\6>2 <g,\6>2 |  % 34
    <g,\6>2 <g,\6>4 <g,\6>4 |  % 35
    <g,\6>2 <g,\6>4 <g,\6>4 |  % 36
    <g,\6>2 <g,\6>2 |  % 37
    <g,\6>2 <g,\6>2 |  % 38
    <g,\6>1\fermata |  % 39
  \bar "|."
}

% Printed score: repeat signs shown as written.
\score {
  <<
    \new Staff {
      \clef "treble_8"
      \guitarMusic
    }
    \new TabStaff \guitarMusic
  >>
  \layout { }
}

% MIDI: repeats unfolded so bars 3-28 play twice.
\score {
  \new Staff \with { midiInstrument = "acoustic guitar (nylon)" } {
    \clef "treble_8"
    \unfoldRepeats \guitarMusic
  }
  \midi { }
}
