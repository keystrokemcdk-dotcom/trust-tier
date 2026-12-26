---
name: update
description: Skift trust tier (1-5 eller 6-8) for Trust tier-værktøjet. Brug når brugeren skriver /trust-tier:update eller er steget i trust tier.
argument-hint: "[1-5 | 6-8]"
---

# Update

Svar på dansk. `tt.sh` betyder her altid `bash "${CLAUDE_PLUGIN_ROOT}/scripts/tt.sh"`.

Lav kun dette, og klip ingen videoer. Argument: `$ARGUMENTS`. Står der et tier (fx `6-8`), så brug det (et enkelt tal hører til sin gruppe: 1-5 eller 6-8); ellers spørg med AskUserQuestion: "Hvilken trust tier er du nu?" med præcis to svarmuligheder: `Trust tier 1-5` og `Trust tier 6-8`. Kør `tt.sh update <1-5|6-8>`. Sig, hvad det blev ændret til, og hvis videotypen skiftede, så forklar kort forskellen: klips-tabel, stacks-liste og mappe. Mapperne og antal pr. video beholdes.
