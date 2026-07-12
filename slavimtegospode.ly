\version "2.22.0"

\header {
  title = "391. Slavim Te, Gospode"
  composer = "Johann Sebastian Bach"
}

\markup { \vspace #1 }

global = {
  \key a \major
  \time 3/4
  \tempo "Svečano"
}

% Gornji glas (Sopran)
soprano = \relative c'' {
  \global
  
  % 1. RED: 3 takta
  a4 a e' | cis4. b8 a4 | gis4. fis8 e4 | \break
  
  % 2. RED: 3 takta
  a4 b4 cis8 d8  | b2 a4 | cis4. b8 cis4 | \break
  
  % 3. RED: 4 takta
  d2. | cis4. d8 e4 | e4. d8 cis4 | b2. | \break
  
  % 4. RED (Zadnji red): 3 takta
  e,4 fis4 gis4 | a4 b4 cis8 d8 | b2 a4 \bar "|."
}


% Akordi
harmonies = \chordmode {
  a2. | a2. | e2. |
  a4 e4 a4 | e4 e4:sus4 a4 | a2. |
  b2.:m  | e | a2 d | a e |
  a2 b:7 | a1 | e1 |
}

% Tekst
verseOne = \lyricmode {
  \set stanza = "1. "
  Sla -- vim Te, Go -- spo -- de, Bo -- že naš,
  od sr ca --- svo -- ga.
  Bla -- žen je dan kad sam Te za -- zva -- o ja,
  jer si u -- sli -- ša -- o me - ne.
  
}

verseTwo = \lyricmode {
  \set stanza = "2. "
  Te -- bi će, Go -- spo -- de, pje -- va -- ti stvo -- re -- nja Tvo -- ja
  i bla -- go -- sli -- vljat će pu -- to -- ve mu -- dro -- sti Tvo -- je.
  O -- tac si blag, Stvo -- ri -- telj sve -- mo -- guć Ti,
  de -- sni -- ca Tvo -- ja me šti -- ti!
  Kla -- njam se po -- niz -- no pred To -- bom
  u cr -- kvi Tvo -- joj.
}

verseThree = \lyricmode {
  \set stanza = "3. "
  Go -- spod je pre -- vi -- šnji O -- tac naš, mi dje -- ca Njeg -- va.
  On nas pun lju -- ba -- vi pro -- ma -- tra s pri -- je -- sto -- lja svo -- ga.
  A -- ko i jad du -- šu nam pri -- ti -- šće kad,
  o -- sta -- vit' Bog naš nas ne -- će.
}

\score {
  <<
    \new ChordNames { \harmonies }
    \new Staff <<
      \mergeDividedNotes
      \new Voice = "soprano" { \voiceOne \soprano }
      \new Voice = "alto" { \voiceTwo \alto }
    >>
    \new Lyrics \lyricsto "soprano" \verseOne
    \new Lyrics \lyricsto "soprano" \verseTwo
    \new Lyrics \lyricsto "soprano" \verseThree
  >>
  \layout {
    \context {
      \Staff
      \override NoteCollision.merge-differently-headed = ##t
    }
  }
  \midi { }
}