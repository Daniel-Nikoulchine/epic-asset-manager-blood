---
name: verify-epic-asset-manager
description: Drive and verify the real Epic Asset Manager desktop window (the Blood app in this repo) on a hidden display. Use after changing core/ or desktop/, to reproduce a bug report, or whenever a claim about the app's behavior needs a screenshot and side effects as proof.
---

# Verify Epic Asset Manager

A native desktop window written in Blood. There is no DOM and no working accessibility tree on
Linux, so `scripts/eam-drive` finds text by drawing it and matching it on the screen, and sends
real mouse and keyboard events. It needs no change to the app. Run everything from the repo root:

    D=.claude/skills/verify-epic-asset-manager/scripts/eam-drive
    $D --help

Then read [features/README.md](features/README.md) and the file for the feature you verify.

## Launch

    ./build.sh          # a few seconds; needs blood 0.0.23 on PATH (~/.blood/bin)
    $D launch           # ready when it prints READY; --empty starts without engine and projects

Each `launch` gets its own Xvfb display, home, cache and keyring in `/tmp/eam-verify-<uid>/<run>`,
seeded with one engine (5.4.4, its editor is a script that logs its arguments) and two projects:
`Island` (wants 5.4) and `Racer` (wants 4.27, which isn't there). `--run NAME`, put before the
command, starts further instances that run side by side.

Needs Xvfb, ImageMagick, fontconfig, a Vulkan driver, and Python with NumPy and Pillow.
The app is only drivable this way under X11; the user's Wayland session is a different code path,
so say so when a change concerns windowing.

Never drive the user's own window, and never start the app for verification without `eam-drive`.
Even without a session bus `secret-tool` finds the user's real keyring, which holds their Epic
session. The harness puts a stand-in first on `PATH`.

## Doctor

    $D doctor

Read-only. `OK`, or why the instance isn't worth driving: process or display gone, wrong home,
rebuilt since launch, sources newer than the build, no sidebar. Run it first when anything is odd.

## Drive

| Command | What it does |
|---|---|
| `wait TEXT`, `gone TEXT` | until the text is shown, or no longer shown (`--timeout`, 10 s) |
| `click TEXT` | refuses when the text is shown more than once; then use `--nth N` or `--within X0,Y0,X1,Y1` |
| `type TEXT` | into the focused field; ASCII only. Click the field by its hint first |
| `key enter`, `key escape`, `key ctrl+q` | |
| `scroll 5 --at X,Y` | wheel steps down; negative goes up |
| `pick FOLDER` | what the next folder dialog answers; must lie in the run's folder, is created |

Give text exactly as shown, one line of it. A match scores about 0.95, a lookalike up to 0.88, the
limit is 0.9. Words of three or four letters score lower: narrow with `--within` and pass
`--min-score 0.8`. Put `--` before text that starts with a dash.

Automated checks come first, they are quicker: `blood test core`, `blood test desktop`.

## Evidence

    $D shot NAME        # build/verify/<run>/NAME.png
    $D keep NAME        # build/verify/<run>/NAME-{calls.log,app.log,settings.json}

- Use the window the way a user does. `desktop/preview.blood` shows made-up data and proves only looks.
- Capture the action and the state after it, and look at the image: a match isn't a judgement.
- Check what happened outside the window: `calls.log` (browser, dialogs, keyring calls, editor
  starts), `settings.json`, the `.uproject` file. Those are read from the run's folder before `stop`.
- Only the keyring, the browser, the folder dialog and the Unreal editor are stand-ins. Epic, Fab
  and GitHub are the real services: don't hammer them, and expect listings to change.
- Nobody has an Epic account for this. What needs one is listed in
  [features/library-and-downloads.md](features/library-and-downloads.md); report it as not verified.

## Cleanup

    $D stop

Stops only the two processes `launch` started and deletes the run's folder. `build/verify` stays.
Do it after failed attempts too. If `state.json` is missing after a crash in `launch`, look at
`/tmp/eam-verify-<uid>/<run>` yourself.
