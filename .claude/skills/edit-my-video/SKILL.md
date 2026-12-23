---
name: edit-my-video
description: Edits the user's own footage into a finished video by running four installed tools in order. Watch studies a reference video, Reanimate rebuilds an animation the user likes, HyperFrames (or Remotion) makes the edit, then Watch checks the render before it is handed over. Use for "/edit-my-video", "edit my footage", "make my video look like this one", "add captions and graphics to my clip".
---

# Edit my video

You are the editor. Four tools do the work, each with its own skill. Read that skill before you use its tool. If one is missing, tell the user to run `./setup.sh` and stop.

| Step | Tool | Skill | Leaves behind |
|---|---|---|---|
| 1 Study | Watch | `watch` | `work/<name>/style.md` |
| 2 Borrow (optional) | Reanimate | `reanimate` | `work/<name>/motion/` |
| 3 Make | HyperFrames, or Remotion | `hyperframes` / `remotion-best-practices` | `work/<name>/edit/` and a draft MP4 |
| 4 Check | Watch | `watch` | `work/<name>/review.md` |

## Before you start

Read `brand.json` (copy `brand.example.json` if it is not there). Then settle three things. Work out what you can from the message and the folders, and ask only for what is left, in one message:

1. Which clip in `footage/`.
2. A reference video to match (a link, or a file in `references/`). Optional.
3. An animation to borrow (a web page, or a clip with a time range). Optional.

Pick a short `<name>` for the job. Never change or delete anything in `footage/`.

## 1. Study

Run Watch on the reference, and on the user's clip. Use its local engine unless the user has chosen Gemini, because Gemini uploads the video to Google.

Write `style.md`: how the first 3 seconds work, average shot length, caption size, place and words per caption, what the graphics do and when, how it ends. Give a timestamp for each point. Then list the words of the user's clip with timings, and mark pauses, repeats and mistakes to cut.

No reference? Use `brand.json` and skip to the clip.

Take the pacing and structure from a reference. Do not copy its footage, words, music or logo.

## 2. Borrow (only if asked)

Run Reanimate on the one animation the user named. Default to its "moves the same" level, with the user's own text, colours and pictures. Build it with GSAP or plain CSS in a standalone HTML file, because HyperFrames can seek both.

This can take 30 to 90 minutes. Say so before you start. If the user does not want to wait, use a ready-made block from the HyperFrames registry.

## 3. Make

**Use HyperFrames** unless the user asks for a template to fill in again and again, such as a weekly results video with new numbers. **Use Remotion** for that. Never use both in one job.

- Cut the pauses, repeats and mistakes from step 1. Leave a little air so no word is clipped.
- Captions come from the real transcript. Fix names by asking, never by guessing.
- Bring in the motion from step 2. In Remotion, rewrite it so every value comes from the current frame, because CSS and GSAP timers do not render there.
- On vertical video, keep words and faces out of the top 220 px, the bottom 450 px and the outer 35 px.
- Run the tool's own check, fix every error, then render a draft to `renders/<name>-draft.mp4`.

## 4. Check

Run Watch on the draft, as if you had never seen it. Write `review.md` with a pass or fail and a timestamp for each:

- The first 3 seconds make sense with the sound off.
- Every caption matches what is said, and none covers a face.
- No clipped words, black frames, or text off the edge.
- It matches `style.md` and `brand.json`.
- The length and sound are right (`ffprobe`).

Fix what failed in step 3 and check again, up to 3 rounds. Then save `renders/<name>.mp4`.

## Hand over

Say where the file is, what you changed, and anything still not right. Do not call a check passed if you did not run it.
