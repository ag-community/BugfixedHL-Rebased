local function deploy(component, import, os, path, raise)
	local config = import("core.project.config")
	config.load()

	local publish_file = path.join(os.projectdir(), "build", "PublishPath" .. component .. ".txt")
	if not os.isfile(publish_file) then
		print("No deployment path specified. Create file %s with folder paths on separate lines for auto deployment.", publish_file)
		return
	end

	local content = os.iorunv("cat", { publish_file })
	local errors = {}
	for line in content:gmatch("[^\r\n]+") do
		line = line:gsub("^%s+", ""):gsub("%s+$", "")
		if line ~= "" then
			if not path.is_absolute(line) then
				table.insert(errors, "Path must be absolute: " .. line)
			elseif not os.isdir(line) then
				table.insert(errors, "Path doesn't exist: " .. line)
			else
				os.execv("xmake", { "install-" .. component:lower(), "-o", line }, { curdir = os.projectdir() })
			end
		end
	end

	if #errors > 0 then
		raise(table.concat(errors, "\n"))
	end
end

task("deploy-client")
	set_menu({
		usage = "xmake deploy-client",
		description = "Deploy the client using build/PublishPathClient.txt",
		options = {},
	})
	on_run(function ()
		deploy("Client", import, os, path, raise)
	end)
task_end()

task("deploy-server")
	set_menu({
		usage = "xmake deploy-server",
		description = "Deploy the server using build/PublishPathServer.txt",
		options = {},
	})
	on_run(function ()
		deploy("Server", import, os, path, raise)
	end)
task_end()
