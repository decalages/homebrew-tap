# Homebrew tap

[Copydb](https://decalages.github.io/copydb/) for macOS:

```bash
brew install --cask decalages/tap/copydb
```

This also adds the `copydb` command, which runs jobs from a terminal or a script.

Copydb is not signed by a registered Apple developer, so macOS blocks its first launch. Choose “Open Anyway” in System Settings → Privacy & Security, or run:

```bash
xattr -dr com.apple.quarantine /Applications/Copydb.app
```

Copydb looks for new versions itself. `brew upgrade --cask --greedy copydb` also updates it.

If Copydb is already in your Applications folder, add `--force` to replace it. Connections and jobs are kept.

`.github/workflows/update.yml` keeps the cask at the latest release.
