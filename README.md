# Godatcode Homebrew tap

Homebrew formulae for [Praesidio](https://github.com/Godatcode/Praesidio), a
security layer for MCP (Model Context Protocol) servers.

## Install

```sh
brew install godatcode/tap/praesidio
```

Or tap first, then install by name. Recent Homebrew versions only load
formulae from third-party taps you trust; naming the tap in
`brew install godatcode/tap/praesidio` does that for you, but here you trust
it yourself:

```sh
brew tap godatcode/tap
brew trust --formula godatcode/tap/praesidio   # on Homebrew versions with `brew trust`
brew install praesidio
```

Works on macOS (Apple silicon, Intel) and Linux (x86_64, aarch64). The
formula installs the prebuilt binary from
[Praesidio's GitHub Releases](https://github.com/Godatcode/Praesidio/releases),
checked against the release's SHA-256 checksums.

Upgrade with `brew upgrade praesidio`. Uninstall with
`brew uninstall praesidio && brew untap godatcode/tap`.

## How the formula stays current

[`update-formula.yml`](.github/workflows/update-formula.yml) runs every six
hours (and on demand from the Actions tab). It reads the latest Praesidio
release, downloads its `SHA256SUMS`, rewrites the version, URLs and checksums
in [`Formula/praesidio.rb`](Formula/praesidio.rb), installs, tests and audits
the result with Homebrew, and commits it if anything changed. It uses only
this repository's `GITHUB_TOKEN`.

## License

[MIT](LICENSE)
