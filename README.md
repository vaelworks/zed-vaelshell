# VaelShell (`vsh`) for Zed

Syntax highlighting and LSP support for VaelShell (`.vsh`, `.vash`, `.vshm`) in [Zed](https://zed.dev).

## Contents

- `extension.toml` — Zed extension manifest registering the `vaelshell` language and the `vaelshell-lsp` language server.
- `languages/vaelshell/config.toml` — language configuration: `vsh`/`vash`/`vshm` path suffixes, the `^#!.*\bvsh\b` first-line (shebang) pattern, `// ` line comments, brackets, and autoclose rules.
- `Cargo.toml` / `src/lib.rs` — Rust/WASM (`wasm32-wasip2`, `zed_extension_api` 0.7) LSP adapter: the extension looks up `vsh` on `PATH` via the worktree and starts `vsh lsp` with the worktree's shell environment, so no manual `lsp.vaelshell-lsp.binary` setting is needed when `vsh` is on `PATH` (the setting below remains an override).

## Prerequisites

Build and install `vsh` so it is available on your `PATH`:

```sh
blood build vaelshell.cli.main -o ./vsh
install -m755 ./vsh ~/.local/bin/vsh
```

## Install the dev extension

From Zed, open the extension developer workflow and add this directory as a dev extension, or clone/copy it into Zed's dev-extensions directory:

```sh
# development install: point Zed at this checkout's editors/zed directory
mkdir -p ~/.local/share/zed/extensions/dev
ln -s "$PWD/editors/zed" ~/.local/share/zed/extensions/dev/vaelshell
```

Then run `zed: install dev extension` (via the command palette / Extensions panel → "Install Dev Extension") and select the `editors/zed` directory. Restart Zed and open a `.vsh`, `.vash`, or `.vshm` file to verify highlighting.

## Wire up `vsh lsp` in Zed settings

With the Rust/WASM adapter installed and `vsh` on `PATH`, no settings are needed. To override the binary path, add the `vaelshell-lsp` language server to your Zed `settings.json` (keybinding: `cmd+,` / gear icon → Open Settings, or edit `~/.config/zed/settings.json`):

```json
{
  "lsp": {
    "vaelshell-lsp": {
      "binary": {
        "path": "vsh",
        "arguments": ["lsp"]
      }
    }
  },
  "languages": {
    "vaelshell": {
      "language_servers": ["vaelshell-lsp"]
    }
  }
}
```

If your Zed version uses the older `language_servers` settings shape, use the equivalent form:

```json
{
  "language_servers": {
    "vaelshell-lsp": {
      "command": "vsh",
      "args": ["lsp"]
    }
  }
}
```

Either way the server started is always `vsh lsp`, providing diagnostics, completion, hover, and document symbols for `.vsh`/`.vash`/`.vshm` files.

## Building / publishing

```sh
rustup target add wasm32-wasip2
cargo check --target wasm32-wasip2 --locked
```

CI (`.github/workflows/ci.yml`) runs the same check. `Cargo.lock` is committed, as in `zed-industries/extensions`. To publish, submit this repo as a new extension PR to [zed-industries/extensions](https://github.com/zed-industries/extensions) following its extension guidelines (the grammar `rev` in `extension.toml` must stay pinned to a commit of [tree-sitter-vaelshell](https://github.com/vaelworks/tree-sitter-vaelshell)).
