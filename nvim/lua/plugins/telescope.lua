return {
	"nvim-telescope/telescope.nvim",
	tag = "v0.1.9",
	dependencies = { "nvim-lua/plenary.nvim" },

	config = function()
		require("telescope").setup({
			defaults = {
				file_ignore_patterns = {
					"%.git/",
				},
			},
			pickers = {
				buffers = {
					mappings = {
						i = {
							["<C-d>"] = require("telescope.actions").delete_buffer,
						},
					},
				},
				find_files = {
					hidden = true,
				},
			},
		})

		local builtin = require("telescope.builtin")

		local arg0 = vim.fn.argv(0)

		local project_root
		if arg0 ~= "" and vim.fn.isdirectory(arg0) == 1 then
			project_root = vim.fs.normalize(arg0)
		elseif arg0 ~= "" then
			-- was a file, take its directory
			project_root = vim.fs.dirname(vim.fs.abspath(arg0))
		else
			project_root = vim.fn.getcwd()
		end

		vim.keymap.set("n", "<leader>sf", function()
			builtin.find_files({ cwd = project_root })
		end, { desc = "[S]earch [F]iles (project root)" })

		vim.keymap.set("n", "<leader>sg", function()
			builtin.live_grep({ cwd = project_root })
		end, { desc = "[S]earch by [G]rep (project root)" })

		vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
		vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })
	end,
}
