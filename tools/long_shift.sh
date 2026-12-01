#!/bin/bash
# long shift tests (13 states): 300k frames (FRAMES= to change) from Continue on battery saves made from bot states across the story.
# Run tools/shift_test.py --only-build first; output goes to stdout (redirect it, e.g. > build/shift/long.txt).
cd "$(dirname "$0")/.." || exit 1
for s in state_0D_4304370 state_18_12010872 state_19_14004172 state_12_20000731 state_12_27011859 state_12_34013305 state_12_23504577 state_12_30637728 state_12_36621994 state_54_41181907 state_84_48000767 state_3A_55104106 state_4B_58769735; do
  echo "== $s"; python3 tools/shift_test.py --no-build --from out/play_boost/$s.bin --frames ${FRAMES:-300000} 2>&1 | cut -c1-600
done
echo "== all done"
