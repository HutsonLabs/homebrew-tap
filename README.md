# HutsonLabs Homebrew tap

Homebrew casks for HutsonLabs' macOS apps. Every app is Apple-silicon only, notarized and signed
by the HutsonLabs Developer ID (team `M9Z3N2R97A`), and updates itself, so the casks are marked
`auto_updates true`.

| Cask | App |
| --- | --- |
| `hl-bear` | Bear, the HutsonLabs web browser (macOS 27 or later) |
| `hl-termhut` | term.hut (macOS 26 or later) |
| `hl-editor` | Editor (macOS 14 or later) |

## Install

Homebrew 7 refuses casks from third-party taps until you trust them, so trust this one once after
tapping it:

```sh
brew tap hutsonlabs/tap
brew trust hutsonlabs/tap
brew install --cask hutsonlabs/tap/hl-bear
brew install --cask hutsonlabs/tap/hl-termhut
brew install --cask hutsonlabs/tap/hl-editor
```

## Maintenance

- The source of record is the Spaces repo `HutsonLabs/homebrew-tap`; Spaces push-mirrors every
  commit to `github.com/HutsonLabs/homebrew-tap`. Never edit or push on GitHub: the next mirror
  push overwrites it.
- Casks are updated by `kit brew sync` (devkit), which downloads the app's live release, verifies
  it (stapled, and notarized Developer ID from the team in `.devkit.toml`'s `[brew]`), rewrites
  `version` and `sha256`, runs `brew style`, and commits. Each app's release runs it: bear's
  `release.yml`, term.hut's `release.yml`/`finish-release.yml`, and com.hutsonlabs.editor's
  `scripts/publish-release.sh`. It can also be run by hand.
- `kit brew status` shows each cask's version against its app's live release (the livecheck
  `/download` redirect).
- The release steps (`kit brew sync --if-tapped`) and the CI workflow run only while the GitHub
  repo is public.

## Publishing

The tap is published: `github.com/HutsonLabs/homebrew-tap` has been public since 2026-12-12.
`kit brew status` shows whether the mirror is public and caught up with Spaces.
