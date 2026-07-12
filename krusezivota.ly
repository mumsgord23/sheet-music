\version "2.22.0"

\header {
  title = "75. Kruše života"

}

\markup { \vspace #1 }

global = {
  \key f \major
  \time 3/4
}

% Gornji glas (Sopran / Melodija)
soprano = \relative c' {
  \global
  % Taktovi 1-4
  c4 c4 c4 | f2 f4 | g g g | a2. | \break
  % Taktovi 5-8
  a4 g a | c4 bes4 a4 | a bes a | g2 r4 | \break
  % Taktovi 9-12 (Pripjev)
  c,4 c4 c4 | f2 f4 | g g g | a2. | \break
  % Taktovi 13-16
  c4 c c | d2 c8[ bes] | a2 g4 | c2. | \break
  % Taktovi 17-20
  c4 c c | d2 c8[ bes] | a2 g4 | f2 r4 \bar "|."
}

% Akordi iznad linijskog sustava
harmonies = \chordmode {
  c2.:7 | f | c | f |
  d:m | f | g:7 | c |
  c2.:7 | f | c | f |
  f:7 | b2 g4:m | d2:m c4 | f2. |
  f2.:7 | b2 g4:m | d2:m c4:7 | f2. |
}

% Prva strofa i pripjev
verseOne = \lyricmode {
  \set stanza = "1. "
  Kru -- še ži -- vo -- ta, lju -- ba -- vi vir,
  što du -- šam' na --- šim do -- no -- siš mir:
  
  \set stanza = "Pripjev: "
  Ti sna -- gu da -- ješ na pu -- tu tom,
  Ti vo -- diš nas u - O -- čev dom!
  Ti vo -- diš nas u - O -- čev dom!
}

% Druga strofa
verseTwo = \lyricmode {
  \set stanza = "2. "
  O div -- na Taj -- no, lju -- ba -- vi znak,
  što svje -- tlom svo --- jim raz -- go -- niš mrak:
}

% Treća strofa
verseThree = \lyricmode {
  \set stanza = "3. "
  Sun -- ce ži -- vo -- ta, to -- plo -- ta Tv'a
  gri -- je sve du --- še i sr -- ca sva.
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
      % Spaja note koje su u istom taktu na istom tonu radi preglednosti
      \override NoteCollision.merge-differently-headed = ##t
    }
  }
  \midi { }
}