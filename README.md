# Homebrew tap

[Copydb](https://decalages.github.io/copydb/) for macOS:

```bash
brew install --cask decalages/tap/copydb
```

This also adds the `copydb` command, which runs jobs from a terminal or a script.

**Please note:** Copydb is not signed by a registered Apple developer, and macOS refuses to open such downloads. This cask therefore removes the quarantine from Copydb after installing it, so macOS does not check the app before its first launch. Homebrew still checks that the download matches the checksum in the cask. If you prefer to decide yourself, use the `.dmg` from the [releases](https://github.com/decalages/copydb/releases/latest) instead.

Copydb looks for new versions itself. `brew upgrade --cask --greedy copydb` also updates it.

If Copydb is already in your Applications folder, add `--force` to replace it. Connections and jobs are kept.

`.github/workflows/update.yml` keeps the cask at the latest release.
