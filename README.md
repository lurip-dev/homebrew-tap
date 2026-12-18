# LURIP Homebrew tap

Homebrew casks for apps made by [LURIP](https://lurip.dev).

## Boxjay

[Boxjay](https://boxjay.com) is an email client with a unified inbox, calendar, tasks and boards.

```sh
brew install --cask lurip-dev/tap/boxjay
```

If Homebrew refuses to load a cask from an untrusted tap, run `brew trust lurip-dev/tap` first.

Boxjay updates itself. `brew uninstall --cask boxjay` removes the app; add `--zap` to also delete its mail data and
settings from this Mac.

## Shellferry

[Shellferry](https://shellferry.lurip.dev) is a free SFTP and SCP file manager with an SSH terminal.

```sh
brew install --cask lurip-dev/tap/shellferry
```

The cask also links the `sferry` command. Shellferry updates itself. `brew uninstall --cask shellferry` removes the
app; add `--zap` to also delete its server list and settings from this Mac (passwords stay in the macOS Keychain).
