-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- -- open up the Dashboard
-- vim.keymap.set("n", "<leader>z", ":Dashboard<CR>", {
--     desc = "Open Dashboard", -- This description will appear in WhichKey
-- })
--
-- -- Missing WhichKey descriptions
-- vim.keymap.set("n", "<leader>o", ":Obsidian<CR>", {
--     desc = "Obsidian", -- This description will appear in WhichKey
-- })

vim.keymap.set("n", "<leader>cf", function()
	require("conform").format({
		async = true,
		lsp_format = "never",
	})
end, { desc = "Format buffer" })

vim.keymap.set("n", "<leader>ci", function()
	require("conform").format({
		async = true,
		formatters = { "clang_format" },
	})
end, { desc = "Format C/++ file" })

-- Neotest keymaps ------------------------------------------
-- vim.keymap.set("n", "<leader>t", ":Neotest<CR>", {
-- 	desc = "🧪 Test",
-- })
-- vim.keymap.set("n", "<leader>tr", function()
-- 	require("neotest").run.run()
-- end, { desc = "Run nearest test" })
-- vim.keymap.set("n", "<leader>tf", function()
-- 	require("neotest").run.run(vim.fn.expand("%"))
-- end, { desc = "Run current file" })
-- vim.keymap.set("n", "<leader>ta", function()
-- 	require("neotest").run.run({ suite = true })
-- end, { desc = "Run all tests" })
-- -- vim.keymap.set("n", "<leader>td", function()
-- --     require("neotest").run.run({ strategy = "dap" })
-- -- end, { desc = "Debug nearest test" })
-- vim.keymap.set("n", "<leader>ts", function()
-- 	require("neotest").run.stop()
-- end, { desc = "Stop test" })
-- vim.keymap.set("n", "<leader>tn", function()
-- 	require("neotest").run.attach()
-- end, { desc = "Attach to nearest test" })
-- vim.keymap.set("n", "<leader>to", function()
-- 	require("neotest").output.open()
-- end, { desc = "Show test output" })
-- vim.keymap.set("n", "<leader>tp", function()
-- 	require("neotest").output_panel.toggle()
-- end, { desc = "Toggle output panel" })
-- vim.keymap.set("n", "<leader>tv", function()
-- 	require("neotest").summary.toggle()
-- end, { desc = "Toggle summary" })
-- -- vim.keymap.set("n", "<leader>tc", function()
-- --     require("neotest").run.run({ suite = true, env = { CI = true } })
-- -- end, { desc = "Run all tests with CI" })
