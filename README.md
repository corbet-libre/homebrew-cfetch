# homebrew-cfetch

Homebrew tap for [cfetch](https://github.com/julian-corbet/cfetch) — agent memory with ring-ordered recall over a shared brain, and native Claude Code and Codex hooks.

## Install

```bash
brew tap julian-corbet/cfetch
brew install cfetch
```

`brew upgrade cfetch` picks up new releases automatically.

## Platforms

macOS on Apple silicon and Intel, and Linux on x86_64. There is no linux-arm64
build; the formula says so rather than handing you a binary that cannot run.

## Updates

The formula here is regenerated on every release of the main repo, from the
checksums published with that release — see
[`.github/workflows/homebrew.yml`](https://github.com/julian-corbet/cfetch/blob/main/.github/workflows/homebrew.yml).
It is machine-written; edit the generator, not the formula.

## Upstream

All source, issues, and documentation live at https://github.com/julian-corbet/cfetch.

cfetch itself is licensed FSL-1.1-ALv2. The MIT license in this repository
covers the packaging metadata only.
