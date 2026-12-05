# Homebrew tap for Duolo

```sh
brew install --cask ottermind/duolo/duolo
```

Installs [Duolo](https://github.com/OtterMind/duolo) in Applications. Duolo updates itself; `brew upgrade --cask duolo` works too.
Uninstall with `brew uninstall --cask duolo` (add `--zap` to also delete your tasks and settings in `~/.duolo`).

`Casks/duolo.rb` follows the latest release automatically (`.github/workflows/bump.yml`, every two hours).
