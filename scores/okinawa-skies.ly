\version "2.26.0"

\header {
  title = "Okinawa Skies Revisited"
  subtitle = "From Hokkaido to Okinawa"
  composer = "SB-DK"
  copyright = "May 2026"
  tagline = ##f
}

% Layout switch: ##t = standard notation + tab, ##f = tab only.
showStandardStaff = ##f

% Converted from MuseScore 4 (Okinawa_Skies_Revisited.mscz).
% Standard tuning, notes entered at sounding pitch with explicit string
% numbers (1 = high E ... 6 = low E), so the tab frets match the MuseScore file.
% Bars 9-20 are played twice.
% The file spells the third of the F minor chords (bars 2, 16, 18) as G sharp;
% here it is spelled A flat. The tab is unaffected.

% LilyPond would print the add9 chord as "9"; show it as add9, like MuseScore.
chordExceptionMusic = {
  <c e g d'>1-\markup { "add9" }
}
chordExceptions = #(append
  (sequential-music-to-chord-exceptions chordExceptionMusic #t)
  ignatzekExceptions)

guitar = {
  \key c \major
  \time 4/4
  % The file's tempo (quarter = 60) is hidden in the score, so it is hidden here too.
  \once \hide Score.MetronomeMark
  \tempo 4 = 60
  \arpeggioArrowUp

  e8\4 g8\3 c'8\2 g8\3 e8\4 a8\3 c'8\2 a8\3 |   % bar 1
  e8\4 g8\3 c'8\2 g8\3 f8\4 aes8\3 c'8\2 aes8\3 |   % bar 2
  e8\4 g8\3 b8\2 g8\3 e8\4 g8\3 c'8\2 g8\3 |   % bar 3
  <e\4 a\3 c'\2 e'\1>1 | \break   % bar 4
  a,4\5 <a\3 c'\2 e'\1>8\arpeggio <a\3 c'\2 e'\1>8\arpeggio d8\4( e8\4) <a\3 c'\2 e'\1>8\arpeggio <a\3 c'\2 e'\1>8\arpeggio |   % bar 5
  a4\3 <a\3 c'\2 e'\1>8\arpeggio <a\3 c'\2 e'\1>8\arpeggio g,4\6 f,4\6 |   % bar 6
  e,4\6 <g\3 b\2 e'\1>8\arpeggio <g\3 b\2 e'\1>8\arpeggio a,8\5( b,8\5) <g\3 b\2 e'\1>8\arpeggio <g\3 b\2 e'\1>8\arpeggio |   % bar 7
  e4\4 <g\3 b\2 e'\1>8\arpeggio <g\3 b\2 e'\1>8\arpeggio c4\5 b,4\5 | \break   % bar 8
  \repeat volta 2 {
    a,4\5 <a\3 c'\2 e'\1>4 d8\4( e8\4) <a\3 c'\2 e'\1>4 |   % bar 9
    a,8\5 a8\3 c'8\2 e'8\1 e8\4 a8\3 c'8\2 e'8\1 |   % bar 10
    e,4\6 <g\3 b\2 e'\1>4 a,8\5( b,8\5) <g\3 b\2 e'\1>4 |   % bar 11
    e,8\6 g8\3 b8\2 e'8\1 b,8\5 g8\3 b8\2 e'8\1 | \break   % bar 12
    a,8\5^\markup { \fret-diagram-verbose #'((mute 6) (open 5) (place-fret 4 2) (place-fret 3 2) (place-fret 2 1) (open 1)) } e8\4 a8\3 e8\4 e8\4 a8\3 c'8\2 a8\3 |   % bar 13
    g,8\6^\markup { \fret-diagram-verbose #'((place-fret 6 3) (place-fret 5 2) (open 4) (open 3) (open 2) (place-fret 1 3)) } b,8\5 d8\4 b,8\5 b,8\5 d8\4 g8\3 d8\4 |   % bar 14
    e,8\6^\markup { \fret-diagram-verbose #'((open 6) (place-fret 5 2) (place-fret 4 2) (open 3) (open 2) (open 1)) } b,8\5 e8\4 b,8\5 b,8\5 e8\4 g8\3 e8\4 |   % bar 15
    f,8\6^\markup { \fret-diagram-verbose #'((barre 6 1 1) (place-fret 5 3) (place-fret 4 3)) } c8\5 f8\4 c8\5 c8\5 f8\4 aes8\3 f8\4 | \break   % bar 16
    e8\4 g8\3 c'8\2 g8\3 e8\4 bes8\3 c'8\2 bes8\3 |   % bar 17
    f8\4 a8\3 c'8\2 a8\3 f8\4 aes8\3 c'8\2 aes8\3 |   % bar 18
    e8\4 g8\3 c'8\2 g8\3 f8\4 g8\3 b8\2 g8\3 |   % bar 19
    a,8\5 f8\4 g8\3 f8\4 r8 <e\4 a\3 c'\2 e'\1>8 c'4\2 | \break   % bar 20
  }
  a,4\5 <a\3 c'\2 e'\1>8\arpeggio <a\3 c'\2 e'\1>8\arpeggio d8\4( e8\4) <a\3 c'\2 e'\1>8\arpeggio <a\3 c'\2 e'\1>8\arpeggio |   % bar 21
  a4\3 <a\3 c'\2 e'\1>8\arpeggio <a\3 c'\2 e'\1>8\arpeggio g,4\6 f,4\6 |   % bar 22
  e,4\6 <g\3 b\2 e'\1>8\arpeggio <g\3 b\2 e'\1>8\arpeggio a,8\5( b,8\5) <g\3 b\2 e'\1>8\arpeggio <g\3 b\2 e'\1>8\arpeggio |   % bar 23
  e4\4 <g\3 b\2 e'\1>8\arpeggio <g\3 b\2 e'\1>8\arpeggio c4\5 b,4\5 | \break   % bar 24
  a,4\5 <a\3 c'\2 e'\1>4 d8\4( e8\4) <a\3 c'\2 e'\1>4 |   % bar 25
  a,8\5 a8\3 c'8\2 e'8\1 e8\4 a8\3 c'8\2 e'8\1 |   % bar 26
  e,4\6 <g\3 b\2 e'\1>4 a,8\5( b,8\5) <g\3 b\2 e'\1>4 |   % bar 27
  a2\3 g,4\6 f,4\6 |   % bar 28
  g,2\6 r4 f,4\6 |   % bar 29
  e,1\6 |   % bar 30
  \bar "|."
}

chordSymbols = \chordmode {
  a8*4:m7   % bar 1
  a8*4:m   % bar 1 beat 3
  a8*4:m7   % bar 2
  f8*4:m   % bar 2 beat 3
  e8*4:m   % bar 3
  a8*4:m   % bar 3 beat 3
  a8*8:m   % bar 4
  a8*16:m   % bar 5
  e8*16:m   % bar 7
  a8*16:m   % bar 9
  e8*16:m   % bar 11
  a8*8:m   % bar 13
  g8*8   % bar 14
  e8*8:m   % bar 15
  f8*8:m   % bar 16
  c8*4/+e   % bar 17
  c8*4:7/+e   % bar 17 beat 3
  f8*4   % bar 18
  f8*4:m   % bar 18 beat 3
  c8*4/+e   % bar 19
  g8*4:7/+e   % bar 19 beat 3
  f8*5:3.5.9/+a   % bar 20
  a8*3:m   % bar 20 beat 3
  a8*16:m   % bar 21
  e8*16:m   % bar 23
  a8*16:m   % bar 25
  e8*32:m   % bar 27
}

\score {
  \removeWithTag #(if showStandardStaff 'tabOnly 'withStaff)
  <<
    \new ChordNames \with { chordNameExceptions = #chordExceptions } \chordSymbols
    % Standard notation, hidden when showStandardStaff = ##f
    \tag #'withStaff
    \new Staff \with {
      midiInstrument = "electric guitar (clean)"
    } {
      \clef "treble_8"
      \guitar
    }
    \tag #'withStaff \new TabStaff \guitar
    % Tab only: stems, beams and the time signature are added to the tab staff
    \tag #'tabOnly \new TabStaff \with {
      \consists "Time_signature_engraver"
      midiInstrument = "electric guitar (clean)"
    } {
      \tabFullNotation
      \guitar
    }
  >>
  \layout {
    \context { \Voice \omit StringNumber }
  }
  \midi { }
}
