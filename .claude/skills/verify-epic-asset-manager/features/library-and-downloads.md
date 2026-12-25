# Library and downloads

Lists what the account owns, downloads it into the vault, and adds it to projects. All of it needs
an Epic account, so without one it is covered by automated tests only.

## Sub-features

- `library-list`, `library-filter`, `library-details`: need an account.
- `download-run`, `download-pause`, `download-cancel`: need an account.
- `library-add`, `library-create`: need an account.
- `downloads-empty` works without one.

## How to get to it (user POV)

- `Library` and `Downloads` in the sidebar.
- A `com.epicgames.launcher://…/product/<name>` link, given as the program's argument.

## Driving it with eam-drive

Preconditions: baseline.

- **Signed out.** `$D click Library`, `$D wait "Sign in to Epic Games"`.
- **No downloads.** `$D click Downloads`, `$D wait "Nothing yet."`, `$D shot downloads`.
- **Tests instead.** `blood test core` covers manifests, resuming, checksums, copying and the
  answers of Epic's services from samples; `blood test desktop` the queue, filters and questions.
- **Report.** "Library and downloads: automated tests only; no Epic account to verify live."

## Gotchas

- Don't put a session into the stand-in keyring to get past sign-in: Epic checks it.
- `eam.desktop.preview.main` draws these pages with made-up data. That proves layout, not behavior.
