//! Zed extension adapter for VaelShell.
//!
//! This crate is compiled to WebAssembly (`wasm32-wasip2`) and loaded by Zed
//! as a dev/registry extension. It does not implement a language server
//! itself; it locates the locally installed `vsh` binary and asks Zed to run
//! its built-in LSP subcommand (`vsh lsp`).

use zed_extension_api as zed;

use zed::Extension;
use zed::LanguageServerId;

/// VaelShell extension entry point registered with Zed.
struct VaelShellExtension;

impl Extension for VaelShellExtension {
    fn new() -> Self {
        Self
    }

    fn language_server_command(
        &mut self,
        _language_server_id: &LanguageServerId,
        worktree: &zed::Worktree,
    ) -> zed::Result<zed::Command> {
        let path = worktree.which("vsh").ok_or_else(|| {
            "vsh binary not found on PATH; install VaelShell or configure \
             lsp.vaelshell-lsp.binary.path in Zed settings"
                .to_string()
        })?;

        Ok(zed::Command {
            command: path,
            args: vec!["lsp".into()],
            env: worktree.shell_env(),
        })
    }
}

zed::register_extension!(VaelShellExtension);
