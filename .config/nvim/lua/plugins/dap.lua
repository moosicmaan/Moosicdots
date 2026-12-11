return {
	{
		"mfussenegger/nvim-dap",
		event = "VeryLazy",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
			"jay-babu/mason-nvim-dap.nvim",
			"theHamsta/nvim-dap-virtual-text",
		},
		opts = function()
			local dap = require("dap")
			dap.adapters.bash = {
				type = "executable",
				command = "bash-debug-adapter",
				args = {},
			}

			dap.configurations.sh = {
				{
					type = "bash",
					request = "launch",
					name = "Debug Bash script",
					program = "${file}",
				},
			}
		end,
	},
}
