# homebrew-tap

This repository is a Homebrew tap. It contains the casks and the formulae for my projects.

## Install an app

| Cask | App |
| --- | --- |
| `printroom` | A Markdown viewer and editor for reports |

Run `brew install --cask dashpes/tap/<cask>`. The first install also adds the tap.

## Release a new version of a cask

1. Attach the new file to a release in the source repository.
2. Calculate the checksum: `shasum -a 256 <file>`.
3. Set `version` and `sha256` in the cask file.
4. Run `brew audit --cask <name>`.
5. Commit the change and push it.
