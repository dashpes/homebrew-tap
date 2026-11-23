# homebrew-tap

This repository is a Homebrew tap. It contains the casks and the formulae for my projects.

## Add the tap

The tap is private. Homebrew gets it through SSH.

```sh
brew tap dashpes/tap git@github.com:dashpes/homebrew-tap.git
```

## Install an app

| Cask | App |
| --- | --- |
| `printroom` | A Markdown viewer and editor for reports |

The source repository of Printroom is private. Homebrew needs a GitHub token to get the release file.

1. Make a GitHub token that can read the `dashpes/printroom` repository. With the GitHub CLI, `gh auth token` shows a token.
2. Set the token in the shell: `export HOMEBREW_GITHUB_API_TOKEN=<token>`.
3. Run `brew install --cask printroom`.

## Release a new version of a cask

1. Attach the new file to a release in the source repository.
2. Calculate the checksum: `shasum -a 256 <file>`.
3. Set `version`, `sha256`, and the asset id in the cask file.
4. Run `brew audit --cask <name>`.
5. Commit the change and push it.
