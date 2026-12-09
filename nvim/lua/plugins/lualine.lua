return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("lualine").setup({
			options = {
				theme = "auto",
				component_separators = { left = "|", right = "|" },
				-- component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},
			sections = {
				-- lualine_b = {
				-- 	{
				-- 		"fileformat",
				-- 		symbols = {
				-- 			unix = "unix", -- e712
				-- 			dos = "dos", -- e70f
				-- 			mac = "mac", -- e711
				-- 			-- unix = "", -- e712
				-- 			-- dos = "", -- e70f
				-- 			-- mac = "", -- e711
				-- 		},
				-- 	},
				-- },
				lualine_b = { { "branch", icon = "" }, "diff", "diagnostics" },
				lualine_x = { "encoding", "filetype" },
			},
		})
	end,
}
