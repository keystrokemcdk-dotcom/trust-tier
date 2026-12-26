---
name: klip
description: Klip FreakyVille NPrison Minecraft-optagelser til YouTube-videoer med Trade/MM-tekst, værdi og klips-liste. Brug når brugeren skriver /trust-tier:klip, "Trust tier 1-5" eller "Trust tier 6/7/8", eller beder om at få FreakyVille-klip med trades, rolls eller mellemmand redigeret.
argument-hint: "[1-5 | 6-8] [test]"
---

# Trust tier-videoer

Svar på dansk. Argumenter: `$ARGUMENTS`. `1-5` = Trust tier 1-5. `6-8`, `6/7/8`, `6`, `7` eller `8` = Trust tier 6/7/8. En type i kommandoen gælder altid kun den ene gang. Mangler den, så brug videotypen for brugerens trust tier fra `tt.sh indstillinger`; er tier ikke valgt, så spørg, før noget samles. Står der `test`, så lav kun ét klip, og vent på brugerens ok.

`tt.sh` betyder her altid `bash "${CLAUDE_PLUGIN_ROOT}/scripts/tt.sh"`.

## De to typer

| | Tier 1-5 | Tier 6/7/8 |
|---|---|---|
| Klips ud fra samlet værdi i | dbs | stacks dbs |
| Stacks-liste til sidst | nej | ja |
| Læg færdige videoer i | "færdige 1-5" | "færdige 6-8" |

Kør altid `tt.sh indstillinger` først. Den viser klipmappen, hvor færdige videoer skal hen, trust tier, antal pr. video og stien til `brugte.txt`. Antal pr. video er 4 som standard, uanset tier. Står der `alle i 1 lang video`, så saml alle trades/MM i én video i den rækkefølge, de er optaget. Antal videoer er ligegyldigt.

Går antallet ikke op, så spørg (gælder ikke ved 1 lang video), hvad der skal ske med resten.

**Klips tier 1-5 (dbs):** 0-4=1, 5-9=2, 10-20=3, 20-64=4, 65-127=5, 128-191=6, 192-255=7, 256+=8. Værdierne er ofte lave; rund op til det, der giver mening.
**Klips tier 6/7/8 (stacks):** 0-5=1, 5-9=2, 10-13=3, 13-16=4, 17-20=5, 21-24=6, 25-27=7, 28-30=8, 31-33=10, 34-36=12, 37-40=14, 40-99=16, 100+=30.
`tt.sh klips` regner det ud. Et tal, der står i to rækker (fx 13), får den høje.
**Stacks-liste (6/7/8):** trin 2, 4, 6, 8, 12, 15, 30, 40, 45, 50, 55, 60, 80, 100, 200. Hver trade tæller ét sted: det højeste trin, den når. Start fra 0.

## Faste regler

- Brug kun videoer direkte i klipmappen, aldrig undermapper. Originaler ændres, flyttes og slettes aldrig.
- Behold: værdifulde drops til og fra optageren, hjulet fra ca. 2 sek. før første tryk på "Bland" til vinderen vises, og droppet til vinderen. Klip resten væk. Spring ligegyldige ting over (fx iron pickaxe).
- Hver video slutter med et drop. Del aldrig et hjul fra dets drop. Rolls fra samme optagelse er nye items hver gang: egen tekst og værdi, men hold dem i samme video. Er der flere rolls, end det valgte antal pr. video, så del lige efter et drop til vinderen.
- Klip Discord, Spotify, notifikationer, startmenu og andre private vinduer væk.
- 1920x1080, 60 fps, ingen lyd.

**Tekst gennem hele klippet**
- Linje 1 begynder ALTID med `Trade:` (optageren handler med sine egne ting) eller `MM:` (får droppet ting fra andre og er mellemmand), også med hjul. Aldrig `Roll:`.
- `mod` mellem siderne med hjul, `for` uden: `MM: 4 stacks dbs mod 4 stacks dbs`, `Trade: 2 sæt vagt gear uden hat for 8 stacks dbs`.
- Linje 2: `Værdi: x stacks dbs`, begge sider lagt sammen. `ca.` ved skøn.

