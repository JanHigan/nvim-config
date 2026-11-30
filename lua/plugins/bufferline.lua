return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	lazy = false,
	opts = {
		options = {
			mode = "buffers",
			separator_style = "slant",
			always_show_bufferline = true,
			offsets = {
				{
					filetype = "neo-tree",
					text = "File Explorer",
					text_align = "center",
					separator = true,
				},
			},
		},
	},
	keys = {
		{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous tab" },
		{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next tab" },
		{ "<leader>bd", "<cmd>bdelete<cr>", desc = "Close tab" },
	},
}
