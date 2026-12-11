return {
    "stevearc/conform.nvim",
    dependencies = { "mason.nvim" },
    opts = {
        formatters_by_ft = {
            lua = { "stylua" },
            fish = { "fish_indent" },
            sh = { "shfmt" },
            jsonc = { "fixjson" },
        },
        -- format_on_save = function(bufnr)
        -- Never automatically format C files
        -- if vim.bo[bufnr].filetype == "c" then
        --     return nil
        -- end

        -- Retain LazyVim's normal behavior for other files
        --     return {
        --         timeout_ms = 500,
        --         lsp_format = "fallback",
        --     }
        -- end,
        -- -- The options you set here will be merged with the builtin formatters.
        -- -- You can also define any custom formatters here.
        -- ---@type table<string, conform.FormatterConfigOverride|fun(bufnr: integer): nil|conform.FormatterConfigOverride>
        -- formatters = {
        -- 	injected = { options = { ignore_errors = true } },
        -- 	-- # Example of using dprint only when a dprint.json file is present
        -- 	-- dprint = {
        -- 	--   condition = function(ctx)
        -- 	--     return vim.fs.find({ "dprint.json" }, { path = ctx.filename, upward = true })[1]
        -- 	--   end,
        -- 	-- },
        -- 	--
        -- 	-- # Example of using shfmt with extra args
        -- 	-- shfmt = {
        -- 	--   prepend_args = { "-i", "2", "-ci" },
        -- 	-- },
        -- },
    },
}
