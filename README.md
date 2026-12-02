# roblox-storyv2

## Installed skill

The **roblox-reels** agent skill is installed at `.claude/skills/roblox-reels/` (copied from
[mykrwtttt/roblox-story](https://github.com/mykrwtttt/roblox-story)). It creates narrated, vertical
Roblox-style story reels with three.js and Remotion.

To use it, open this repository in a skill-compatible agent and ask, for example:
**"Use roblox-reels to make a short about a town where every laugh creates a balloon."**

Requirements: Node.js 20+, Python 3.10+ (`kokoro`, `faster-whisper`, `soundfile`, `numpy`, `scipy`,
`pillow`), and `ffmpeg`/`ffprobe` on PATH. See `.claude/skills/roblox-reels/SKILL.md` for details.
