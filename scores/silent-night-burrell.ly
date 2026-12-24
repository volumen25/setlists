\version "2.24.0"

\header {
  title = "Silent Night"
  poet = "Joseph Mohr"
  composer = "Franz Xaver Gruber"
  tagline = ##f
}

global = {
  \time 3/4
  \key c \major
  \tempo 4 = 60
}

chordNames = \chordmode {
  \set chordChanges = ##t
  g2.*4 | d2. | d2.:6 | g2.*2 |
  c2.*2 | g2.*2 | c2.*2 | g2.*2 |
  d2.*2 | g2.*2 | g2. | d2. | g2.*2 | g2.
}

guitarMusic = {
  \global
  \repeat volta 2 {
    <g,\6 d'\2>8 <d\4>8 <g\3>8 <e'\1>8 <d'\2>8 <g\3>8 |  % 1
    <g,\6 b\2>8 <d\4>8 <g\3>8 <b\2>8 <g\3>8 <d\4>8 |  % 2
    <g,\6 d'\2>8 <d\4>8 <g\3>8 <e'\1>8 <d'\2>8 <g\3>8 |  % 3
    <g,\6 b\2>8 <d\4>8 <g\3>8 <b\2>8 <g\3>8 <d\4>8 |  % 4
    <d\4 a'\1>8 <d'\3>8 <fis'\2>8 <a'\1>8 <fis'\2>8 <d'\3>8 |  % 5
    <d\4 fis'\1>8 <a\3>8 <b\2>8 <fis'\1>8 <b\2>8 <a\3>8 |  % 6
    <g,\6 g'\1>8 <g\3>8 <b\2>8 <g'\1>8 <b\2>8 <g\3>8 |  % 7
    <g,\6 d'\2>8 <d\4>8 <g\3>8 <d'\2>8 <g\3>8 <d\4>8 |  % 8
    <c\5 e'\1>8 <g\3>8 <c'\2>8 <e'\1>8 <c'\2>8 <g\3>8 |  % 9
    <c\6 g'\2>8 <d\4>8 <g\3>8 <fis'\2>8 <e'\2>8 <g\3>8 |  % 10
    <g,\6 d'\2>8 <d\4>8 <g\3>8 <e'\1>8 <d'\2>8 <g\3>8 |  % 11
    <g,\6 b\2>8 <d\4>8 <g\3>8 <b\2>8 <g\3>8 <d\4>8 |  % 12
    <c\5 e'\1>8 <g\3>8 <c'\2>8 <e'\1>8 <c'\2>8 <g\3>8 |  % 13
    <c\6 g'\2>8 <d\4>8 <g\3>8 <fis'\2>8 <e'\2>8 <g\3>8 |  % 14
    <g,\6 d'\2>8 <d\4>8 <g\3>8 <e'\1>8 <d'\2>8 <g\3>8 |  % 15
    <g,\6 b\2>8 <d\4>8 <g\3>8 <b\2>8 <g\3>8 <d\4>8 |  % 16
    <d\4 a'\1>8 <d'\3>8 <fis'\2>8 <a'\1>8 <fis'\2>8 <d'\3>8 |  % 17
    <d\4 c''\1>8 <d'\3>8 <fis'\2>8 <a'\1>8 <fis'\2>8 <d'\3>8 |  % 18
    <d\4 g'\2>8 <d'\3>8 <g'\2>8 <e'\1>8 <g'\2>8 <d'\3>8 |  % 19
    <d\4 b'\1>8 <d'\3>8 <g'\2>8 <b'\1>8 <g'\2>8 <d'\3>8 |  % 20
    <g,\6 g'\1>8 <g\3>8 <d'\2>8 <g\3>8 <b\2>8 <g\3>8 |  % 21
    \break
    <a,\5 d'\2>8 <d\4>8 <a\3>8 <c'\2>8 <a\3>8 <d\4>8 |  % 22
    <g,\6 g\3>8 <d\4>8 <g\3>8 <b\2>8 <g\3>8 <d\4>8 |  % 23
  }
  \alternative {
    {
      <g,\6 g\3>8 <d\4>8 <g\3>8 <b\2>8 <g\3>8 <d\4>8 |  % 24
    }
    {
      <g,\6 b,\5 d\4 g\3 b\2 g'\1>2. |  % 25
      \bar "|."
    }
  }
}

\score {
  <<
    \new ChordNames \chordNames
    \new Staff \with { midiInstrument = "acoustic guitar (nylon)" } {
      \clef "treble_8"
      \guitarMusic
    }
    \new TabStaff \guitarMusic
  >>
  \layout { }
  \midi { }
}
