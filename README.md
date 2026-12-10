# PhoneBridge — release orchestrator

This repository coordinates releases of the independent PhoneBridge desktop and Android repositories. It is not the source repository for either application: `desktop/` and `android/` are Git submodules pinned to exact commits.

## Repositories

- `phonebridge-desktop` — Electron application.
- `phonebridge-android` — React Native + Kotlin Android application.
- `phonebridge-backend` — not included in the supplied code; future, independently deployed service.

## Branches

- `dev`: integration and release preparation.
- `master`: stable release configuration.
- `public`: approved public source snapshot / release trigger.
- `build`: generated desktop and Android build artifacts only.

GitHub visibility applies to the entire repository, not individual branches. A `public` branch in a private repository is still private; a public repository exposes all its branches. If you want private development and public source, use separate private source repositories and public mirrors.

## Quick start

See `SETUP.md` before initializing Git or adding submodules. The repository URLs in `.gitmodules` cannot be populated until you create the two component repositories on GitHub.

## Build locally

After initializing both submodules and installing the desktop, Android and signing toolchains:

```bash
./scripts/build-all.sh
```

The script creates `out/` containing the RPM, APK, AAB and checksums. The Android release build requires a production signing keystore supplied through environment variables; without it, Gradle may fall back to the debug key and that output must not be distributed as a production update.

## Icons

`assets/` contains the icon source artwork. `scripts/make-icons.py` writes generated icon assets into the desktop and Android submodules. Run it from this repository after both submodules have been initialized.
