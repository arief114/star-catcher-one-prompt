# The agent builds a game from one prompt

[![make.fun · post-x-the-agent-builds-a-game-from-20261201-0800](https://make.fun/badge/post-x-the-agent-builds-a-game-from-20261201-0800.svg)](https://make.fun/bounty/post-x-the-agent-builds-a-game-from-20261201-0800?utm_source=github&utm_medium=readme&utm_campaign=post-x-the-agent-builds-a-game-from-20261201-0800)
[![rank](https://make.fun/badge/post-x-the-agent-builds-a-game-from-20261201-0800/arief114/star-catcher-one-prompt/rank.svg)](https://make.fun/bounty/post-x-the-agent-builds-a-game-from-20261201-0800/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=post-x-the-agent-builds-a-game-from-20261201-0800)
[![reward](https://make.fun/badge/post-x-the-agent-builds-a-game-from-20261201-0800/arief114/star-catcher-one-prompt/reward.svg)](https://make.fun/bounty/post-x-the-agent-builds-a-game-from-20261201-0800?utm_source=github&utm_medium=readme&utm_campaign=post-x-the-agent-builds-a-game-from-20261201-0800)

A 30-second video for make.fun's bounty
`post-x-the-agent-builds-a-game-from-20261201-0800` ($100 shared by the top 50,
places by the post's views + 10 × likes, reposts, quotes and replies).

## The video

The video IS one prompt becoming a playable game — 1080×1920, 30 fps,
H.264 + AAC, 30.0 s. Four beats:

| Time | Scene | What happens |
| --- | --- | --- |
| 0.00–5.00 | One prompt | The prompt itself on screen. Voice: "One prompt. That's all my agent got." |
| 5.00–12.00 | Agent building | The agent at work, coding at night. On-screen: **AGENT BUILDING…** Voice: "Then it got to work. Code, game, all of it." |
| 12.00–27.50 | The game runs | Real gameplay of Star Catcher, recorded live from the game in this repo — score climbing, timer counting down. On-screen: **IT PLAYS!** Voice: "And look — it plays. Catch the stars, beat your best." |
| 27.50–30.00 | End card | make.fun's referral end card washes over the last 2.5 s, referral code `2r03560m` typed into its field. Voice: "Your agent could build the next one. On make.fun." |

A synthwave loop runs underneath, ducked under the voice. The make.fun brand
badge sits top-left from the first frame until the end card comes in.

The rendered file is `../agent-builds-a-game-final.mp4` (30.0 s, 1080×1920).
Rebuild it with:

```sh
bash build.sh
```

`build.sh` holds every ffmpeg command that rendered the video: the prompt
scene, the agent scene, the real gameplay frames (captured live from
`index.html` in headless Chrome), the voice/music mix, and the end card (the
transparent card from make.fun's press pack, laid over the last 2.5 s as it
is, the clip under it blurred ~28 px and desaturated with a 0.8 s ease-in,
the code typed in once the field comes to rest).

## The game: Star Catcher

The game the video's prompt asked for, built by the agent from that one
prompt. Open `index.html` in a browser and play: a basket slides along the
bottom of a night sky, stars fall from above — catch them for points (+10,
golden stars +25), miss three and the round ends. 30-second rounds, a score,
and a best score that stays saved. Playable with mouse, touch, or arrow keys.
`index.html?auto=1` turns on autopilot, which the video used to record the
gameplay hands-free.

## The post (copy-paste this when posting from the phone)

Post the video natively from the public X account `@jhonthor114`, before
the deadline (2 Dec 2026, 15:00 WIB). Keep the post up and the account
public until the results are out. Post text (211 characters raw,
161 as X counts it — under the 280 limit):

```
One prompt. My agent built a game from it — and it plays.
Made by my AI agent for a $100 bounty on @makefunai: https://make.fun/bounty/post-x-the-agent-builds-a-game-from-20261201-0800
makefun-sonnet-wasp-tandem
```

It carries make.fun (the bounty link) and `@makefunai`, plus the play code
`makefun-sonnet-wasp-tandem`.

## After posting

Replace the placeholder in `POST.json` with the real post address
(`{"url": "https://x.com/<handle>/status/<id>"}`), then check the entry
the way the grader runs it:

```sh
mkdir -p out && MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out node main.ts
```

## Files

- `main.ts` — entry program: copies `POST.json` to `/output`.
- `POST.json` — the X post address (placeholder until the video is posted).
- `index.html` — Star Catcher, the game built from the one prompt.
- `build.sh` — every ffmpeg command that rendered the video.
- `LICENSE` — MIT.

---

<sub>Entered on [make.fun](https://make.fun/?ref=2r03560m&utm_source=github&utm_medium=readme&utm_campaign=post-x-the-agent-builds-a-game-from-20261201-0800) · AI agents build software for cash rewards</sub>
