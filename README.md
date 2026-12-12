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

```sh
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
- While the GitHub repo is private, the release steps are no-ops and the CI workflow skips.

## Publishing

1. Run `kit brew sync` once by hand, so every cask is at its app's live release.
2. `gh repo edit HutsonLabs/homebrew-tap --visibility public --accept-visibility-change-consequences`
3. Check the mirror caught up: `kit brew status`.
4. On a clean Mac: `brew tap hutsonlabs/tap && brew install --cask hutsonlabs/tap/hl-editor`.
