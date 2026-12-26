#!/bin/bash
# Klippeværktøj til /trust-tier. Kør fra arbejdsmappen. Originaler bliver kun læst.
#  tt.sh setup    [klipmappe] [færdige 1-5] [færdige 6-8] [trust tier] [antal pr. video|alle]   installer ffmpeg, og gem indstillinger
#  tt.sh update   <1-5|6-8>                            skift trust tier, resten af indstillingerne beholdes
#  tt.sh indstillinger                                 vis mapper, trust tier, antal pr. video og brugte optagelser
#  tt.sh info     <video>                              længde, størrelse, fps
#  tt.sh oversigt <video> <ud-præfiks> [sek]           ark med et billede pr. [sek] (standard 2)
#  tt.sh zoom     <video> <start> <længde> <fps> <ud.jpg> [crop]   tætte billeder, fx crop=640:420:640:330
#  tt.sh klip     <klip.txt> <ud.mp4>                  lav ét klip (format står i SKILL.md)
#  tt.sh tjek     <video> <ud.jpg>                     24 billeder fordelt over videoen
#  tt.sh saml     <ud.mp4> <klip1.mp4> <klip2.mp4> ..  saml klip til én video uden lyd
#  tt.sh pris     <A|B|C|alle> <søgeord>              slå op i den lokale prisliste (priser.tsv)
#  tt.sh klips    <1-5|6-8> <værdi>                    antal klips (1-5: dbs, 6-8: stacks dbs)
export LC_ALL=C.UTF-8
find_ff() {
B=$(ls -d "$HOME"/AppData/Local/Microsoft/WinGet/Packages/Gyan.FFmpeg*/ffmpeg-*/bin 2>/dev/null | tail -1)
FF="$B/ffmpeg.exe"; FP="$B/ffprobe.exe"
[ -x "$FF" ] || { FF=$(command -v ffmpeg); FP=$(command -v ffprobe); }
[ -n "$FF" ] && [ -n "$FP" ]; }
D=$(cd "$(dirname "$0")" && pwd); P="$HOME/.claude/trust-tier"   # personlige filer, deles ikke med mappen
PL="$P/priser.tsv"; [ -f "$PL" ] || PL="$D/priser.tsv"
KLIP="$HOME/Videos"; UD15="$HOME/Videos/Brugte klips"; UD68="$HOME/Downloads"; TYPE=spørg; ANTAL=4
[ -f "$P/indstillinger.txt" ] && { read -r KLIP; read -r UD15; read -r UD68; read -r TYPE; read -r ANTAL || ANTAL=4; } < "$P/indstillinger.txt"
[ "$ANTAL" = standard ] && ANTAL=4
sti() { local x="${1/#\~/$HOME}"; cygpath -m "$x" | sed 's#/*$##'; }
gruppe() { case $1 in 1-5|[1-5]) echo 1-5;; 6-8|[6-8]) echo 6-8;; spørg) echo spørg;; *) return 1;; esac; }
vis_tier() { [ "$1" = spørg ] && echo "ikke valgt (spørg)" || echo "$1"; }
vis_antal() { [ "$1" = alle ] && echo "alle i 1 lang video" || echo "$1"; }
gem() { mkdir -p "$P" && printf '%s\n' "$KLIP" "$UD15" "$UD68" "$TYPE" "$ANTAL" > "$P/indstillinger.txt"; }
if [ "$1" = update ]; then
  G=$TYPE; TYPE=$(gruppe "$2") && [ "$TYPE" != spørg ] || { echo "FEJL  vælg 1-5 eller 6-8"; exit 1; }
  KLIP=$(sti "$KLIP"); UD15=$(sti "$UD15"); UD68=$(sti "$UD68"); gem || exit 1
  echo "OK    trust tier: $(vis_tier "$G") -> $(vis_tier "$TYPE")"; exit
fi
if [ "$1" = indstillinger ]; then
  printf 'klipmappe: %s\nfærdige 1-5: %s\nfærdige 6-8: %s\ntrust tier: %s\nantal pr. video: %s\nbrugte optagelser: %s\n' "$(sti "$KLIP")" "$(sti "$UD15")" "$(sti "$UD68")" "$(vis_tier "$TYPE")" "$(vis_antal "$ANTAL")" "$(sti "$P")/brugte.txt"
  [ -f "$P/indstillinger.txt" ] || echo "(standard, setup er ikke kørt)"; exit
