\version "2.24.0"


% Sounding pitches are entered; the treble_8 clef prints them as guitar notation.
% \1 ... \6 are string numbers (they drive the TAB). Practice goal: 75% = 82 bpm.

\header {
  title = "Nocturne"
  subtitle = "Julian Lage, Arclight (2016)"
  composer = "Music by Spike Hughes and His Negro Orchestra (1933)"
  tagline = ##f
}

vib = \markup \concat {
  \musicglyph "scripts.trill_element" \musicglyph "scripts.trill_element"
  \musicglyph "scripts.trill_element" \musicglyph "scripts.trill_element"
}

harmony = \chordmode {
  s2
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  % 9-16
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  % 17-24
  fes2:6 ges:7 | ces:9 ges:7 |
  \once \override ChordName.text = \markup { "F" \raise #0.6 \smaller \flat \super "13" } fes2:13 c4:9 ces:9 | bes1:9.11+ |
  fes2:6 ges:7 | ces:9 ges:7 | bes1:m | as2:7.13- f:7 |
  % 25-48 (A3, A4, A5)
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  % 49-56 (B2)
  fes2 ges | ces1 | fes2:7 c4:7 ces:7 | bes1:9- |
  fes2 ges:7 | ces1 | bes1:m | as2:7.13- f:7 |
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  % 65-72 (B3)
  fes2:6 ges:7 | ces1:9 | fes2 c4:9 ces:9 | bes1:9 |
  fes2:6 ges:7 | ces1:9 | bes1:m | as2:7.13- f:7 |
  bes2:m as | des1:6 | bes2:m as | des1:6 |
  ges2:maj7 f:7 | bes:m ges | es:m7 as:7 | des1 |
  s1 |
}

music = {
  \key des \major
  \time 4/4
  \tempo \markup { \concat { \smaller \note {4} #UP " = 110" } \hspace #2
    "Swing: " \rhythm { 8[ 8] } " = " \rhythm { \tuplet 3/2 { 4 8 } } }
  \partial 2
  \mark \markup \box "A1"
  \grace es'8-3\2 ( \glissando f'4\2 )\mf
    ^\markup \italic "Pick; add fingers for strings far apart"
  as'4-1\1^"bend ½" |
  \bar "||"

  % 1
  << { bes'2-4\1~^\vib bes'4\1 as'-1\1 }
     \\ { des'2-3\3\mf c'-2\3 } >> |
  % 2
  << { f'2.-4\2 f'8-4\2 as'-1\1 }
     \\ { as2.-3\4~ as8\4 r } >> |
  % 3
  bes'4-3\1^\vib bes'\1 \tuplet 3/2 { bes'4\1 c''-4\1 as'-1\1 } |
  % 4
  << { f'2.-4\2^\vib \tuplet 3/2 { r8 des'-1\2 ( es'-2\2 ) } }
     \\ {
       \tuplet 3/2 { r4 as-3\4^\markup \italic "let ring" bes-1\3~ }
       bes4\3 s4 } >> |
  \break

  % 5
  << { f'2-4\2~^\vib f'8\2 r \grace fes'8-4\2 ( es'8\2 ) des'-1\2~ }
     \\ {
       r4. bes8-1\3_\markup \italic "let ring" a-1\3[ f-2\4] r4 } >> |
  % 6
  des'4\2~^\vib <des'\2 bes-2\3>~ <des'\2 bes\3>4. a8-1\3 |
  % 7
  bes8-2\3[ des'-1\2] es'-3\2[ \parenthesize es'\2]~
  \parenthesize es'4\2^"bend ½, release" bes8-2\3[ des'-1\2]~ |
  % 8
  des'4.\2^\vib \once \stemDown f8-2\4
  \grace es'8-3\2 ( \glissando f'4\2 )^\vib as'4-1\1 |
  \bar "||"
  \break

  \mark \markup \box "A2"
  % 9
  << { bes'2\1~^\vib bes'4\1 as'\1 } \\ { des'2\3 c'\3 } >> |
  % 10
  << { f'2.\2 f'8\2 as'\1 }
     \\ { as2\4^\markup \italic "let ring" bes8\3[ as\4] r4 } >> |
  % 11
  << { bes'4\1^\vib bes'\1 \tuplet 3/2 { bes'\1( \glissando c''\1) as'\1 } }
     \\ { des'4\3 des'\3 \tuplet 3/2 { des'\3 \glissando es'\3 c'\3 } } >> |
  % 12-13
  << { f'2.\2^\vib \tuplet 3/2 { r8 des'\2( \glissando es'\2 } |
       f'2\2)^\vib r4 \grace fes'8\2( es'8\2) des'\2~ | }
     \\ { as4.\4^\markup \italic "let ring" bes8\3 as4\4 r4 |
       r4 bes\3_\markup \italic "let ring" a8\3[ f\4] r4 | } >>
  % 14
  << { des'4\2~^\vib <des'\2 bes\3>~ <des'\2 bes\3>4. a8\3 }
     \\ { r2 ges8\4^\markup \italic "let ring" bes\3 des'\2 r } >> |
  \break
  % 15-16
  << { bes8\3[ des'\2] \tuplet 3/2 { es'4\2 es'\2^"bend ½" es'\2^"¼, release" }
         bes8\3[ des'\2]~ |
       des'2\2~^\vib des'4\2 r | }
     \\ { s1 |
       r4. bes8-3\3 e!8-2\4\<^\markup \italic "let ring" f-4\4 as-1\3 ces'\2\! | } >>
  \bar "||"
  \break

  \mark \markup \box "B1"
  \set Staff.connectArpeggios = ##t
  \arpeggioArrowUp
  % 17
  << { des'2-4\2\arpeggio^\vib des'4.-2\2\arpeggio^\vib des'8-4\2 }
     \\ { <fes,\6 ces-2\5 fes-3\4 as-1\3>2\arpeggio\f <fes-1\4 bes-3\3>\arpeggio } >> |
  % 18
  << { des'4-2\2\arpeggio des'8\2[ des'-2\2]~ des'2\2 }
     \\ { <es-1\4 beses\3>2\arpeggio fes8-1\4^\markup \italic "let ring" bes4-3\3 fes8\4 } >> |
  % 19
  r8 <as\3 des'\2>\arpeggio <as\3 des'\2>\arpeggio[ <as\3 des'\2>\arpeggio]
  <e\4 bes\3 d'\2>4\arpeggio^\vib <es\4 beses\3 des'\2>\arpeggio |
  % 20
  << { c'1\2\arpeggio }
     \\ { <d\4 as\3>4\arpeggio^\markup \italic "let ring" e'!\1 as8\3 c'4\2 d8\4 } >> |
  \break
  % 21
  << { des'4.\2\arpeggio^\vib des'8\2
       \tuplet 3/2 { r4 <fes\4 bes\3>\arpeggio des'\2 } }
     \\ { <fes,\6 ces\5 fes\4 as\3>2\arpeggio s2 } >> |
  % 22
  << { des'4\2\arpeggio des'8\2[ des'\2] r\> \parenthesize bes\3
       \tuplet 3/2 { r8 bes-1\3 b!-2\3\! } }
     \\ { <es\4 beses\3>2\arpeggio s2 } >> |
  % 23
  c'4-3\3~^\vib\mf \tuplet 3/2 { c'8\3 f-1\4 c'-3\3 } bes4.\3\trill as16-4\4( f-1\4) |
  % 24
  fes4.-1\4 r8 \grace es'8-3\2( \glissando f'4\2) as'-1\1^\vib |
  \bar "||"

  \break
  \mark \markup \box "A3"
  % 25
  <bes'\1 f'\2 des'\3>2~ <bes' f' des'>4 <as'\1 es'\2 c'\3>8 r |
  % 26
  << { f'2.\2 f'8\2 as'\1 } \\ { <bes\3 as\4>2~ <bes as>8 as\4 r4 } >> |
  % 27
  << { bes'4\1^\vib bes'\1^\vib \tuplet 3/2 { bes'\1 c''\1 as'\1 } }
     \\ { r8 des'\3~ des' des'\3~ \tuplet 3/2 { des'4 r c'\3 } } >> |
  % 28
  << { f'2\2^\vib r8 des'\3~ \tuplet 3/2 { des' es'\2 e'!\2 } }
     \\ { as8\4^\markup \italic "let ring" bes4.\3 as8\4 r r4 } >> |
  % 29-30
  << { f'2\2~ f'4 \grace fes'8\2( es'8\2) des'\2~ |
       des'4~^\vib <des'\2 bes\3>~ <des' bes>4. a8\3 | }
     \\ { r8 bes4.\3 a8\3^\markup \italic "let ring" f\4 r4 | s1 | } >>
  % 31
  bes8\3 des'\2 es'\2 es'\2^"bend ½" es'4\2^"¼, release" bes8\3 des'\2~ |
  % 32
  des'8\2-.^\vib r e'!\2 f'\2 e'\2 f'\2 e'\2 f'\2 |
  \bar "||"
  \break

  % Pencil note on the chart, bar 33: same pitches on string 2, frets 9, 11.
  \mark \markup \box "A4"
  \ottava #1
  % 33
  \grace as'8\1( \glissando bes'2\1)^\vib des''\1 |
  % 34
  \grace es''8\1( \glissando f''2.\1)^\vib \grace fes''8\1( es''8\1) des''\1-> |
  % 35-36
  << { es''8\1 des''\1 bes'\2 f'\3 as'\2( \glissando bes'\2) f'\3 as'\2~ |
       as'2.\2 \ottava #0 \tuplet 3/2 { r8 es'\2 e'!\2 } | }
     \\ { s1 | \tuplet 3/2 { r8 as4\5\mf } des'8\4^\markup \italic "let ring" as\5~ as4\5 r | } >>
  % 37-38
  << { f'4\2^\vib f'8\2^\vib f'\2~ f'4 \grace fes'8\2( es'8\2) des'\2~ |
       des'4.~^\vib <des'\2 bes\3>8~ <des' bes>4. a8\3-> | }
     \\ { r8 ges\4~ <ges bes\3>4 a!8\3~ <a f\4> r4 | s1 | } >>
  % 39
  bes8\3 des'\2-. \tuplet 3/2 { es'4\2 es'\2^"bend ½" es'\2^"¼, release" } bes4\3 |
  % 40
  << { des'2\2^\vib r4 r }
     \\ { r4 e!8\4 f\4 as\3 des'\2 \grace e'!8\2( \glissando f'8\2) as'\1 } >> |
  \bar "||"
  \break

  \mark \markup \box "A5"
  % 41
  << { bes'2\1^\vib as'4.\1~ as'8\1 } \\ { des'2\3 c'4.\3~ c'8\3 } >> |
  % 42
  \ottava #1
  << { \grace e''8\1( \glissando f''4.\1) es''8\1 des''\1 as'\2 a'!\2 f''\1 }
     \\ { \grace g'8\3( \glissando as'4.\3) ges'8\3 f'\3 des'\4~ des' r } >> |
  % 43
  << { es''8\1 des''\1 bes'\2 as'\2 beses'\2~ <as''\1 beses'\2> g''!\1 ges''\1 }
     \\ { f'2\3 s2 } >> |
  % 44
  f''2\1^\vib r4 \tuplet 3/2 { f''8\2-> as''\1-> bes''\1-> } |
  % 45
  bes''4\1^\vib \grace fes''8\2( es''8\2) des''\2
  \tuplet 3/2 { r8 <es''\2 \parenthesize a'!\3>4 } \tuplet 3/2 { des''4\2 f''!8\2~ } |
  % 46
  \tuplet 3/2 { f''8\2 bes'4\2 } bes'8\2 des''\2->~ des''\2 des''\2 as'\2-> bes'\2->~ |
  % 47
  bes'4\2 \ottava #0 es'8\3^"bend ¼ to ½" <bes'\1 es'\3>
  as'\2 \grace fes'8\3( es'8\3) as\4 bes\4 |
  % 48
  des'8\3\< e'!\2 f'\2 as'\1\! \tuplet 3/2 { des'\3\f es'\2 as'\1 } \tuplet 3/2 { f'\2 des'\3 as\4 } |
  \bar "||"
  \break

  \mark \markup \box "B2"
  % 49
  \arpeggioArrowUp
  <fes'\2 ces'\3 as\4>2\f\arpeggio^\vib~ <fes' ces' as>8 ges8\4~ <des'\2 bes\3 ges\4>4 |
  % 50
  <fes'\1 des'\2 bes\3>4^\markup \italic "let ring" <es'\2 ces'\3> fes'8\1 es'\2~ <es' ces'\3> beses\3 |
  % 51
  as8\3 <ces\5 eses\4 as\3 ces'\2 fes'\1>4.\arpeggio
  <e\4 bes\3 ces'\2>4\arpeggio <es\4 beses\3 ces'\2>\arpeggio |
  % 52
  <bes,\5 d!\4 as\3 ces'\2>2.\arpeggio \tuplet 3/2 { r8 e,!\6 f,\6 } |
  % 53
  \tuplet 3/2 { ges,8\6 g,!\6 as,\6 } \tuplet 3/2 { ces\5 fes\4 f!\4 }
  \tuplet 3/2 { ges\4 bes\3 des'\2 } \tuplet 3/2 { fes'\2 des'\2 d'!\2 } |
  % 54
  \tuplet 3/2 { es'8\2 ces'\3 ges\4 } \tuplet 3/2 { ces''\1 ges'\2 es'\3 }
  \tuplet 3/2 { ces'\4 es'\3 ges'\2 } \tuplet 3/2 { ces''\1 es'\3 d'!\3 } |
  % 55
  \ottava #1
  \tuplet 3/2 { des'8\3 f'\2 bes'\1 } \tuplet 3/2 { es'\3 f'\2 c''\1 }
  \tuplet 3/2 { r des''\1 as'\2 } \tuplet 3/2 { f'\3 ges'\3 e'!\3 } |
  % 56
  \tuplet 3/2 { f'8\3 a'!\2 c''\1 } \tuplet 3/2 { des''\1 d''!\1 es''\1\glissando }
  \tuplet 3/2 { e''!\1 e''\1\glissando f''\1\glissando }
  \tuplet 3/2 { ges''\1\glissando g''!\1\glissando as''16\1\glissando a''!\1 } |
  \bar "||"
  \break

  \mark \markup \box "A6"
  % 57
  bes''2\1->~^\vib bes''4\1 as''\1 |
  % 58
  << { f''2\1^\vib r4 as''\1^"bend ¼" } \\ { as'2\3 s2 } >> |
  % 59
  << { bes''4\1^\vib bes''\1 \tuplet 3/2 { bes''\1-.( c'''\1-. as''\1-.) } }
     \\ { des''4\3 des''\3 \tuplet 3/2 { des''\3-. es''\3-. c''\3-. } } >> |
  % 60
  << { f''2\1^\vib s2 }
     \\ { \tuplet 3/2 { as'4\3( g'!\3 ges'\3 } \tuplet 3/2 { f'\3) as'\2 bes'\2 } } >> |
  % 61
  f'4.\2^\vib des''8\1 b'!4\1^"bend ½" r8 es''\1 |
  % 62
  \ottava #0
  des''4\1^\vib \tuplet 3/2 { e'!4\2-. f'\2 bes\3 } des'8\2 fes'\2~ |
  % 63
  fes'4\2^"bend ½" des'8\2 es'\2 beses\3 as\3 e!\4 f\4 |
  % 64
  des8\5\<^\markup \italic "let ring" f\4 \tuplet 3/2 { as\3 des'\2 <f\4 as\3> }
  \tuplet 3/2 { <f\4 as\3 des'\2>\arpeggio \arpeggioArrowDown <des\5 f\4 as\3>\arpeggio
                \arpeggioArrowUp <f\4 as\3 des'\2>\arpeggio }
  \tuplet 3/2 { \arpeggioArrowDown <des\5 f\4 as\3>\arpeggio \arpeggioArrowUp <f\4 as\3 des'\2>\arpeggio
                \arpeggioArrowDown <\parenthesize e,!\6 \parenthesize a,!\5 \parenthesize d!\4>\arpeggio\! } |
  \bar "||"
  \break

  \mark \markup \box "B3"
  \arpeggioArrowUp
  % 65
  <fes,\6 ces\5 fes\4 as\3 des'\2>2->\arpeggio <fes\4 bes\3 des'\2>->\arpeggio |
  % 66
  <es\4 beses\3 des'\2>2->\arpeggio~ <es beses des'>8
  \arpeggioArrowDown <es\4 beses\3 des'\2 fes'\1>\arpeggio
  \arpeggioArrowUp q\arpeggio \arpeggioArrowDown q\arpeggio |
  % 67
  fes,8\6 <ces\5 fes\4 as\3 ces'\2 fes'\1>\arpeggio
  \arpeggioArrowUp <fes,\6 ces\5 fes\4 as\3 ces'\2 fes'\1>\arpeggio
  \arpeggioArrowDown <ces\5 fes\4 as\3 ces'\2 fes'\1>\arpeggio
  \arpeggioArrowUp <c\5 e\4 bes\3 d'!\2 g'!\1>4\arpeggio <ces\5 es\4 beses\3 des'\2 ges'\1>\arpeggio |
  % 68
  <bes,\5 d!\4 as\3 c'\2 f'\1>4\arpeggio~
  \tuplet 3/2 { q8\glissando \arpeggioArrowDown <bes\5 d'!\4 as'\3 c''\2 f''\1>\arpeggio q }
  \tuplet 3/2 { \arpeggioArrowUp q\arpeggio \arpeggioArrowDown q\arpeggio \arpeggioArrowUp q\arpeggio }
  \tuplet 3/2 { \arpeggioArrowDown q\arpeggio \arpeggioArrowUp q\arpeggio \arpeggioArrowDown q\arpeggio } |
  \arpeggioArrowUp
  \break
  % 69
  <bes\5 d'!\4 as'\3 c''\2 f''\1>8\arpeggio <\xNote a,!\5 \xNote d!\4>
  \tuplet 3/2 { fes,4\6~ <fes,\6 ces\5 fes\4 as\3 des'\2>\arpeggio <fes\4 bes\3>\arpeggio }
  <fes\4 bes\3 des'\2>8\arpeggio <\parenthesize a,!\5 \parenthesize d!\4> |
  % 70
  <ces\5 es\4 beses\3 des'\2>2\arpeggio \tuplet 3/2 { r4 bes\3 b!\3 } |
  % 71
  c'4\3~^\vib \tuplet 3/2 { c'8\3 f\4 c'\3 } bes4.\3 as32\4(\> g!\4 ges\4 f\4) |
  % 72
  fes2\4\! \grace es'8\2->( \glissando f'4\2) as'\1^\vib |
  \bar "||"
  \break

  \mark \markup \box "A7"
  % 73
  << { bes'2\1~\mf bes'4\1 as'\1\glissando } \\ { des'2\3 c'\3 } >> |
  % 74
  << { f'2\1~ \tuplet 3/2 { f'4\1 \grace es'8\2( \glissando f'4\2) as'\1 } }
     \\ { r4 as\3~ as r } >> |
  % 75
  << { bes'4\1^\vib bes'\1 \tuplet 3/2 { bes'\1->-.( c''\1-. as'\1 } }
     \\ { des'2\3 \tuplet 3/2 { des'4\3->-. es'\3-. c'\3 } } >> |
  % 76
  << { f'2.\2)^\vib des'8\2( \glissando es'\2) } \\ { as2.\4 r4 } >> |
  % 77-78
  << { f'2\2^\vib r4 \grace fes'8\2( es'8\2) des'\2~ |
       des'4~^\vib^\markup \italic "ritardando" <des'\2 bes\3>~ <des' bes>4. a!8\3 | }
     \\ { r4 bes\3 a!8\3~ <a f\4> r4 | r2 ges4.\4^\markup \italic "let ring" r8 | } >>
  % 79
  bes8\3^\markup \italic "Straight eighths" des'\2 es'\2~ \parenthesize es'\2^"bend ½"
  es'4\2^"¼, release"\fermata bes8\3-.\fermata <ces'\4 des'\3>32->(~ <des'\4 des'\3>16.)~ |
  % 80
  <des'\4 des'\3>2.^\markup \italic "Free time" f16\5\pp f\5 as\4 as\4 |
  % 81
  des'16\3^"½B VI" as\4 f\5 as\4 f\5 as'\2 des'8\3 des''2\1\fermata |
  \bar "|."
}

\score {
  <<
    \new ChordNames \harmony
    \new StaffGroup <<
      \new Staff \with { instrumentName = "Elec. Gtr." \omit StringNumber } {
        \clef "treble_8" \music
      }
      \new TabStaff \with { stringTunings = #guitar-tuning } {
        \clef moderntab \music
      }
    >>
  >>
  \layout { }
}

\score {
  <<
    \new ChordNames \harmony
    \new StaffGroup <<
      \new Staff \with { instrumentName = "Elec. Gtr." \omit StringNumber } {
        \clef "treble_8" \music
      }
      \new TabStaff \with { stringTunings = #guitar-tuning } {
        \clef moderntab \music
      }
    >>
  >>
  \layout { }
  \midi {
    \tempo 4 = 110
    % Optional: \set Staff.midiInstrument = "electric guitar (clean)"
  }
}