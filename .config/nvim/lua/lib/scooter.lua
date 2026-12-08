local M = {}
local term
local base = "scooter --hidden -E '*.svg,__pycache__/**,.git/**,*.ttf,*.dot,node_modules/**,.DS_Store,.svelte-kit/**'"

local function is_running()
	if not term or not term:buf_valid() then
		return false
	end
	local channel = vim.fn.getbufvar(term.buf, "terminal_job_id")
	return channel and vim.fn.jobwait({ channel }, 0)[1] == -1
end

function M.edit_line(file_path, line)
	if term and term:buf_valid() then
		term:hide()
	end

	local current_path = vim.fn.expand("%:p")
	local target_path = vim.fn.fnamemodify(file_path, ":p")

	if current_path ~= target_path then
		vim.cmd.edit(vim.fn.fnameescape(file_path))
	end

	vim.api.nvim_win_set_cursor(0, { line, 0 })
end

function M.open()
	if is_running() then
		term:toggle()
	else
		term = require("snacks").terminal.open(base, { win = { position = "float" } })
	end
end

function M.open_with_selection()
	local selection = vim.fn.getreg('"')
	vim.cmd('normal! "ay')
	local search_text = vim.fn.getreg("a")
	vim.fn.setreg('"', selection)

	if term and term:buf_valid() then
		term:close()
	end

	local escaped_text = vim.fn.shellescape(search_text:gsub("\r?\n", " "))
	term = require("snacks").terminal.open(base .. " --fixed-strings --search-text " .. escaped_text, {
		win = { position = "float" },
	})
end

return M
