---
name: setup
description: Opsætning af Trust tier-værktøjet til FreakyVille-klip. Installerer ffmpeg og spørger om klipmappe, mappe til færdige videoer, trust tier og antal klips pr. video. Brug når brugeren skriver /trust-tier:setup.
disable-model-invocation: true
---

# Setup

Svar på dansk. `tt.sh` betyder her altid `bash "${CLAUDE_PLUGIN_ROOT}/scripts/tt.sh"`.

Lav kun dette, og klip ingen videoer.
1. Findes `bash` ikke, så spørg, om Git for Windows må installeres (`winget install --id Git.Git -e`). Bagefter skal Claude genstartes, og setup køres igen.
2. Kør `tt.sh indstillinger`, og stil så spørgeskemaet på én gang med AskUserQuestion. Vis de nuværende værdier som første svarmulighed; brugeren kan altid skrive sin egen sti under "Other".
   - **Klip:** Hvilken mappe ligger optagelserne i? Foreslå også mapper, der findes og har videoer i sig, fx `~/Videos/NVIDIA`, `~/Videos/Captures`, `~/Videos/Medal` eller `~/Videos/OBS`.
   - **Færdige videoer:** Hvor skal de lægges? Nuværende opdeling, eller én mappe til begge typer. Må ikke være klipmappen.
   - **Trust tier:** Hvilken trust tier er du? (kan ændres senere) Præcis to svarmuligheder: `Trust tier 1-5` og `Trust tier 6-8`.
   - **Antal:** Hvor mange klips (trades/MM) skal der være i hver video? Svarmuligheder: `4 (standard)`, `3`, `5`, `1 lang video` (alle klips samlet i én video; send `alle` til setup); et andet tal kan skrives under "Other".
3. Sig, at ffmpeg (gratis, pakken `Gyan.FFmpeg.Essentials`) bliver hentet med winget, hvis det mangler. At brugeren skrev `setup`, er et ja til det. Kør så `bash "${CLAUDE_PLUGIN_ROOT}/scripts/tt.sh" setup "<klipmappe>" "<færdige 1-5>" "<færdige 6-8>" "<1-5|6-8>" "<tal|alle>"` med 10 min. timeout. Ved `FEJL`: forklar den i almindeligt sprog, og hjælp med at løse den.
4. Mangler `priser.tsv`, så sig, at brugeren skal logge ind på FreakyVille i browserpanelet, når priser skal slås op. Hent ikke listen uopfordret.
5. Slut med mapperne, og hvordan man starter: `/trust-tier:klip 1-5 test` eller `/trust-tier:klip 6-8 test`. Setup kan køres igen for at ændre mapperne og antal pr. video, og `/trust-tier:update` skifter trust tier.
