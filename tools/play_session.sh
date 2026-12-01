#!/bin/bash
# play_session.sh FRAMES [DIR] [resume]   Ph6: tools/autoplay.py in Nestopia from power-on (FRAMES = absolute end frame); if the core crashes, resume from the
# latest map-entry save state (state_XX_F.bin + .json bot memory) until FRAMES are played. Output in DIR (out/play).
F=${1:-400000}; D=${2:-out/play}; X=${BOT_ARGS:-}   # BOT_ARGS: extra autoplay options, e.g. --boost
if [ "$3" = resume ]; then echo "== resumed by hand" >> "$D/run.txt"; python3 tools/autoplay.py --frames "$F" --log "$D/log.txt" --resume latest $X >> "$D/run.txt" 2>&1
else rm -rf "$D"; mkdir -p "$D"; python3 tools/autoplay.py --frames "$F" --log "$D/log.txt" > "$D/run.txt" 2>&1; fi
for i in $(seq 1 20); do
  grep -q "stopped at frame" "$D/run.txt" && break
  cp "$D/crash.bin" "$D/crash_$i.bin"; cp "$D/crash.keys" "$D/crash_$i.keys"
  echo "== restart $i" >> "$D/run.txt"
  python3 tools/autoplay.py --frames "$F" --log "$D/log.txt" --resume latest --jitter $((i*37)) $X >> "$D/run.txt" 2>&1
done
tail -1 "$D/run.txt"
