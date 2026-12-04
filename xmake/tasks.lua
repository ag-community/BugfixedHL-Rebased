task("amxx-offsets")
	set_menu({
		usage = "xmake amxx-offsets",
		description = "Generate AMXX gamedata from the built server library",
		options = {},
	})

	on_run(function ()
		import("core.project.config")
		import("core.project.project")
		import("lib.detect.find_tool")
		import("net.http")
		import("utils.archive.extract")

		config.load()

		-- Must also be updated in .github/workflows/main.yml
		-- Must also change URL_HASH
		local version = "1.0.1"
		local url = "https://github.com/tmp64/amxx-offset-generator/releases/download/v" .. version ..
			"/amxx-offset-generator-v" .. version .. ".zip"
		local sha256 = "8fb1b0dd311cdbade408621bad66bf58c2e3472a8c68d3126a5b7b1b26c6da8e"
		local projectdir = os.projectdir()
		local target = project.target("server")
		local targetfile = path.absolute(target:targetfile())
		if not os.isfile(targetfile) then
			raise("server target is not built: %s", targetfile)
		end

		local cache = path.join(projectdir, "build/amxx-offset-generator")
		local archive = path.join(cache, "amxx-offset-generator-v" .. version .. ".zip")
		local source = path.join(cache, "amxx-offset-generator-v" .. version)
		os.mkdir(cache)
		if not os.isfile(archive) or hash.sha256(archive) ~= sha256 then
			os.tryrm(archive)
			http.download(url, archive)
			if hash.sha256(archive) ~= sha256 then
				raise("sha256 mismatch for %s", archive)
			end
		end

		if not os.isdir(source) then
			extract.main(archive, cache)
		end

		local class_list = path.join(projectdir, "src/game/server/AmxxOffsetClassList.txt")
		local json = path.join(projectdir, "build/bhl-amxx-offsets-linux.json")
		local out = path.join(projectdir, "build/amxx-offsets")
		local exporter = path.join(source, "linux64/OffsetExporter.Dwarf")
		-- File doesn't have +x set in the ZIP. Fix that.
		os.vrunv("chmod", { "735", exporter })

		local envs = os.getenvs()
		local host_cxx = "/run/current-system/sw/bin/g++"
		local patchelf = find_tool("patchelf")
		if os.isfile(host_cxx) and patchelf then
			local libstdcpp = os.iorunv(host_cxx, { "-print-file-name=libstdc++.so.6" }, { try = true })
			local libc = os.iorunv(host_cxx, { "-print-file-name=libc.so.6" }, { try = true })
			if libstdcpp and libc then
				libstdcpp = libstdcpp:gsub("%s+$", "")
				libc = libc:gsub("%s+$", "")
				local glibc_dir = path.directory(libc)
				local patched = exporter .. ".patched"
				os.cp(exporter, patched)
				os.vrunv(patchelf.program, {
					"--set-interpreter", path.join(glibc_dir, "ld-linux-x86-64.so.2"),
					"--set-rpath", path.directory(libstdcpp) .. ":" .. glibc_dir,
					patched,
				})
				exporter = patched
			end
		end

		-- Add command to generate the JSON file and the offset files
		print("Generating AMXX offsets")
		os.vrunv(exporter, { "--class-list", class_list, "--so", targetfile, "--out", json }, { envs = envs })

		local python = find_tool("python3") or find_tool("python")
		if not python then
			raise("Python is required to run the AMXX offset generator")
		end
		os.mkdir(out)
		os.vrunv(python.program, {
			path.join(source, "create_amxx_files.py"),
			"--linux=" .. json,
			"--out", out,
			"--banner", "BugfixedHL-Rebased offset file. Generated using amxx-offset-generator.",
			"--file-prefix", "bhl",
		})
	end)
task_end()