**Værdi** (dbs = diamond blocks, 1 stack = 64)
- Bliver en side betalt i dbs, så tæl de dbs, der faktisk droppes, og gang med 2. Regn ikke selv på items.
- Ellers slå op lokalt: `tt.sh pris B "jellyfish"`. Scoreboard B/B+ = B, A/A+ = A, C/C+ = C. Brug midten af intervallet. Begge sider skal cirka gå op. Siger den, at `priser.tsv` mangler, så slå op på https://freakyville.dk/priser/nprison i browserpanelet, hvor brugeren selv logger ind.
- Brugerens egne priser herunder går forud for prislisten.
- I C står mange priser i `Ibs` (iron blocks): "4-6 stacks Ibs" = 4-6 stacks iron blocks. 4 stacks Ibs = ca. 1 stack dbs (16 dbs pr. stack).
- Samme item kan stå flere steder med forskellig pris. Vælg den kategori, der passer til blokken, og spørg, hvis det er uklart.
- "Sælgers Pris", "Se Kommentar", "Ikke prissat" eller intet fund: spørg brugeren. Gæt ikke.
- Listen er et øjebliksbillede (dato i første linje af `priser.tsv`). Er den over en måned gammel, så sig det, og tilbyd at opdatere fra https://freakyville.dk/priser/nprison (kræver login). Åbn siderne som en almindelig besøgende, ca. 20 sek. pr. kategori, kald ikke `/api/` direkte, og stop, hvis siden svarer "For mange forsøg".
- Heads: under 2 stacks "delle head", ca. 2-5 kategorien (fx "Vaske head"), over 5 navnet.
- Priser fra brugeren (dec. 2026): Forstenet 1 stack, Allium ca. 38 stacks, 1 stack iron blocks i C ca. 16 dbs.
- Vagt gear: godt piece ca. 1 stack (ca. 2 dbs pr. 10 durability), leg hat/P3 hat 20-32 dbs, vagt stick 20 dbs i B og 8 i A, fuldt sæt (sko, bukser, plate, leg hat, sværd, stick) ca. 5 stacks. Uden hat: "3 sæt vagt gear uden hat".
- Buer: "Punch uden inf" 10 dbs, "Punch 2 inf" 1-1,5 stack, "Shotgun bue" (punch 2 + inf + flame) ca. 50 dbs.
- I tvivl om pris, item eller hvad der blev handlet: spørg, og vis et billede. Gæt ikke.

## Fremgangsmåde

Værktøjet er `tt.sh`. Kald det med `bash "${CLAUDE_PLUGIN_ROOT}/scripts/tt.sh" ...`; uden argumenter viser det hjælp. Lav en arbejdsmappe til billeder og klip, ikke i klipmappen. Mangler ffmpeg, så spørg, om setup må køres.

1. List videoerne i klipmappen, og sig, hvilke du bruger. Spring dem over, der står i `brugte.txt`, medmindre brugeren vil have dem med igen.
2. `oversigt` på hver (højst 3 ad gangen). Se arkene, og find drops, hjul og vindere.
3. `zoom` ved hvert drop: tæl dbs i inventory og item-log, læs navne, blok og hvem der dropper. `zoom` ved hjulet: find første tryk på "Bland" og vinderen.
4. Slå priser op med `tt.sh pris`, og saml tvivlsspørgsmål i én besked.
5. Skriv en klipfil pr. trade, og kør `klip`:
   ```
   MM: 4 stacks dbs mod 4 stacks dbs
   Værdi: 8 stacks dbs
   22.7 28.3 - C:/Users/navn/Videos/fil.mp4
   103.4 126.6 - C:/Users/navn/Videos/fil.mp4
   ```
   Hver linje: start, slut, filter, fil. Filter er `-` for intet, ellers et ffmpeg-filter uden mellemrum, fx `delogo=x=1448:y=92:w=270:h=86` (NVIDIA-popup øverst til højre) eller `crop=...`.
6. `tjek` på hvert klip: teksten passer, intet privat, slutter på drop. Ret, og kør igen.
7. `saml` til `video N.mp4` fra næste ledige nummer (se begge mapper til færdige videoer). Overskriv aldrig. `tjek` hver færdig video, og kontrollér med `info`, at der kun er et videospor.
8. Læg dem i mappen for typen. Drive: browserværktøjet tager højst 10 MB pr. fil, så brugeren trækker selv filerne ind.
9. Slut med en tabel: video, tekst, værdi, klips og klips i alt (og stacks-listen ved 6/7/8). Nævn antagelser, og hvilke optagelser der ikke blev brugt og hvorfor. Skriv de brugte optagelsers filnavne i `brugte.txt` (ét pr. linje), når videoerne er færdige. Mind om at flytte brugte klip til en undermappe.
