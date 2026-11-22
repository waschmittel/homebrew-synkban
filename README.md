# homebrew-synkban

Homebrew tap for [Synkban](https://github.com/waschmittel/Synkban), a local-first, syncable kanban board and notes app for macOS (Apple Silicon).

```sh
brew install --cask waschmittel/synkban/synkban
# or
brew tap waschmittel/synkban
brew install --cask synkban
```

Release builds are not signed with a paid Apple Developer ID, so the cask removes the macOS download quarantine flag automatically during installation.

## Automation

`Casks/synkban.rb` is **generated** by the release workflow of [Synkban](https://github.com/waschmittel/Synkban) whenever a stable `v*` tag is pushed there (pre-release tags containing `-` are skipped). Do not edit it by hand; update `.github/workflows/release.yml` in the main repository instead.

## One-time setup

The release workflow pushes to this repository using a token stored in the *Synkban* repository secrets as `HOMEBREW_TAP_TOKEN`: a fine-grained personal access token with **Contents: read and write** on this repository only.
