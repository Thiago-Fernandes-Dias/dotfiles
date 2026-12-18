return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
			callback = function(args)
				if pcall(vim.treesitter.start, args.buf) then
					local lang = vim.treesitter.language.get_lang(args.match)
					if lang and vim.treesitter.query.get(lang, "indents") then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end
			end,
		})

		vim.keymap.set({ "n", "x" }, "<A-Right>", function()
			vim.treesitter.select("parent")
		end, { desc = "Increment treesitter selection" })

		vim.keymap.set("x", "<A-Left>", function()
			vim.treesitter.select("child")
		end, { desc = "Decrement treesitter selection" })
	end,
}
