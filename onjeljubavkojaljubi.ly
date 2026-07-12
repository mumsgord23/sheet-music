\version "2.22.0"

\header {
  title = "On je ljubav koja ljubi"
  composer = "Ivica Žan"
}

\markup { \vspace #1 }

global = {
  \key a \major
  \time 4/4
  \tempo "Moderato beat"
}

soprano = \relative c' {
  \global
  % 1. red slika
  a'4. gis8 fis4 e4 | a4. gis8 fis4 e4 | cis4. e8 e8 c8 e8 cis8 | d1 | \break
  
  % 2. red slika
  gis4. a8 b4 a4 | gis4. a8 gis4 fis4 | e4. fis8 gis8 fis8 e8 dis8 | e1 | \break
  
  % 3. red slika
  a4. gis8 fis4 e4 | a4. gis8 fis4 e4 | cis4. e8 e8 c8 e8 cis8 | d1 | \break
  
  % 4. red slika
  gis4. a8 b4. cis8 | d4. cis8 b2 | e,4. fis8 gis8 e8 cis'8 b8 | a1 | \break
  
  % 5. red slika (Refren - On je ljubav...)
  a4 a4 d8 d8 e8 d8 | cis4 a2. | b4 b4 b8 b8 cis8 d8 | cis1 | \break
  
  % 6. red slika (to je srce...)
  a4 a4 d8 d8 e8 d8 | cis4 a2. | b4. b8 cis8 cis8 b8 b8 | a1 \bar "|."
}

harmonies = \chordmode {
  a1 | a | a | e:7 |
  e:7 | e:7 | e:7 | a |
  a1 | a | a | e:7 |
  e:7 | e:7 | e:7 | a |
  % Refren
  a2 d | a1 | e:7 | a | 
  a2 d | a1 | e:7 | a | 
}

verseOne = \lyricmode {
  \set stanza = "1. "
  Ku da vo -- di taj tvoj ži -- vot ta -- ko pra -- zan bra -- te moj,
    zar ne shva -- ćaš, zar ne vi -- diš da je pra -- zan ži -- vot tvoj.
  I -- li mož -- da, bra -- te, mi -- sliš da si sre -- ću na -- šo' ti;
  sa -- mo znaj, o bra -- te moj, da je pra -- va sre -- ća On.
  
  On je lju -- bav ko -- ja lju -- bi, ko -- ja iz -- ga -- ra za nas,
  to je sr -- ce ko -- je ku -- ca, ko -- je ku -- ca za sve nas.
}

verseTwo = \lyricmode {
  \set stanza = "2. "
  Za -- to ne -- moj vi -- še če -- kat ne -- go po -- đi k njemu ti,
  jer ćeš na -- ći svo -- ju sre -- ću, jer ćeš na -- ći ti svoj mir.
  Na -- kon du -- gih mrač -- nih no -- ći sun -- ce će ti za -- sja -- ti;
  tad ćeš znat, o bra -- te moj, da je pra -- va sre -- ća On.
}

\score {
  <<
    \new ChordNames { \harmonies }
    \new Staff {
      \new Voice = "soprano" { \soprano }
    }
    \new Lyrics \lyricsto "soprano" \verseOne
    \new Lyrics \lyricsto "soprano" \verseTwo
  >>
  \layout { }
  \midi { }
}