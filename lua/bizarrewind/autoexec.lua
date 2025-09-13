local job_id = 0
local function create_terminal()
	vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("L")
	vim.api.nvim_win_set_width(0, 50)
	job_id = vim.bo.channel
end

vim.keymap.set("n", "<leader>st", function()
	create_terminal()
end)

local function get_command()
	local filetype = vim.bo.filetype
	local filepath = vim.fn.expand("%:p")

	if filetype == "c" then
		-- Compile to a.exe and run
		command = string.format('gcc "%s" -o a.exe && clear && ./a.exe', filepath)
	elseif filetype == "java" then
		-- Compile first
		local classname = vim.fn.expand("%:t:r") -- filename without extension
		command = string.format('javac "%s" && clear && java %s', filepath, classname)
	else
		print("Unsupported file type")
		return
	end
	if filepath == "" then
		print("No file path found. Save the file first.")
		return
	end

	return command
end

local function autoexec()
	local command = get_command()
	--create a new terminal if it doesnt exist
	if job_id == 0 then
		create_terminal()
		vim.cmd("startinsert")
	end
	if job_id then
		--send command to the terminal
		vim.fn.chansend(job_id, command .. "\r\n")
		print("Running:", command)
	else
		print("Couldnt send job no job id")
	end
end
--
vim.keymap.set("n", "fj", function()
	autoexec()
end)

vim.keymap.set("t", "GG", function()
	if job_id == 0 then
		print("No Ternimal job")
		return
	end
	vim.cmd("q")
	job_id = 0
end)

--
vim.keymap.set("n", "<leader>gg", function()
	if vim.bo.buftype == "terminal" then
		vim.cmd("q")
		job_id = 0
		print("Successfully set job_id to 0")
	else
		print("Not in a terminal buffer")
	end
end, { noremap = true })
--
--
vim.keymap.set("n", "<leader>sgg", function()
	if job_id == 0 then
		print("No Ternimal job")
		return
	end
	vim.fn.chansend(job_id, "exit \r\n")
	vim.cmd("")
	vim.cmd("startinsert")
	job_id = 0
end)
