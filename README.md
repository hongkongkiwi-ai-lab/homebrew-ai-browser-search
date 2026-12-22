# Homebrew Tap for `qroute`

[![Auto-Update Formula](https://github.com/hongkongkiwi-ai-lab/homebrew-ai-browser-search/actions/workflows/auto-update.yml/badge.svg)](https://github.com/hongkongkiwi-ai-lab/homebrew-ai-browser-search/actions/workflows/auto-update.yml)
[![Formula CI](https://github.com/hongkongkiwi-ai-lab/homebrew-ai-browser-search/actions/workflows/test-formula.yml/badge.svg)](https://github.com/hongkongkiwi-ai-lab/homebrew-ai-browser-search/actions/workflows/test-formula.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-0e9488.svg)](https://github.com/hongkongkiwi-ai-lab/ai-browser-search/blob/main/LICENSE)

Official Homebrew tap for [`hongkongkiwi-ai-lab/ai-browser-search`](https://github.com/hongkongkiwi-ai-lab/ai-browser-search) — a zero-hosting single-binary local smart search router with deterministic rules, local semantic matching, privacy firewall, and optional ultra-fast LLM fallback.

## Installation

```bash
brew tap hongkongkiwi-ai-lab/ai-browser-search
brew install qroute
```

Or in a single command:

```bash
brew install hongkongkiwi-ai-lab/ai-browser-search/qroute
```

To install from `main` using `--HEAD`:

```bash
brew install --HEAD hongkongkiwi-ai-lab/ai-browser-search/qroute
```

### Upgrade & Uninstall

```bash
brew update && brew upgrade qroute
brew uninstall qroute
```

## Supported Platforms (for tagged releases)

| Platform | Target | Binary |
| --- | --- | --- |
| macOS Apple Silicon | `aarch64-apple-darwin` | `qroute` |
| macOS Intel | `x86_64-apple-darwin` | `qroute` |
| Linux ARM64 | `aarch64-unknown-linux-gnu` | `qroute` |
| Linux x86_64 | `x86_64-unknown-linux-gnu` | `qroute` |

## Quick Usage After Install

```bash
qroute --version
qroute doctor
qroute serve
```

Point your browser's custom search engine to:

```text
http://127.0.0.1:4190/?q=%s
```

## Automatic Release Updates

This tap stays synchronized with releases from [`hongkongkiwi-ai-lab/ai-browser-search`](https://github.com/hongkongkiwi-ai-lab/ai-browser-search):

1. Tag `vX.Y.Z` is pushed to `hongkongkiwi-ai-lab/ai-browser-search`.
2. `release.yml` builds macOS, Linux, and Windows tarballs plus `SHA256SUMS`.
3. `release.yml` sends a `repository_dispatch` (`event_type: release-published`) if `HOMEBREW_TAP_TOKEN` is set (plus a 6-hour scheduled fallback poll in `auto-update.yml`).
4. `scripts/update-formula.rb` fetches release metadata + `SHA256SUMS`, renders `Formula/qroute.rb` for all 4 macOS/Linux targets, verifies Ruby syntax (`ruby -c`), and pushes to `main` (verified by `test-formula.yml`).

- **Zero-config**: `auto-update.yml` polls every 6 hours using GitHub's built-in `GITHUB_TOKEN`.
- **Instant on release (optional)**: Add a fine-grained PAT with `contents: write` on `hongkongkiwi-ai-lab/homebrew-ai-browser-search` as repository secret `HOMEBREW_TAP_TOKEN` in `hongkongkiwi-ai-lab/ai-browser-search`.
- **Manual sync**: Run `ruby scripts/update-formula.rb [tag]` or trigger **Auto-update Formula from qroute Releases** from the Actions tab.

## License

MIT — same as [`ai-browser-search`](https://github.com/hongkongkiwi-ai-lab/ai-browser-search/blob/main/LICENSE).
