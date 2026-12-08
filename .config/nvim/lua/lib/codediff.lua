local M = {}

local function initials(name)
	local first, second = name:match("^(%S+)%s+(%S+)")
	if first then
		return vim.fn.strcharpart(first, 0, 1) .. vim.fn.strcharpart(second, 0, 1)
	end
	return vim.fn.strcharpart(name, 0, 2)
end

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
		line:append(" " .. initials(d.author or ""), sel and "CodeDiffExplorerSelected" or "Special")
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

function M.history_preview(ev)
	if ev.data.mode ~= "history" then
		return
	end
	local history = require("codediff.ui.lifecycle").get_panel_view(ev.data.tabpage)
	local function file_under_cursor()
		local node = history.tree and history.tree:get_node()
		return node and node.data and node.data.type == "file" and node.data or nil
	end
	vim.api.nvim_create_autocmd("CursorMoved", {
		buffer = history.bufnr,
		callback = function()
			local file, selected = file_under_cursor(), history.data.current_selection or {}
			if file and (file.path ~= selected.path or file.commit_hash ~= selected.commit_hash) then
				history.on_file_select(file)
			end
		end,
	})
	vim.keymap.set("n", "<CR>", function()
		local file = file_under_cursor()
		if not file then
			return vim.api.nvim_feedkeys(vim.keycode("<Plug>(codediff-history-select)"), "m", false)
		end
		history.on_file_select(file)
		local diff = require("codediff").get_session(ev.data.tabpage).modified.winid
		if diff and vim.api.nvim_win_is_valid(diff) then
			vim.api.nvim_set_current_win(diff)
		end
	end, { buffer = history.bufnr })
end

function M.restore_with_enter(ev)
	if ev.data.mode ~= "explorer" then
		return
	end
	local explorer = require("codediff.ui.lifecycle").get_panel_view(ev.data.tabpage)
	vim.keymap.set("n", "d", function()
		local confirm = vim.fn.confirm
		rawset(vim.fn, "confirm", function(msg, choices, _, kind)
			return confirm(msg, choices, 1, kind)
		end)
		pcall(require("codediff.ui.explorer.actions").restore_entry, explorer, explorer.tree)
		rawset(vim.fn, "confirm", confirm)
	end, { buffer = explorer.bufnr, nowait = true, desc = "Restore entry" })
end

return M
