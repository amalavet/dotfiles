local M = {}

function M.compact_history()
	local nodes = require("codediff.ui.history.nodes")
	local prepare_node = nodes.prepare_node
	rawset(nodes, "prepare_node", function(node, max_width, commit, file, single)
		local d = node.data or {}
		if d.type ~= "commit" then
			return prepare_node(node, max_width, commit, file, single)
		end
		local sel = d.hash == commit and (single or not file)
		local line = require("codediff.ui.lib.line")()
		line:append(d.short_hash, sel and "CodeDiffExplorerSelected" or "Identifier")
		line:append(" " .. d.subject, sel and "CodeDiffExplorerSelected" or "Normal")
		return line
	end)
end

function M.esc_to_sidebar_then_quit(ev)
	require("codediff").set_keymap(ev.data.tabpage, "n", "<Esc>", function()
		local session = require("codediff").get_session(ev.data.tabpage)
		local sidebar = session and session.explorer and session.explorer.winid
		if not sidebar or vim.api.nvim_get_current_win() == sidebar then
			return vim.cmd("CodeDiff")
		end
		vim.api.nvim_set_current_win(sidebar)
	end)
end

return M
