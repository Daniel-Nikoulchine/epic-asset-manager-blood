# Epic Asset Manager verification map

The maintained source for verifying what users can do. Read this, then follow the feature's file.

## Baseline

- `./build.sh` succeeded and `$D launch` printed `READY`; `$D doctor` says `OK`.
- `D` is the path of `eam-drive`, from the repo root. `H=/tmp/eam-verify-$(id -u)/main` is the run's folder.
- In zsh `$D` must be a bare path; pass `--run NAME` as separate words.
- The window is 1240x800. The sidebar is `0,0,197,800`, a details panel `841,0,1240,800`.

## Conventions

- Every recipe starts from a fresh `launch` unless it says otherwise.
- `click Projects` and the other page names mean the sidebar. On Settings they appear twice.
- Capture the action and the result, plus a side effect outside the window where there is one.
- Report an entry point you didn't use as not verified, with the reason.

## Contract for a feature file

An H1 with a paragraph, then `Sub-features`, `How to get to it (user POV)`,
`Driving it with eam-drive` (starts with `Preconditions:`) and `Gotchas`.

## Features

- [Projects](projects.md): list, choose an engine, open in the editor, read logs.
- [Engines](engines.md): list, launch, open the folder, find builds to download.
- [Settings](settings.md): folders, colours, GitHub token.
- [Fab](fab.md): search, filter, details, load more. Live service.
- [Sign in](sign-in.md): login page, code, refusal. Success needs an account.
- [Library and downloads](library-and-downloads.md): needs an account; what can be checked without.
