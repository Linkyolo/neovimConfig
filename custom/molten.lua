return {
	"benlubas/molten-nvim",
	dependencies = { "3rd/image.nvim" },
	build = ":UpdateRemotePlugins",
	ft = { "python", "markdown" },
	config = function()
		vim.g.molten_image_provider = "image.nvim"
		vim.g.molten_auto_open_output = true
		vim.g.molten_wrap_output = true
		vim.g.molten_output_win_max_height = 1200

		-- Keymaps stile Jupyter
		vim.keymap.set("n", "<leader>mi", ":MoltenInit<CR>", { desc = "Molten Init" })
		vim.keymap.set("n", "<leader>mr", ":MoltenEvaluateOperator<CR>", { desc = "Run operator" })
		vim.keymap.set("n", "<leader>ml", ":MoltenEvaluateLine<CR>", { desc = "Run line" })
		vim.keymap.set("v", "<leader>mr", ":MoltenEvaluateVisual<CR>", { desc = "Run selection" })
		vim.keymap.set("n", "<leader>md", ":MoltenDelete<CR>", { desc = "Delete cell" })
		vim.keymap.set("n", "<leader>mo", ":MoltenShowOutput<CR>", { desc = "Show output" })
		vim.keymap.set("n", "<leader>mh", ":MoltenHideOutput<CR>", { desc = "Hide output" })
		-- vim.keymap.set('v', '<leader>mc', ':MoltenEvaluateVisual<CR>', { desc = 'Run cell' })
		vim.keymap.set("n", "<leader>mc", function()
			local start = vim.fn.search("^# %%", "bcnW")
			local finish = vim.fn.search("^# %%", "nW")
			local s = start == 0 and 1 or start + 1
			local e = finish == 0 and vim.fn.line("$") or finish - 1
			if s > e then
				return
			end
			local keys =
				vim.api.nvim_replace_termcodes(s .. "GV" .. e .. "G:<C-u>MoltenEvaluateVisual<CR>", true, false, true)
			vim.fn.feedkeys(keys, "n")
		end, { desc = "Run cell" })
	end,
}
