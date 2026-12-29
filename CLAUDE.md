# Working on homebrew-oxiguitar with Claude

This repository is part of OxiGuitar. Before anything else, every session
reads `claude/START-HERE.md` in the OxiGuitar project on claude.ai (the
project's files, not this repository), then the brief and roadmap it links
to, then this repository's `develop` branch and the OxiGuitar repository's
(github.com/mateusrdp/oxiguitar). START-HERE.md is the source of truth for
decisions; this file only repeats the standing rules.

## Standing rules

- No emojis anywhere, including PR attribution lines.
- Commits carry no trailers (no `Co-Authored-By`, no `Claude-Session`); no sign-off is needed.
- I merge PRs and create v* tags. Whenever I need to do something on git, give me step-by-step instructions with the exact commands.
- Open PRs with the REST API (gh pr create fails in your sessions).
- Never rewrite a pushed branch without asking me; never rebase a commit of mine into a branch.
- Update claude/START-HERE.md at the end of the session.

## This repository

- Branches: `develop` (default; pull requests, squash merges, `ci-success`
  required) and `main` (merge commits from `develop` only). Homebrew reads the
  default branch, so merging into `develop` is what updates the tap; nothing
  here is tagged or released.
- Casks are ordinary files, edited by hand. Only `version` and `sha256` are
  changed by `scripts/update-casks.sh`.
- Check casks with `brew style Casks/*.rb` and
  `brew audit --cask --strict --tap mateusrdp/oxiguitar`. Both also run on
  Linux, and CI runs them on every change; installing needs macOS, so CI does
  it when Mateus asks (label `test-macos`, or the CI workflow by hand).
