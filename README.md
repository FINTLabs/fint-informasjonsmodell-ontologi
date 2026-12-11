# fint-informasjonsmodell-ontologi

Kjør `./scripts/generate_owl.zsh` for å generere OWL fra
[FINT-informasjonsmodellen v4.1.0](https://github.com/FINTLabs/fint-informasjonsmodell-linkml/tree/v4.1.0).
Skriptet krever Zsh, Git og LinkML med RDFLib-verktøyet `rdfpipe`.

Skriptet henter taggen til en midlertidig mappe og skriver én Turtle-fil per
LinkML-modul i `owl/4.1.0/`, for eksempel `owl/4.1.0/arkiv.noark.owl.ttl`.
Importerte definisjoner følger med i hver fil. Etter generering formaterer
`rdfpipe` filene slik at OWL-restriksjonene kan leses under tilhørende klasse.
En ny kjøring erstatter de genererte filene.
