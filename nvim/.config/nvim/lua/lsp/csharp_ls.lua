local extended = require("csharpls_extended")

vim.lsp.config("csharp_ls", {
    filetypes = { "cs", "razor" },

    cmd = function(dispatchers, config)
        return vim.lsp.rpc.start(
            { "csharp-ls", "--features", "metadata-uris,razor-support" },
            dispatchers,
            {
                cwd = config.cmd_cwd or config.root_dir,
                env = config.cmd_env,
                detached = config.detached,
            }
        )
    end,

    handlers = {
        ["textDocument/definition"] = extended.handler,
        ["textDocument/typeDefinition"] = extended.handler,
    },
})

extended.buf_read_cmd_bind()
