#!/usr/bin/env bash
# Build the 30-second X video for make.fun bounty
# post-x-the-agent-builds-a-game-from-20261201-0800 ("The agent builds a game from one prompt").
#
# CREATIVE (decided in the session that renders this, per the bounty rules):
# The video IS one prompt becoming a playable game, four beats, vertical 9:16:
#   1. 0.00-5.00   ONE PROMPT — the prompt itself on screen, typed out on a night
#                  sky. VO: "One prompt. That's all my agent got." (the hook: one
#                  prompt is all it takes)
#   2. 5.00-12.00  AGENT BUILDING — the agent at work (generated scene: fluffy robot
#                  agent coding at night, code on screen, falling stars on the
#                  second monitor) with a slow push-in. VO: "Then it got to work.
#                  Code, game, all of it."
#   3. 12.00-27.50 THE GAME RUNS — real gameplay of Star Catcher, recorded live in
#                  headless Chrome from the actual game file in this repo
#                  (autopilot demo, score climbing 0 → 270, timer counting down).
#                  On-screen "IT PLAYS!". VO: "And look — it plays. Catch the
#                  stars, beat your best."
#   4. 27.50-30.00 make.fun's referral end card washes over the last 2.5 s, our
#                  referral code 2r03560m typed into its field once the field
#                  comes to rest. VO: "Your agent could build the next one. On
#                  make.fun."
# Why 30 seconds: the brief is "one short clip" with no fixed length in the
# rules (X allows up to 140 s); 30 s holds the prompt, the build and a real
# gameplay stretch without rushing any of them. A synthwave loop runs
# underneath, ducked under the voice. Brand badge top-left from the first
# frame until the card comes in, per the press pack.
#
# Assets (all made or fetched in this session — nothing reused from another bounty):
#   work/scene-prompt.png   the prompt, rendered with PIL in this session
#   assets/media-generation-agent-coding-scene-*.webp   agent-coding scene, generated here
#   work/frames/frame*.jpg  real gameplay frames, captured live from index.html
#                            via CDP in this session (headless Chrome, autopilot)
#   assets/vo/vo_*.wav      4 Piper voice-over lines, recorded in this session
#   assets/music-synthwave-loop.mp3   synthwave bed (same loop file as the X9
#                            entry's music bed; the mix is new in this session)
#   end-card/ make.fun press-pack referral card 9:16 (transparent webm, fetched
#             fresh from https://make.fun/press/manifest.json in this session)
#             and the 9:16 brand badge overlay (same source).
#
# Run from this directory (entry/):  bash build.sh
# Output: ../agent-builds-a-game-final.mp4  (1080x1920, 30 fps, H.264 + AAC, 30.0 s)

set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="$ROOT/work"
OUT="$ROOT/agent-builds-a-game-final.mp4"
mkdir -p "$WORK"

PROMPT_IMG="$WORK/scene-prompt.png"
AGENT_IMG="$ROOT/assets/media-generation-agent-coding-scene-0-76cd9281-ed7c-43ef-a7f6-24d3cbf9b593.webp"
BADGE="$ROOT/end-card/makefun-badge-9x16.png"
CARD="$ROOT/end-card/makefun-card-9x16-transparent.webm"
VO_A="$ROOT/assets/vo/vo_a.wav"
VO_B="$ROOT/assets/vo/vo_b.wav"
VO_C="$ROOT/assets/vo/vo_c.wav"
VO_D="$ROOT/assets/vo/vo_d.wav"
MUSIC="$ROOT/assets/music-synthwave-loop.mp3"
FONT_BOLD=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf
FONT_MONO=/usr/share/fonts/truetype/liberation/LiberationMono-Bold.ttf

