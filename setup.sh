#!/usr/bin/env bash
# Installs the four tools into this folder only, straight from their makers. Safe to run again.
#   ./setup.sh          check this computer, then install
#   ./setup.sh --check  only check, install nothing
set -euo pipefail
cd "$(dirname "$0")"

missing=0
need() { # name, test command, how to get it
  if eval "$2" >/dev/null 2>&1; then echo "  ok       $1"; else echo "  missing  $1  ->  $3"; missing=1; fi
}
echo "Checking your computer"
need "Claude Code" "command -v claude" "https://code.claude.com/docs/en/setup"
need "Node.js 22.19 or newer" "node -e 'const [a,b]=process.versions.node.split(\".\").map(Number);process.exit(a>22||(a===22&&b>=19)?0:1)'" "https://nodejs.org"
need "FFmpeg" "command -v ffmpeg && command -v ffprobe" "Mac: brew install ffmpeg"
need "Python 3.10 or newer (Watch)" "python3 -c 'import sys;sys.exit(sys.version_info<(3,10))'" "https://python.org"
need "yt-dlp (Watch, for links)" "command -v yt-dlp" "Mac: brew install yt-dlp"
need "Bun (Reanimate)" "command -v bun" "https://bun.sh"
if [ "$missing" = 1 ]; then echo; echo "Install what is missing, then run ./setup.sh again."; exit 1; fi
[ "${1:-}" = "--check" ] && exit 0

add() { echo; echo "Installing $1"; npx -y skills@latest add "$2" --skill "${@:3}" -a claude-code -y; }
add "Watch" bradautomates/claude-video watch
add "Reanimate" NiazMorshed2007/reanimate reanimate
add "HyperFrames" heygen-com/hyperframes hyperframes hyperframes-cli hyperframes-registry media-use reverse-any-video
add "Remotion" remotion-dev/skills remotion-best-practices remotion-create remotion-captions remotion-render

[ -f brand.json ] || cp brand.example.json brand.json
echo; echo "Done. Put your video in footage/, run 'claude' in this folder and type:  /edit-my-video"
