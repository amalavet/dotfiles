local M = {}

function M.ensure_installed(tools)
	for _, tool in ipairs(tools) do
		local tool_name = type(tool) == "string" and tool or tool[1]
		local installed = require("mason-registry").is_installed(tool_name)
		if not installed then
			if type(tool) == "string" then
				vim.cmd("MasonInstall " .. tool)
			else
				vim.cmd(string.format("MasonInstall %s@%s", tool[1], tool.version))
			end
		end
	end
end

return M