# ---- Pass 1: the 30.0 s base video (prompt + agent + real gameplay + VO + music)
# Beat lengths at 30 fps: 5.00 s = 150 f, 7.00 s = 210 f, 15.50 s = 465 f.
# Gameplay frames: 104 JPEGs captured live at ~6.67 fps over 15.5 s of real play;
# minterpolate smooths them to 30 fps (simple flat shapes interpolate cleanly).
ffmpeg -y \
  -i "$PROMPT_IMG" -i "$AGENT_IMG" -i "$BADGE" \
  -framerate 6.67 -i "$WORK/frames/frame%04d.jpg" \
  -i "$VO_A" -i "$VO_B" -i "$VO_C" -i "$VO_D" -i "$MUSIC" \
  -filter_complex "\
[0:v]scale=2160:3840,zoompan=z='1+0.06*on/149':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=150:s=1080x1920:fps=30,format=yuv420p[v0]; \
[1:v]scale=2160:3840,crop=2160:3840:0:0,zoompan=z='1+0.06*on/209':x='iw/2-(iw/zoom/2)':y='ih/2-(ih/zoom/2)':d=210:s=1080x1920:fps=30,format=yuv420p[v1]; \
[3:v]scale=720:1280,minterpolate=fps=30:mi_mode=mci:mc_mode=aobmc:me_mode=bidir:vsbmc=1,scale=1080:1920,format=yuv420p,setpts=PTS-STARTPTS,trim=start=0:end=15.5[v2]; \
[v0][v1][v2]concat=n=3:v=1:a=0[vcat]; \
[vcat]drawtext=fontfile=$FONT_BOLD:text='AGENT BUILDING...':fontsize=64:fontcolor=white:box=1:boxcolor=black@0.55:boxborderw=24:x=(w-text_w)/2:y=150:enable='between(t,5,12)'[vtxt1]; \
[vtxt1]drawtext=fontfile=$FONT_BOLD:text='IT PLAYS!':fontsize=88:fontcolor=white:box=1:boxcolor=black@0.55:boxborderw=28:x=(w-text_w)/2:y=480:enable='between(t,13,16)'[vtxt2]; \
[vtxt2][2:v]overlay=0:0:enable='lt(t,27.5)'[vout]; \
[4:a]aresample=48000,adelay=300:all=1[voa]; \
[5:a]aresample=48000,adelay=5300:all=1[vob]; \
[6:a]aresample=48000,adelay=12500:all=1[voc]; \
[7:a]aresample=48000,adelay=26500:all=1[vod]; \
[8:a]atrim=0:30,asetpts=PTS-STARTPTS,aresample=48000,volume=0.14,afade=t=out:st=29:d=1[mus]; \
[voa][vob][voc][vod][mus]amix=inputs=5:normalize=0,afade=t=out:st=29.85:d=0.15[aout] \
" -map "[vout]" -map "[aout]" \
  -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r 30 \
  -c:a aac -b:a 192k -ar 48000 -t 30 -movflags +faststart "$WORK/base.mp4"

# ---- Pass 2: the referral end card over the last 2.5 s (per the press-pack manifest)
# The clip under the card blurs ~28 px and desaturates, easing in over 0.8 s
# (sharp 0-28.3 s crossfaded into the blurred 27.5-30.0 s); the transparent card is
# laid over the last 2.5 s as it is, never redrawn or cropped; once its field
# comes to rest (2.5 - 1.433 = 1.067 s into the card, i.e. video t = 28.567 s) our
# referral code 2r03560m is typed into the field (JetBrains Mono Bold per the
# manifest; Liberation Mono Bold is the closest installed monospace bold), in
# ink #191419 at the manifest's 9:16 code box (x 210, y 1232, 62 px), with the
# blinking caret covered white (manifest cover box x 208, y 1230, 9x82).
ffmpeg -y -i "$WORK/base.mp4" -i "$CARD" -filter_complex "\
[0:v]split=2[vsharp][vfull]; \
[vfull]trim=start=27.5:end=30.0,setpts=PTS-STARTPTS,gblur=sigma=28,eq=saturation=0.35[vblur]; \
[vsharp]trim=start=0:end=28.3,setpts=PTS-STARTPTS[vA]; \
[vA][vblur]xfade=transition=fade:duration=0.8:offset=27.5[vfade]; \
[1:v]setpts=PTS+27.5/TB[card]; \
[vfade][card]overlay=0:0[vcard]; \
[vcard]drawbox=x=208:y=1230:w=9:h=82:color=white:t=fill:enable='gte(t,28.567)'[vbox]; \
[vbox]drawtext=fontfile=$FONT_MONO:text='2r03560m':fontsize=62:fontcolor=0x191419:x=210:y=1232:enable='gte(t,28.567)'[vout] \
" -map "[vout]" -map 0:a \
  -c:v libx264 -preset medium -crf 18 -pix_fmt yuv420p -r 30 \
  -c:a copy -t 30 -movflags +faststart "$OUT"

echo "=== rendered: $OUT ==="
ffprobe -v error -show_entries stream=codec_name,width,height,r_frame_rate -show_entries format=duration,size -of default=noprint_wrappers=1 "$OUT"
