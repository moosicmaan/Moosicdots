return {
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"antoinemadec/FixCursorHold.nvim",
			"rcasia/neotest-bash",
		},
		opts = function(_, opts)
			-- Fix Treesitter language mapping in Neotest's
			-- embedded subprocess.
			local subprocess = require("neotest.lib.subprocess")
			local original_init = subprocess.init

			subprocess.init = function(...)
				original_init(...)

				if subprocess.enabled() then
					subprocess.call("vim.treesitter.language.register", { "bash", "sh" })
				end
			end

			-- Configure Bash adapter.
			opts.adapters = opts.adapters or {}
			opts.adapters["neotest-bash"] = {
				executable = "bashunit",
				args = {},
			}

			return opts
		end,
	},
}
