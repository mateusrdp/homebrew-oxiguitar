# Contributing to homebrew-oxiguitar

Thank you for helping. Pull requests are welcome from anyone; the maintainer,
Mateus Rocha de Paula ([@mateusrdp](https://github.com/mateusrdp)), reviews them.
This repository is part of OxiGuitar and follows
[its contributing guide](https://github.com/mateusrdp/oxiguitar/blob/develop/CONTRIBUTING.md)
(file headers, design principles). What follows is the part every pull request
meets first.

## Branches and pull requests

- `develop` is where work lands, and what Homebrew reads: merging into it
  updates the tap. Branch from it and open your pull request against it.
- `main` follows `develop`. Only the maintainer merges into it.
- Feature branches are squash-merged into `develop`; `develop` is merged
  into `main` with a merge commit.
- CI must be green. The `ci-success` check sums up every other job.
- CI installs the casks on macOS only when the maintainer asks for it, with the
  label `test-macos` ([what CI tests, and when](https://github.com/mateusrdp/oxiguitar-packages/blob/main/docs/manual/src/how-it-works.md#what-ci-tests-and-when)).

You keep the copyright on what you contribute.
