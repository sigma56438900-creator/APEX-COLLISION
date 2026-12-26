# GitHub + Godot workflow

This repository uses GitHub as the source of truth and GitHub Actions as an on-demand cloud build runner.

## What is automated

- Every push to `main` and every pull request targeting `main` runs a Godot headless import and startup check.
- The workflow installs Godot 4.8 and its matching export templates.
- The workflow installs Java 17 and the Android SDK, then exports a debug APK using the `Android` preset in `export_presets.cfg`.
- A successful run publishes the APK as the `APEX-COLLISION-Android-debug` workflow artifact. Logs are published separately.
- A manual run can be started from the repository's Actions tab using **Godot Android CI**.

## Downloading the APK

Open the successful workflow run in **Actions**, scroll to **Artifacts**, and download `APEX-COLLISION-Android-debug`. This is a debug build for testing, not a Play Store release.

## Godot editor Git integration

The project is stored in Git already. To get Git panels inside the desktop Godot editor, install the Godot Git plugin that matches the editor platform and Godot version. The plugin is a native GDExtension, so its binary must match the editor OS/architecture. Then:

1. Install Git on the computer running Godot.
2. Download a compatible Godot Git plugin release and extract its `addons/godot-git-plugin` folder into this project's `addons/` folder.
3. In Godot, open **Project > Version Control > Version Control Settings**.
4. Select **Git** as the VCS plugin and enable autoload on startup.
5. Confirm that the editor shows the Commit dock and Version Control panel.

Do not copy an old plugin binary into a newer editor blindly. Confirm the release explicitly supports the Godot version and OS/architecture first.

## Release signing

The checked-in Android preset is for debug export only. Do not commit keystore files or passwords. A signed release build should be added only after a release keystore is created and its credentials are stored as GitHub Actions secrets.

## Cloud runner boundary

GitHub-hosted Actions runners are temporary Linux machines created for each workflow run. They download the repository, run Godot headlessly, export the APK, upload artifacts, and then shut down. This is not a persistent graphical Godot desktop. A persistent remote editor requires a separately provisioned computer and a self-hosted GitHub Actions runner.
