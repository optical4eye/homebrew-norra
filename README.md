# homebrew-norra

Homebrew tap for [Norra](https://github.com/optical4eye/norra), a terminal
system monitor for Apple Silicon on macOS 27.

## Install

The formula becomes available after the first stable release and tap update.

```sh
brew tap optical4eye/norra
brew install optical4eye/norra/norra
```

Run `norra` to open the monitor. Use `brew upgrade norra` to update it.

## Formula updates

The **Update Homebrew formula** workflow checks for a stable GitHub release
every six hours and when the generator or workflow changes on main. To update
immediately, run the workflow on the default branch and optionally specify
a stable tag such as `v0.1.0`.

The generator downloads the macOS ARM64 archive and checks its SHA-256 against
the release's `SHA256SUMS`. It validates the Ruby syntax before replacing
`Formula/norra.rb`. The workflow commits and pushes only changes to this file.
If no stable release exists yet, the scheduled check leaves the tap unchanged.

To generate the formula locally, run `./scripts/bump.sh` for the latest stable
release or `./scripts/bump.sh v0.1.0` for a specific release. The script does
not commit changes.
