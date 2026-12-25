# Projects

Lists the Unreal projects in the user's project folders, assigns an engine to one, opens it in the
editor, and shows its logs.

## Sub-features

- `projects-list` shows name, engine and folder; a missing engine is named.
- `projects-engine` writes the chosen engine into the `.uproject` file and keeps its other fields.
- `projects-open` starts the engine's editor with the project.
- `projects-folder` opens the project's folder.
- `projects-log` shows a log, newest line first, and closes with the button or Escape.

## How to get to it (user POV)

- `Projects` in the sidebar, then a project's row.

## Driving it with eam-drive

Preconditions: baseline.

- **List.** `$D click Projects`, `$D wait "Wants engine 4.27, which isn't here"`. `Island` shows `Unreal Engine 5.4.4`.
- **Details.** `$D click Racer --nth 1`, `$D wait "Fast cars"`. The panel has no `Open in editor` yet.
- **Choose an engine.** `$D click "Choose an engine"`, `$D click "Unreal Engine 5.4.4" --within 841,150,1240,250`, `$D gone "Wants engine 4.27, which isn't here"`.
- **File.** `cat "$H/home/Documents/Unreal Projects/Racer/Racer.uproject"`. `EngineAssociation` is the engine's folder and `VerifyKeep` is still `untouched`.
- **Open.** `$D click "Open in editor"`, `$D wait "Starting the editor. The first start can take minutes."`. `calls.log` has `UnrealEditor …/Racer.uproject`.
- **Folder.** `$D click "Open folder"`. `calls.log` has `xdg-open …/Unreal Projects/Racer`.
- **Log.** `$D click Read`, `$D wait "LogInit: Verification marker"`, `$D shot log`, `$D key escape`, `$D gone "LogInit: Verification marker"`.
- **Proof.** `$D shot projects`, `$D keep projects`, and a copy of the `.uproject` file.

## Gotchas

- `Racer` matches the row and its path, hence `--nth 1`.
- The editor is a script. A real engine's start isn't covered.
- `Look again` rescans the disk; use it after changing files under `$H/home`.
