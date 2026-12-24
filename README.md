# Descoped Homebrew Tap

Homebrew formulas and casks for Descoped projects.

## Installation

```bash
brew tap descoped/tap
```

## Available Formulas

### dddns
Lightweight Dynamic DNS client with multi-provider support

```bash
brew install descoped/tap/dddns
# or after tapping:
brew install dddns
```

## Available Casks

### dkcp
CLI, MCP server and Go library for Knowledge Context Protocol (KCP) manifests. For macOS on Apple silicon and Linux on
amd64 and arm64. Documentation: https://dkcp.descoped.io

```bash
brew install --cask descoped/tap/dkcp
```

## Updating Formulas

For maintainers: Use the Makefile to update formulas after new releases.

### Update dddns formula
```bash
make update-dddns VERSION=v0.1.1
```

### Update dkcp cask
The workflow `update-dkcp` updates the cask within about 15 minutes after a release of dkcp is published. It verifies the
build provenance attestation of each file. To update at once, start the workflow manually:

```bash
gh workflow run update-dkcp.yml --repo descoped/homebrew-tap
```

`make update-dkcp VERSION=vX.Y.Z` updates the cask in a local checkout.

## Adding New Formulas

1. Create a new `.rb` file in the `Formula/` directory
2. Follow Homebrew formula conventions
3. Test locally: `brew install --build-from-source Formula/<name>.rb`
4. Commit and push to this repository

## License

MIT License - See individual project repositories for details.
