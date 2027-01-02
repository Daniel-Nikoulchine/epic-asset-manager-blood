# Epic Asset Manager, in Blood

A rewrite of [Epic Asset Manager](https://github.com/AchetaGames/Epic-Asset-Manager) (Rust, GTK 4)
in [Blood](https://github.com/anomalyco/blood) 0.0.25. It lists the Unreal Engine assets you own on
Epic and Fab, downloads them, puts them into projects, and manages engines and projects on Linux.

## Build

Needs Blood 0.0.25, clang, curl, unzip, git, Wayland and Vulkan. The program itself also calls
`secret-tool` (keyring), `unzip`, `tar`, `xdg-open`, and `zenity` or `kdialog` for choosing folders.

    ./build.sh            # fetches what is missing, then builds build/epic-asset-manager
    ./build.sh install    # also adds it to your application menu

## Layout

- `core`: Epic's and Fab's services, manifests, downloads, engines, projects. No window, no C.
- `desktop`: the window. `state.blood` decides, `view.blood` draws, `worker.blood` does the waiting.
- `pkg`, `deps`: Blood's UI packages and wgpu-native, fetched by `setup.sh`.

    blood test core && blood test desktop

`desktop/preview.blood` draws any page with made-up data, without an account.

## Before you sign in

Blood calls its TLS and crypto early and unaudited. Your Epic session travels over it.
The session and the GitHub token are kept in the system keyring only.

## Different from the original

- Settings and favourites live in `~/.config/epic-asset-manager/settings.json`; the original's are
  not imported. Vault, engine and project folders have the same defaults, so finished downloads are found.
- Plugins and games are filters in the library instead of pages of their own.
- The accent colour can't be changed.
- Interrupted downloads are marked, so they never count as complete, and continue where they stopped.

## Command line

Sign in once in the desktop app. The same binary runs without a window with
`--cli`. Commands print JSON to stdout by default (a trailing `--json` is
optional). Progress and errors go to stderr. Check the exit code before using results.

    eam() { ./build/epic-asset-manager --cli "$@"; }
    eam library sync
    eam assets list
    eam assets search "castle"
    eam assets info ID
    eam projects list
    eam assets download ID RELEASE
    eam assets install ID RELEASE --project "/absolute/path/Game.uproject"
    eam downloads status

Sync returns the merged item count. List, search (title or developer) and info
read the desktop cache for the account in the keyring. Use the item's `id`
and a `releases[].id` from its JSON. Check `engines` yourself before installing.
Install accepts content assets and exact paths from projects list. It downloads
missing data and skips existing files. Both transfer commands wait for completion
and return the release ID. Avoid running another transfer for that release at
the same time. Status lists complete and partial vault releases, not live jobs.

Run `sh tests/cli.sh` after building for an offline test with a temporary home.
