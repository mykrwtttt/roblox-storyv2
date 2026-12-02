#!/usr/bin/env bash
# Run from the project folder; creates 48 kHz stereo files in audio/.
set -euo pipefail
SKILL="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p audio
# Upstream audio files have no license statement. Use user-supplied, rights-cleared
# files when present; otherwise synthesize local placeholders, never download them.
for n in numbers-bgm in-this-town-huss huss-huss-huss; do
  if [[ -f "$SKILL/assets/audio/$n.mp3" ]]; then
    ffmpeg -y -v error -i "$SKILL/assets/audio/$n.mp3" -ac 2 -ar 48000 "audio/$n.wav"
  elif [[ "$n" == numbers-bgm ]]; then
    echo "Using generated placeholder music"
    ffmpeg -y -v error -f lavfi -i "sine=frequency=220:sample_rate=48000:duration=60" -af "volume=0.09,afade=t=in:d=1,afade=t=out:st=59:d=1" -ac 2 "audio/$n.wav"
  else
    echo "Using generated placeholder whoosh: $n"
    ffmpeg -y -v error -f lavfi -i "anoisesrc=color=pink:amplitude=0.12:sample_rate=48000:duration=1" -af "afade=t=in:d=0.15,afade=t=out:st=0.15:d=0.85" -ac 2 "audio/$n.wav"
  fi
done
