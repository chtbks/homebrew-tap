# Chatbooks Homebrew Tap

Homebrew formulae for Chatbooks command-line tools.

## Install

```bash
HOMEBREW_GITHUB_API_TOKEN="$(gh auth token)" brew install chtbks/tap/cb
```

Run `gh auth login` once first. The token is required because `cb` release
assets live in the private `chtbks/cb_cli` repository.

## Formulae

- `cb`: Chatbooks API command-line client.
