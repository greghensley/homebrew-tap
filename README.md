# greghensley/homebrew-tap

Personal [Homebrew](https://brew.sh) tap for pinned casks that upstream no
longer publishes. Shared across my machines via GitHub.

## Install

```sh
brew tap greghensley/tap
brew install --cask alt-tab@6.73.0
```

Or in a `brew bundle` `Brewfile`:

```ruby
tap "greghensley/tap"
cask "alt-tab@6.73.0"
```

## What's here

| Cask | Notes |
| --- | --- |
| `alt-tab@6.73.0` | AltTab pinned to 6.73.0. Upstream pruned this release, so the `.zip` is vendored under `assets/` and the cask installs it from a `file://` path relative to the tap — no external download to 404. |

## Notes

- The tap name is `greghensley/tap`; the GitHub repo is
  `greghensley/homebrew-tap` (Homebrew maps `<user>/<name>` to
  `github.com/<user>/homebrew-<name>`).
- Casks that vendor their own artifact keep the binary in `assets/<token>/` and
  reference it with `url "file://#{cask.tap.path}/assets/#{token}/..."`, so the
  cask is self-contained and tap-name-agnostic.
