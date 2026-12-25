# Engines

Lists Unreal Engine installations, starts them, and offers downloads from Epic and GitHub.

## Sub-features

- `engines-list` shows version and folder.
- `engines-launch` starts the editor without a project.
- `engines-folder` opens the engine's folder.
- `engines-epic` lists Epic's Linux builds; needs an Epic account.
- `engines-docker` lists GitHub's images; needs a GitHub token with access to Epic's repository.

## How to get to it (user POV)

- `Engines` in the sidebar.

## Driving it with eam-drive

Preconditions: baseline.

- **List.** `$D click Engines`, `$D wait "Unreal Engine 5.4.4"`.
- **Launch.** `$D click Launch`. `calls.log` has a line `UnrealEditor` without a project.
- **Folder.** `$D click "Open folder"`. `calls.log` has `xdg-open …/Unreal Engine/5.4.4`.
- **Signed out.** `$D wait "Sign in to see them."` stands where Epic's builds would be.
- **No token.** `$D click "Show the images"`, `$D wait "Add your GitHub user name and token in the settings first"`.
- **Empty.** With `$D --run bare launch --empty`: `$D --run bare click Engines`, `$D --run bare wait "No engine found. Download one below, or add the folder where yours is in the settings."`
- **Proof.** `$D shot engines`, `$D keep engines`.

## Gotchas

- `calls.log` is written by the started program; give it a second.
- Downloading and unpacking an engine has never been verified live.