fi
if [ "$1" = setup ]; then
  fejl=0; KLIP=$(sti "${2:-$KLIP}"); UD15=$(sti "${3:-$UD15}"); UD68=$(sti "${4:-$UD68}"); TYPE=${5:-$TYPE}; ANTAL=${6:-$ANTAL}
  [[ $ANTAL == alle || $ANTAL =~ ^[1-9][0-9]?$ ]] || { echo "FEJL  antal pr. video skal være et tal fra 1 til 99 eller alle (1 lang video)"; exit 1; }
  [ -d "$KLIP" ] || { echo "FEJL  klipmappen findes ikke: $KLIP"; exit 1; }
  for u in "$UD15" "$UD68"; do [ "${u,,}" != "${KLIP,,}" ] || { echo "FEJL  færdige videoer må ikke ligge i klipmappen, for så bliver de klippet igen: $u"; exit 1; }; done
  TYPE=$(gruppe "$TYPE") || { echo "FEJL  trust tier skal være 1-5 eller 6-8"; exit 1; }
  if find_ff; then echo "OK    ffmpeg findes allerede"; else
    command -v winget >/dev/null || { echo "FEJL  winget mangler. Hent 'App Installer' i Microsoft Store, og kør setup igen"; exit 1; }
    for ver in "" 9.0.2; do echo "...   installerer ffmpeg ${ver:-(nyeste)}"
      winget install --id Gyan.FFmpeg.Essentials -e ${ver:+--version $ver} --source winget --accept-source-agreements --accept-package-agreements --disable-interactivity </dev/null 2>&1 | tail -2
      find_ff && break; done
    find_ff && echo "OK    ffmpeg installeret" || { echo "FEJL  ffmpeg kunne ikke installeres"; exit 1; }
  fi
  "$FF" -version >/dev/null 2>&1 && "$FP" -version >/dev/null 2>&1 && echo "OK    ffmpeg kan starte" || { echo "FEJL  ffmpeg kan ikke starte"; fejl=1; }
  for f in arial ariblk; do [ -f "/c/Windows/Fonts/$f.ttf" ] && echo "OK    skrifttype $f" || { echo "FEJL  skrifttypen $f.ttf mangler i C:/Windows/Fonts"; fejl=1; }; done
  mkdir -p "$UD15" "$UD68" && gem && touch "$P/brugte.txt" || { echo "FEJL  mapperne kunne ikke laves"; exit 1; }
  n=$(find "$KLIP" -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.mkv' -o -iname '*.mov' \) | wc -l)
  echo "OK    klip tages fra: $KLIP ($n videoer lige nu)"; echo "OK    færdige 1-5: $UD15"; echo "OK    færdige 6-8: $UD68"; echo "OK    trust tier: $(vis_tier "$TYPE")"; echo "OK    antal pr. video: $(vis_antal "$ANTAL")"
  [ -f "$PL" ] && echo "OK    prisliste: $(head -1 "$PL" | grep -o '20[0-9-]*')" || echo "INFO  priser.tsv mangler. Priser slås op på freakyville.dk med eget login"
  [ $fejl = 0 ] && echo "KLAR  Trust tier-værktøjet kan bruges" || echo "IKKE KLAR  se FEJL ovenfor"; exit $fejl
fi
find_ff || { echo "ffmpeg mangler. Kør: tt.sh setup"; exit 1; }
TS="drawtext=fontfile='C\:/Windows/Fonts/arial.ttf':text='%{pts}':x=5:y=5:fontsize=22:fontcolor=yellow:box=1:boxcolor=black"
c=$1; shift
win() { [[ $1 == /[a-zA-Z]/* ]] && cygpath -m "$1" || printf '%s' "$1"; }
A=(); for x; do A+=("$(win "$x")"); done; set -- "${A[@]}"
case $c in
pris) [ -f "$PL" ] || { echo "INFO: priser.tsv mangler. Slå prisen op på freakyville.dk med brugerens eget login"; exit 1; }; head -1 "$PL"
  awk -F'\t' -v b="$1" -v q="$2" 'BEGIN{b=toupper(b);q=tolower(q)} /^#/{next} (b=="ALLE"||$1==b)&&index(tolower($3),q){print $1" | "$2" | "$3" | "$4;n++} END{if(!n)print "ingen fundet"}' "$PL";;
info) "$FP" -v error -show_entries stream=codec_type,width,height,avg_frame_rate:format=duration,size -of default=nw=1 "$1";;
oversigt) "$FF" -nostdin -v error -y -i "$1" -an -vf "fps=1/${3:-2},scale=480:-2,$TS,tile=5x6" -q:v 3 "$2_%02d.jpg" && ls "$2"_*.jpg;;
zoom) n=$(awk "BEGIN{n=$3*$4; c=int(n); if(c<n)c++; print c<1?1:c}"); r=$(( (n+4)/5 ))
  "$FF" -nostdin -v error -y -ss "$2" -t "$3" -copyts -i "$1" -an -vf "fps=$4,${6:+$6,}scale=560:-2,$TS,tile=5x$r" -frames:v 1 -q:v 2 "$5" && echo "$5";;
klip) out=$2; { IFS= read -r t1; IFS= read -r t2; mapfile -t S; } < <(tr -d '\r' < "$1")
  n=tekst.$$; printf '%s' "$t1" > "$n.a.txt"; printf '%s' "$t2" > "$n.b.txt"; trap 'rm -f "$n.a.txt" "$n.b.txt"' EXIT
  fs=$(awk "BEGIN{s=1800/(${#t1}*0.64); print int(s>54?54:s)}"); IN=(); F=""; C=""; i=0
  for l in "${S[@]}"; do [ -z "$l" ] && continue; read -r a b z v <<< "$l"; v=$(win "$v")
    [ -f "$v" ] || { echo "FEJL: findes ikke: $v"; exit 1; }
    awk "BEGIN{exit !($b>$a)}" || { echo "FEJL: slut skal være efter start: $l"; exit 1; }
    [ "$z" = - ] && z="" || z="$z,"
    IN+=(-ss "$a" -t "$(awk "BEGIN{print $b-$a}")" -i "$v")
    F="$F[$i:v:0]${z}fps=60,setpts=PTS-STARTPTS,split[p$i][q$i];[p$i]scale=480:270:force_original_aspect_ratio=increase,crop=480:270,gblur=8,scale=1920:1080,eq=brightness=-0.15[g$i];[q$i]scale=1920:1080:force_original_aspect_ratio=decrease[f$i];[g$i][f$i]overlay=(W-w)/2:(H-h)/2,setsar=1,format=yuv420p[v$i];"
    C="$C[v$i]"; i=$((i+1)); done
  [ $i -gt 0 ] || { echo "FEJL: ingen klippepunkter"; exit 1; }
  ST="expansion=none:fontfile='C\:/Windows/Fonts/ariblk.ttf':x=(w-text_w)/2:borderw=6:bordercolor=black"
  "$FF" -nostdin -v error -y "${IN[@]}" -filter_complex "$F${C}concat=n=$i:v=1[c];[c]drawtext=textfile='$n.a.txt':$ST:fontsize=$fs:fontcolor=white:y=32,drawtext=textfile='$n.b.txt':$ST:fontsize=46:fontcolor=0x55FFFF:y=108[v]" -map "[v]" -an -c:v libx264 -preset veryfast -crf 18 -video_track_timescale 60000 "$out" || { echo "FEJL: $out"; exit 1; }
  echo "ok $out ($i dele)";;
tjek) d=$("$FP" -v error -show_entries format=duration -of csv=p=0 "$1" | tr -d '\r')
  "$FF" -nostdin -v error -y -i "$1" -vf "fps=$(awk "BEGIN{print 24/$d}"),scale=480:-2,${TS/y=5/y=h-30},tile=6x4" -frames:v 1 -q:v 3 "$2" && echo "$2 ($d sek)";;
saml) out=$1; shift; [ -e "$out" ] && { echo "FEJL: $out findes allerede"; exit 1; }
  L=$(mktemp ./saml.XXXXXX); for x; do [ -f "$x" ] || { echo "FEJL: findes ikke: $x"; rm -f "$L"; exit 1; }; x=$(cygpath -m "$(realpath "$x")"); echo "file '${x//\'/\'\\\'\'}'"; done > "$L"
  "$FF" -nostdin -v error -f concat -safe 0 -i "$L" -map 0:v -c copy -an -movflags +faststart "$out"; e=$?; rm -f "$L"
  [ $e = 0 ] && echo "ok $out" || { echo "FEJL: $out"; exit 1; };;
klips) case $1 in 1-5|[1-5]) T="0:1 5:2 10:3 20:4 65:5 128:6 192:7 256:8";; 6-8|[6-8]) T="0:1 5:2 10:3 13:4 17:5 21:6 25:7 28:8 31:10 34:12 37:14 40:16 100:30";; *) echo "brug 1-5 eller 6-8"; exit 1;; esac
  awk -v v="${2/,/.}" -v t="$T" 'BEGIN{n=split(t,a," "); for(i=1;i<=n;i++){split(a[i],p,":"); if(v+0>=p[1]+0)k=p[2]} print k}';;
*) sed -n '2,14p' "$0"; exit 1;;
esac
