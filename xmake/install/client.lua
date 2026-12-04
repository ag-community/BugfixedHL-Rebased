local client_files = bhl_client_files

local function install_readme(os, projectdir, output)
	os.cp(path.join(projectdir, "README.md"), path.join(output, "README_BugfixedHL.md"))
end

local function install_client_files(os, projectdir, gamedir, output, python)
	local script = path.join(projectdir, "scripts/reencode_text_file.py")
	for _, relative in ipairs(client_files) do
		local source = path.join(gamedir, relative)
		local target = path.join(output, relative)
		local convert = relative:match("%.utf8%.txt$") ~= nil

		-- Convert file into UTF-16 LE for VGUI2
		if convert then
			target = target:gsub("%.utf8%.txt$", ".txt")
		end
		os.mkdir(path.directory(target))
		if convert then
			os.vrunv(python, { script, source, target })
		else
			-- Copy the file as-is
			os.cp(source, target)
		end
	end
end

local function install_client(os, project, projectdir, gamedir, output, python)
	local client = path.absolute(project.target("client"):targetfile())

	os.mkdir(output)
	os.mkdir(path.join(output, "cl_dlls"))
	os.cp(client, path.join(output, "cl_dlls", path.filename(client)))

	install_client_files(os, projectdir, gamedir, output, python)
	install_readme(os, projectdir, output)
end


task("install-client")
	set_menu({
		usage = "xmake install-client -o <dir>",
		description = "Install the client component into a staging directory",
		options = {
			{ "o", "output", "kv", nil, "Output directory" },
		},
	})

	on_run(function ()
		import("core.base.option")
		import("core.project.config")
		import("core.project.project")
		import("lib.detect.find_tool")
		config.load()

		local projectdir = os.projectdir()
		local gamedir = path.join(projectdir, "gamedir")
		local output = option.get("output")
		if not output then
			raise("Pass -o <dir>")
		end
		output = path.absolute(output)

		local python = find_tool("python3") or find_tool("python")
		if not python then
			raise("Python is required to convert language files")
		end

		install_client(os, project, projectdir, gamedir, output, python.program)
	end)
task_end()
