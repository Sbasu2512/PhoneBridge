# GitHub repository setup

The supplied archive contains the source for the two client applications, but it does not contain Git history, GitHub remotes, or a chat backend. Create these repositories first:

1. `phonebridge-desktop`
2. `phonebridge-android`
3. `phonebridge-master`
4. `phonebridge-backend` (create later when backend implementation begins; do not invent server code from the current client-only project)

Push `phonebridge-desktop/` and `phonebridge-android/` as independent repositories. Then, from `phonebridge-master/`, remove the placeholder directories and run:

```bash
rm -rf desktop android
git submodule add https://github.com/YOUR_GITHUB_USERNAME/phonebridge-desktop.git desktop
git submodule add https://github.com/YOUR_GITHUB_USERNAME/phonebridge-android.git android
git add .gitmodules desktop android
```

If either component repository is private, configure a GitHub Actions token with read access to both repositories and save it as `SUBMODULES_TOKEN` in the master repository's Actions secrets. Public submodules can be checked out with the default GitHub token.

Initialize the parent branch model after the initial commit:

```bash
git branch -M master
git switch -c dev
git switch master
git switch -c public
git switch master
```

Create `build` as an orphan branch when the first release workflow publishes artifacts. Do not put application source in that branch.

Each component repository should have its own `dev`, `master`, and `public` branches. The `public` branch is a release/published-source branch, not a visibility control. All branches share the repository's visibility.

## Required GitHub Actions configuration

For signed Android production releases, add these Actions secrets to `phonebridge-master`:

- `ANDROID_KEYSTORE_BASE64`
- `ANDROID_KEYSTORE_PASSWORD`
- `ANDROID_KEY_ALIAS`
- `ANDROID_KEY_PASSWORD`
- `SUBMODULES_TOKEN` (only if submodules are private)

Protect `master` and `public` with pull-request and status-check requirements. Do not store signing keys, API credentials, private certificates or user data in Git.

## Important: shared chat implementation

The original archive had one `shared/chat-core.js` imported by both clients. To make the desktop and Android repositories independently buildable without a fifth shared-library repository, this restructure places a copy inside each client repository:

- Desktop: `src/chat-core.js`
- Android: `src/chat/chat-core.js`

Keep these copies synchronized when changing chat data structures or local chat behaviour. The future backend is not a replacement for this client-side core.

## Backend status

No backend implementation was present in the uploaded archive. The planned `phonebridge-backend` repository should be a separate service with its own deployment and release lifecycle. Do not put backend source inside the desktop or Android submodules, and do not treat API endpoint secrecy as a security boundary.
