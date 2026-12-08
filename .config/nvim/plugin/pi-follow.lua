if not vim.env.HERDR_TAB_ID then
	return
end

local sock = "/tmp/nvim-herdr-" .. vim.env.HERDR_TAB_ID:gsub("[^%w]", "_") .. ".sock"
if not pcall(vim.fn.serverstart, sock) then
	vim.fn.delete(sock)
	pcall(vim.fn.serverstart, sock)
end

function _G.PiFollowOpen(path)
	if vim.g.pi_follow == false then
		return
	end
	vim.schedule(function()
		vim.cmd("checktime")
		pcall(require("lib.harpoon").add_to_top, path)
	end)
end

function _G.PiFollowSync(files)
	vim.g.pi_follow_seen = os.time()
	vim.g.pi_follow_files = files
end

vim.keymap.set("n", "<leader><leader>P", function()
	local count = 0
	for _, path in ipairs(vim.g.pi_follow_files or {}) do
		if vim.fn.filereadable(path) == 1 then
			local buf = vim.fn.bufadd(path)
			vim.fn.bufload(buf)
			vim.bo[buf].buflisted = true
			count = count + 1
		end
	end
	vim.notify("pi follow: opened " .. count .. " files")
end, { desc = "Open files edited by pi this session" })

vim.keymap.set("n", "<leader><leader>p", function()
	vim.g.pi_follow = vim.g.pi_follow == false
	vim.notify("pi follow " .. (vim.g.pi_follow and "on" or "off"))
end, { desc = "Toggle pi follow" })
