return {
	"romgrk/barbar.nvim",
	dependencies = {
		"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
		"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
	},
	init = function()
		vim.g.barbar_auto_setup = false
	end,
	opts = {
		-- Enable animations
		animation = true,

		-- Enable clickable tabs
		clickable = true,

		-- Enable auto-hide when only one buffer
		auto_hide = true,

		-- Enable icons
		icons = {
			buffer_index = false,
			buffer_number = false,
			button = "",
			filetype = {
				enabled = true,
			},
			separator = { left = "▎", right = "" },
			separator_at_end = true,
			modified = { button = "●" },
			pinned = { button = "", filename = true },
			preset = "default",
		},

		-- Sidebar filetypes for offset (Neo-tree)
		sidebar_filetypes = {
			["neo-tree"] = { event = "BufWipeout" },
		},

		-- Sorting
		sort = {
			ignore_case = true,
		},
	},
	config = function(_, opts)
		require("barbar").setup(opts)

		-- Set up keybindings
		local map = vim.keymap.set
		local opts_keymap = { noremap = true, silent = true }

		-- Move to previous/next buffer
		map("n", "<A-,>", "<Cmd>BufferPrevious<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Previous buffer" }))
		map("n", "<A-.>", "<Cmd>BufferNext<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Next buffer" }))
		map("n", "<A-h>", "<Cmd>BufferPrevious<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Previous buffer" }))
		map("n", "<A-l>", "<Cmd>BufferNext<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Next buffer" }))

		-- Re-order to previous/next
		map(
			"n",
			"<A-<>",
			"<Cmd>BufferMovePrevious<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Move buffer left" })
		)
		map(
			"n",
			"<A->>",
			"<Cmd>BufferMoveNext<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Move buffer right" })
		)

		-- Goto buffer in position
		map("n", "<A-1>", "<Cmd>BufferGoto 1<CR>", opts_keymap)
		map("n", "<A-2>", "<Cmd>BufferGoto 2<CR>", opts_keymap)
		map("n", "<A-3>", "<Cmd>BufferGoto 3<CR>", opts_keymap)
		map("n", "<A-4>", "<Cmd>BufferGoto 4<CR>", opts_keymap)
		map("n", "<A-5>", "<Cmd>BufferGoto 5<CR>", opts_keymap)
		map("n", "<A-6>", "<Cmd>BufferGoto 6<CR>", opts_keymap)
		map("n", "<A-7>", "<Cmd>BufferGoto 7<CR>", opts_keymap)
		map("n", "<A-8>", "<Cmd>BufferGoto 8<CR>", opts_keymap)
		map("n", "<A-9>", "<Cmd>BufferGoto 9<CR>", opts_keymap)
		map("n", "<A-0>", "<Cmd>BufferLast<CR>", opts_keymap)

		-- Pin/unpin buffer
		map("n", "<A-p>", "<Cmd>BufferPin<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Pin/unpin buffer" }))

		-- Close buffer
		map("n", "<A-c>", "<Cmd>BufferClose<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Close buffer" }))

		-- Magic buffer-picking mode
		map("n", "<C-p>", "<Cmd>BufferPick<CR>", vim.tbl_extend("force", opts_keymap, { desc = "Pick buffer" }))
		map(
			"n",
			"<C-s-p>",
			"<Cmd>BufferPickDelete<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Pick buffer to delete" })
		)

		-- Sort automatically by...
		map(
			"n",
			"<leader>bb",
			"<Cmd>BufferOrderByBufferNumber<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Sort by buffer number" })
		)
		map(
			"n",
			"<leader>bn",
			"<Cmd>BufferOrderByName<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Sort by name" })
		)
		map(
			"n",
			"<leader>bd",
			"<Cmd>BufferOrderByDirectory<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Sort by directory" })
		)
		map(
			"n",
			"<leader>bl",
			"<Cmd>BufferOrderByLanguage<CR>",
			vim.tbl_extend("force", opts_keymap, { desc = "Sort by language" })
		)
	end,
}
