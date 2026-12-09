return {
	"rmagatti/auto-session",
	lazy = false,

	---enables autocomplete for opts
	---@module "auto-session"
	---@type AutoSession.Config
	opts = {
		suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
		auto_restore_enabled = false, -- Don't restore session on startup (clean state)
		auto_save_enabled = true, -- Still save sessions when quitting
		-- log_level = 'debug',
	},
	keys = {
		{ "<leader>Sr", "<cmd>SessionRestore<cr>", desc = "[S]ession [r]estore" },
		{ "<leader>Ss", "<cmd>SessionSave<cr>", desc = "[S]ession [s]ave" },
		{ "<leader>Sd", "<cmd>SessionDelete<cr>", desc = "[S]ession [d]elete" },
		{ "<leader>Sf", "<cmd>Autosession search<cr>", desc = "[S]ession [f]ind" },
	},
}
