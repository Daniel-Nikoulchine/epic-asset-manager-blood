# Settings

Chooses the folders for downloads, engines and projects, the colours, and the GitHub access.
Every change is saved at once.

## Sub-features

- `settings-folders` adds, reorders and removes folders.
- `settings-colours` switches between dark and light.
- `settings-github` checks a user name and token with GitHub and keeps the token only when accepted.
- `settings-signout` appears only when signed in.

## How to get to it (user POV)

- `Settings` in the sidebar.

## Driving it with eam-drive

Preconditions: baseline.

- **Add.** `$D click Settings`, `$D pick $H/home/Extra`, `$D click "Add a folder" --nth 1`, `$D wait home/Extra`. `--nth` 1, 2, 3 are vaults, engines, projects.
- **Reorder.** `$D click "Use first"`, `$D shot folders`. `Extra` is on top.
- **Remove.** `$D click Remove --nth 2`, `$D gone Documents/EpicVault`.
- **Colours.** `$D click "Dark colours"`, `$D shot light`. The page is light and all labels are readable.
- **GitHub refusal.** `$D click "User name"`, `$D type Some-One`, `$D click Token --nth 2`, `$D type bad_TOKEN1`, `$D click "Check and save"`, `$D wait "The server refused (status 403)"`. `calls.log` has no `store`.
- **Saved.** `cat $H/home/.config/epic-asset-manager/settings.json`: `vaults` holds only `Extra`, `dark` is `false`, `github_user` is `Some-One`, and the token is nowhere in it.
- **Proof.** `$D keep settings`.

## Gotchas

- `settings.json` doesn't exist before the first change.
- `Token` also matches the sentence above the fields, hence `--nth 2`.
- Without `pick`, the dialog counts as cancelled and nothing is added.
- The field for the token shows it in clear text.
