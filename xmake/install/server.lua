local server_files = bhl_server_files

local function install_readme(os, projectdir, output)
	os.cp(path.join(projectdir, "README.md"), path.join(output, "README_BugfixedHL.md"))
end

local function install_server_files(os, projectdir, gamedir, output)
	for _, relative in ipairs(server_files) do
		local source = path.join(gamedir, relative)
		local target = path.join(output, relative)
		os.mkdir(path.directory(target))
		os.cp(source, target)
	end
end

local function install_server_offsets(os, projectdir, output, generate_offsets, raise)
	if not generate_offsets then
		return
	end

	local offsets_dir = path.join(projectdir, "build/amxx-offsets")
	local offset_files = os.files(path.join(offsets_dir, "*.txt"))
	local json_files = os.files(path.join(projectdir, "build/bhl-amxx-offsets-*.json"))
	if #offset_files == 0 and #json_files == 0 then
		raise("Offset files not found")
	end

	local gamedata_dir = path.join(output, "addons/amxmodx/data/gamedata/common.games/custom")
	os.mkdir(gamedata_dir)
	for _, file in ipairs(offset_files) do
		os.cp(file, gamedata_dir)
	end
	for _, file in ipairs(json_files) do
		os.cp(file, gamedata_dir)
	end
end

local function install_server(os, project, projectdir, gamedir, output, generate_offsets, raise)
	local server = path.absolute(project.target("server"):targetfile())
	local amxx = path.absolute(project.target("bugfixedapi_amxx"):targetfile())

	os.mkdir(output)
	os.mkdir(path.join(output, "dlls"))
	os.cp(server, path.join(output, "dlls", path.filename(server)))

	local amxx_dir = path.join(output, "addons/amxmodx/modules")
	os.mkdir(amxx_dir)
	os.cp(amxx, path.join(amxx_dir, path.filename(amxx)))

	install_server_files(os, projectdir, gamedir, output)
	install_server_offsets(os, projectdir, output, generate_offsets, raise)
	install_readme(os, projectdir, output)
end

task("install-server")
	set_menu({
		usage = "xmake install-server -o <dir>",
		description = "Install the server component into a staging directory",
		options = {
			{ "o", "output", "kv", nil, "Output directory" },
		},
	})
	on_run(function ()
		import("core.base.option")
		import("core.project.config")
		import("core.project.project")
		config.load()

		local projectdir = os.projectdir()
		local gamedir = path.join(projectdir, "gamedir")
		local output = option.get("output")
		if not output then
			raise("Pass -o <dir>")
		end
		output = path.absolute(output)

		install_server(os, project, projectdir, gamedir, output, get_config("bhl_generate_amxx_offsets"), raise)
	end)
task_end()
