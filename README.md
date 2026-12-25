# Epic Asset Manager, in Blood

A rewrite of [Epic Asset Manager](https://github.com/AchetaGames/Epic-Asset-Manager) (Rust, GTK 4)
in [Blood](https://github.com/anomalyco/blood) 0.0.23. It lists the Unreal Engine assets you own on
Epic and Fab, downloads them, puts them into projects, and manages engines and projects on Linux.

## Build

Needs Blood 0.0.23, clang, curl, unzip, git, Wayland and Vulkan. The program itself also calls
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
