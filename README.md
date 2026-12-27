![Homebrew  /  Moved · qroute](.github/readme.svg)

# qroute Homebrew Tap (retired)

**This tap is retired.** The [shared Homebrew tap](https://github.com/hongkongkiwi-ai-lab/homebrew-tap) now publishes [`qroute`](https://github.com/hongkongkiwi-ai-lab/homebrew-tap/blob/main/Formula/qroute.rb) for macOS and Linux.

## First installation

```sh
brew install hongkongkiwi-ai-lab/tap/qroute
qroute --version
```

## Moving from this tap

Check `brew info qroute` first. Run the migration below only if your installed formula came from `hongkongkiwi-ai-lab/ai-browser-search`. Homebrew requires removing that copy before you can untap its source.

```sh
brew uninstall qroute
brew untap hongkongkiwi-ai-lab/ai-browser-search
brew install hongkongkiwi-ai-lab/tap/qroute
qroute --version
```

If you only added the old tap, skip the uninstall step.

[Project documentation](https://github.com/hongkongkiwi-ai-lab/ai-browser-search) · [All formulas](https://github.com/hongkongkiwi-ai-lab/homebrew-tap#formulas)
