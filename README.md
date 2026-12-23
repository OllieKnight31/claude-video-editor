# Claude Video Editor

Four GitHub tools, joined up so Claude can edit your videos. Drop in a clip, say what you want, get an MP4 back.

```
1 Watch                    studies a video you like
2 Reanimate                rebuilds an animation you like
3 HyperFrames or Remotion  makes your video
4 Watch again              checks it, and sends it back to step 3 if something is off
```

## What each one does

| Tool | Its job here | Made by | Licence |
|---|---|---|---|
| [Watch](https://github.com/bradautomates/claude-video) | Gives Claude the frames and the transcript of any video | bradautomates | MIT |
| [Reanimate](https://github.com/NiazMorshed2007/reanimate) | Records an animation, rebuilds it, and compares the two until they match | NiazMorshed2007 | MIT |
| [HyperFrames](https://github.com/heygen-com/hyperframes) | Edits your footage, adds captions and graphics, renders the MP4 | HeyGen | Apache 2.0 |
| [Remotion](https://github.com/remotion-dev/remotion) | Makes templates you can fill in again and again | Remotion | Free for individuals and companies of up to 3 people. [Bigger companies need a licence](https://remotion.dev/license) |

HyperFrames and Remotion do a similar job, so you use one per video. Start with HyperFrames.

## Set it up

You need [Claude Code](https://code.claude.com/docs/en/setup), Node.js 22.19+, FFmpeg, Python 3.10+, yt-dlp and Bun. The setup script tells you which ones you are missing.

```bash
git clone https://github.com/OllieKnight31/claude-video-editor
cd claude-video-editor
./setup.sh
```

Not technical? Open Claude Code and paste this:

> Clone https://github.com/OllieKnight31/claude-video-editor, run its setup script, and help me install anything it says is missing.

## Use it

1. Put your clip in `footage/`.
2. Open Claude Code in this folder.
3. Ask, for example:

```
/edit-my-video footage/my-clip.mp4, cut the pauses and add captions
/edit-my-video footage/my-clip.mp4, pace it like this reel: <link>
/edit-my-video footage/my-clip.mp4, and open with the card animation from <web page>
```

Your finished video lands in `renders/`. Put your colours and font in `brand.json` once and every video uses them.

## Good to know

- It is not instant. A 12 second test clip with captions and two graphics took about 25 minutes, checks included. Copying an animation with Reanimate adds 30 to 90 minutes.
- Watch works on your computer by default here. If you turn on its Gemini option, your video is uploaded to Google.
- Borrow the pacing and the movement from other people's videos, not their footage, words or music.
- HyperFrames sends its makers a usage note. Tell Claude no if you do not want that.
- Tested on a Mac: the setup, and the Watch, HyperFrames, Watch route. The Reanimate and Remotion steps install but have not been run through this skill yet. Not tested on Windows.

## Credit

This repo holds only the joining-up: one skill, one setup script and the brand file. The four tools are installed fresh from their makers and stay under their own licences. Not affiliated with any of them.

MIT licence for the files in this repo.
