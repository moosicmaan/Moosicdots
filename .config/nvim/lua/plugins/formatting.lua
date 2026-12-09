return {
    --     {
    --         "stevearc/conform.nvim",
    --         opts = {
    --             format_on_save = function(bufnr)
    --                 -- Never automatically format C files
    --                 if vim.bo[bufnr].filetype == "c" then
    --                     return nil
    --                 end
    --
    --                 -- Retain LazyVim's normal behavior for other files
    --                 return {
    --                     timeout_ms = 500,
    --                     lsp_format = "fallback",
    --                 }
    --             end,
    --         },
    --     },
}
