# Releasing PhoneBridge

## Repository responsibilities

- `phonebridge-desktop`: Electron source and desktop CI.
- `phonebridge-android`: React Native/Kotlin source and Android CI.
- `phonebridge-master`: pins exact component commits, builds both applications, publishes a unified release and maintains the `build` artifact branch.
- `phonebridge-backend`: planned independent service; not part of client builds.

## Branch flow

Use `dev` for active work, `master` for tested/stable code, and `public` for the approved release snapshot. Merge through pull requests and require component CI checks to pass.

In the master repository, the submodule pointers are the release selection mechanism. Update the desktop and Android submodule pointers to the exact commits you want, test the parent build, then promote the parent repository to `public`.

A push to `phonebridge-master:public` triggers the release workflow. It builds:

- Fedora RPM from the desktop submodule;
- Android APK and AAB from the Android submodule;
- SHA-256 checksums and a JSON release manifest.

The workflow publishes the collected files to the master repository's `build` branch and creates a GitHub Release. The `build` branch contains generated artifacts only; do not develop application source there.

A manual `workflow_dispatch` run builds and uploads Actions artifacts but does not update `build` or publish a GitHub Release.

## Versioning

The master repository's root `VERSION` is the release version. The workflow copies it into the Android submodule before Gradle builds because the Android Gradle configuration reads `VERSION` from its repository root. The desktop build receives the same version as Electron Builder metadata.

Use `MAJOR.MINOR.PATCH` versions, for example `0.3.0`. Keep the version compatible with the Android Gradle version-code calculation in `android/app/build.gradle`.

## Required Actions secrets

For a production release, configure:

- `ANDROID_KEYSTORE_BASE64`
- `ANDROID_KEYSTORE_PASSWORD`
- `ANDROID_KEY_ALIAS`
- `ANDROID_KEY_PASSWORD`

If either component repository is private, also configure `SUBMODULES_TOKEN` with read access to both component repositories. Never commit the keystore or credentials.

The release workflow refuses to publish from `public` without the Android signing keystore. Manual builds can run without it for testing, but those outputs are debug-signed and must not be distributed as production updates.

## GitHub visibility

A repository has one visibility setting for all branches. The `public` branch name does not make that branch public. If source development must remain private while downloads are public, use a separate public release repository or publish releases from a public master repository.

## Before first release

1. Create and push the desktop and Android repositories.
2. Initialize their `dev`, `master`, and `public` branches.
3. Add them as submodules in this repository as described in `SETUP.md`.
4. Create `dev`, `master`, and `public` branches in this repository.
5. Configure the required Actions secrets and branch protection.
6. Verify a manual release workflow run before merging a release to `public`.
