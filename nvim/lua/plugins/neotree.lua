return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>n", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
	},
	opts = {
		filesystem = {
			follow_current_file = {
				enabled = true,
			},
			window = {
				mappings = {
					["<left>"] = { "close_node", nowait = true },
					["<right>"] = "open",
					["h"] = { "close_node", nowait = true },
					["l"] = "open",
				},
			},
		},
		window = {
			position = "float",
			popup = {
				size = { height = "80%", width = "60%" },
				position = "50%",
				border = "rounded",
			},
		},
	},
}
