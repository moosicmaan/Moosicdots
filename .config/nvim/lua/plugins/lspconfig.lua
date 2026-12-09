return {
    "neovim/nvim-lspconfig",
    opts = {
        inlay_hints = {
            enabled = true,
            exclude = {
                "vue",
                "java",
            },
            codelens = {
                enabled = true,
            },
        },

        servers = {
            clangd = {
                on_attach = function(client)
                    client.server_capabilities.documentFormattingProvider =
                        false
                    client.server_capabilities.documentRangeFormattingProvider =
                        false
                end,
            },
            lua_ls = {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim", "hl" },
                        },
                        workspace = {
                            checkThirdParty = false,
                            library = {
                                "/usr/share/hypr/stubs",
                            },
                        },
                    },
                },
            },
        },
    },
}
