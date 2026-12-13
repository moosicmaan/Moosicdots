return {
	-- add symbols-outline
	{
		"snacks.nvim",
		opts = {
			git = {
				enabled = true,
			},
			gh = {
				enabled = true,
			},
			dashboard = {
				enabled = false,
			},
			picker = {
				sources = {
					buffers = {
						hidden = true,
					},
					grep = {
						hidden = true,
					},
					files = {
						hidden = true,
					},
					explorer = {
						-- to show the explorer to the right, add the below to
						-- your config under `opts.picker.sources.explorer`
						-- layout = { layout = { position = "right" } },
						-- your explorer configuration comes here
						-- or leave it empty to use the default settings
						-- refer to the configuration section below
						hidden = true,
						tree = true,
						auto_close = false,

						jump = { close = true },
						layout = {
							layout = { position = "right" },
							preset = "sidebar",
							preview = true,
							git_status = true,
						},
					},
				},
			},
		},
	},
}
