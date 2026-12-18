# Fardale's Guix Channel

A personal Guix channel providing additional packages.

## Packages

| Package | Description | Version | Approach |
|---------|-------------|---------|----------|
| `codex` | OpenAI Codex CLI - lightweight coding agent | 0.179.0 | Pre-built binary from GitHub releases |
| `vibe-cli` | Mistral Vibe - minimal CLI coding agent | 2.25.4 | Wrapper using `uv` to manage Python deps |

## Usage

Add this channel to your Guix configuration (`~/.config/guix/channels.scm`):

```scheme
(cons* (channel
        (name 'fardale)
        (url "https://github.com/FardaleM/guix-channel")
        (branch "main"))
       %default-channels)
```

Then update and install:

```bash
guix pull
guix install codex       # Install OpenAI Codex CLI
guix install vibe-cli    # Install Mistral Vibe CLI
```

Or use them temporarily without installing:

```bash
guix shell codex       # Try codex
guix shell vibe-cli    # Try vibe-cli
```

## Package Notes

### codex

Binary package that downloads the pre-built x86_64 Linux (musl) binary from
[GitHub releases](https://github.com/openai/codex/releases). The binary is
extracted and installed to `bin/codex`.

### vibe-cli

Mistral Vibe has 100+ Python dependencies, making a native Guix package
impractical. This package creates a wrapper script (`bin/vibe`) that uses
[`uv`](https://github.com/astral-sh/uv) to run `mistral-vibe`. The first
invocation will download and cache the package and its dependencies; subsequent
runs are fast.

Requires `uv` and `python` to be available (automatically pulled in as inputs).

## License

The package definitions in this channel are released under the same license
as the respective upstream packages (Apache 2.0).
