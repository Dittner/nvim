return {
	{
		"goolord/alpha-nvim",
		dependencies = { "echasnovski/mini.icons" },
		config = function()
			require("alpha").setup(require("alpha.themes.theta").config)
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			local date = os.date("%d %B %Y, %H:%M")
			local v = vim.version()
			local version = " v" .. v.major .. "." .. v.minor .. "." .. v.patch

			dashboard.section.buttons.val = {
				dashboard.button("c", "   ~/.config", ":cd $HOME/.config/ | :lua require('oil').open('.')<CR>"),
				dashboard.button("n", "   ~/.config/nvim", ":cd $HOME/.config/nvim | :lua require('oil').open('.')<CR>"),
				dashboard.button("g", "   ~/.config/nvim/lua/plugins/greeting.lua", ":cd $HOME/.config/nvim | :edit $HOME/.config/nvim/lua/plugins/greeting.lua<CR>"),
				dashboard.button("k", "   ~/.config/lua/core/keymaps.lua", ":cd $HOME/.config/nvim | :edit $HOME/.config/nvim/lua/core/keymaps.lua<CR>"),
				-- dashboard.button("f", "󰮗   Find file", ":cd $HOME | Telescope find_files<CR>"),
				-- dashboard.button("e", "   File Tree", ":cd $HOME | Oil<CR>"),
				-- dashboard.button("r", "   Recent", ":Telescope oldfiles<CR>"),
				-- dashboard.button("R", "󱘞   Ripgrep", ":Telescope live_grep<CR>"),
				dashboard.button("q", "󰗼   Quit", ":qa<CR>"),
				dashboard.button("1", "   Projects", ":cd $HOME/Projects/ | :lua require('oil').open('.')<CR>"),
				dashboard.button("2", "   Faustus", ":cd $HOME/Projects/Faustus/ | :lua require('oil').open('.')<CR>"),
				dashboard.button("3", "   Faustus/IndexApi", ":cd $HOME/Projects/Faustus/index-api/ | :lua require('oil').open('.')<CR>"),
				dashboard.button("4", "   LogsParser", ":cd $HOME/Projects/logs_parser/ | :lua require('oil').open('.')<CR>"),
				dashboard.button("5", "   Labs", ":cd $HOME/Projects/labs/ | :lua require('oil').open('.')<CR>"),
			}

			function CenterText(text, width)
				local totalPadding = width - #text
				local leftPadding = math.floor(totalPadding / 2)
				local rightPadding = totalPadding - leftPadding
				return string.rep(" ", leftPadding) .. text .. string.rep(" ", rightPadding)
			end

			dashboard.section.footer.val = {
				CenterText(date, 50),
				CenterText(version, 50),
			}

			-- Send config to alpha
			alpha.setup(dashboard.opts)

			-- Disable folding on alpha buffer
			vim.cmd([[autocmd FileType alpha setlocal nofoldenable]])
		end,
	},
}
