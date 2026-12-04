local no_steam = get_config("bhl_no_steam_api")

target("test_server")
	set_kind("binary")
	add_files(
		path.join(os.projectdir(), "src/tests/server/main.cpp"),
		path.join(os.projectdir(), "src/tests/common/plat_linux.cpp")
	)
	add_includedirs(
		path.join(os.projectdir(), "src/tests/common")
	)
	add_packages("source_sdk", { configs = { libs = false, steam = not no_steam } })
	add_defines(
		"GNUC",
		"POSIX",
		"LINUX",
		"_LINUX",
		"MATHLIB_HEADER_ONLY",
		"NO_MALLOC_OVERRIDE",
		"HAS_STD_FILESYSTEM=1",
		'_DLL_EXT=.so',
		'SOURCE_SDK_GFX_PATH="ui/gfx/vgui"'
	)
	add_links("tier1", "vstdlib", "tier0")
	add_syslinks("dl")
	if no_steam then
		add_defines("NO_STEAM")
	end
	bhl_common_flags()
	add_deps("server", { links = false, linkdirs = false, inherit = false })
	after_build(function (target)
		if is_plat("linux") then
			os.vrunv("patchelf", { "--remove-rpath", target:targetfile() })
		end
	end)
	on_run(function (target)
		import("core.project.project")
		local server = project.target("server")
		local envs = os.getenvs()
		envs.LD_LIBRARY_PATH = "." .. (envs.LD_LIBRARY_PATH and ":" .. envs.LD_LIBRARY_PATH or "")
		os.execv(path.absolute(target:targetfile()), { path.absolute(server:targetfile()) }, {
			curdir = path.join(os.projectdir(), "src/tests/workdir"),
			envs = envs,
		})
	end)
target_end()

target("test_client")
	set_kind("binary")
	add_files(
		path.join(os.projectdir(), "src/tests/client/main.cpp"),
		path.join(os.projectdir(), "src/tests/common/plat_linux.cpp"),
		path.join(os.projectdir(), "src/game/shared/CGameVersion.cpp")
	)
	add_includedirs(
		path.join(os.projectdir(), "src/tests/common"),
		path.join(os.projectdir(), "src/game/server"),
		path.join(os.projectdir(), "src/game/shared"),
		path.join(os.projectdir(), "src/public"),
		path.join(os.projectdir(), "src/common"),
		path.join(os.projectdir(), "src/engine"),
		path.join(os.projectdir(), "src/pm_shared"),
		path.join(os.projectdir(), "external/semver.c/include")
	)
	add_packages("source_sdk", { configs = { libs = false, steam = not no_steam } })
	add_defines(
		"GNUC",
		"POSIX",
		"LINUX",
		"_LINUX",
		"MATHLIB_HEADER_ONLY",
		"NO_MALLOC_OVERRIDE",
		"HAS_STD_FILESYSTEM=1",
		'_DLL_EXT=.so',
		'SOURCE_SDK_GFX_PATH="ui/gfx/vgui"'
	)
	add_links("tier1", "vstdlib", "tier0")
	add_syslinks("dl")
	if no_steam then
		add_defines("NO_STEAM")
	end
	bhl_common_flags()
	add_deps("semver")
	add_deps("client", { links = false, linkdirs = false, inherit = false })
	after_build(function (target)
		if is_plat("linux") then
			os.vrunv("patchelf", { "--remove-rpath", target:targetfile() })
		end
	end)
	on_run(function (target)
		import("core.project.project")
		local client = project.target("client")
		local envs = os.getenvs()
		envs.LD_LIBRARY_PATH = "." .. (envs.LD_LIBRARY_PATH and ":" .. envs.LD_LIBRARY_PATH or "")
		os.execv(path.absolute(target:targetfile()), { path.absolute(client:targetfile()) }, {
			curdir = path.join(os.projectdir(), "src/tests/workdir"),
			envs = envs,
		})
	end)
target_end()
