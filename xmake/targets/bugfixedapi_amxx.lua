local write_version = bhl_write_appversion
local no_steam = get_config("bhl_no_steam_api")

target("bugfixedapi_amxx")
	set_kind("shared")
	-- Remove "lib" prefix
	-- Add i386 to the file name
	set_basename("bugfixedapi_amxx_i386")
	set_prefixname("")

	add_files(
		path.join(os.projectdir(), "src/bugfixedapi_amxx/amxxmodule.cpp"),
		path.join(os.projectdir(), "src/bugfixedapi_amxx/bhl_api.cpp"),
		path.join(os.projectdir(), "src/bugfixedapi_amxx/bugfixedapi_amxx.cpp"),
		path.join(os.projectdir(), "src/common/convar.cpp"),
		path.join(os.projectdir(), "src/common/parsemsg.cpp"),
		path.join(os.projectdir(), "src/game/server/globals.cpp"),
		path.join(os.projectdir(), "src/public/vinterface/interface.cpp")
	)

	add_includedirs(
		path.join(os.projectdir(), "src/bugfixedapi_amxx"),
		path.join(os.projectdir(), "src/game/server"),
		path.join(os.projectdir(), "src/game/shared"),
		path.join(os.projectdir(), "src/public"),
		path.join(os.projectdir(), "src/common"),
		path.join(os.projectdir(), "src/engine"),
		path.join(os.projectdir(), "src/pm_shared"),
		path.join(os.projectdir(), "build/generated/include")
	)

	add_packages("source_sdk", { configs = { libs = false, steam = not no_steam } })
	add_packages("metamod")

	add_defines(
		"CLIENT_WEAPONS",
		"USE_METAMOD",
		"HAVE_STDINT_H",
		"HAS_STD_FILESYSTEM=1",
		"MATHLIB_USE_C_ASSERT",
		"MATHLIB_VECTOR_NONTRIVIAL",
		"MATHLIB_HEADER_ONLY",
		"NO_MALLOC_OVERRIDE",
		"PLATFORM_UNIX",
		"PLATFORM_LINUX",
		"COMPILER_GNU",
		"COMPILER_GCC",
		"GNUC",
		"POSIX",
		"LINUX",
		"_LINUX",
		"_stricmp=strcasecmp",
		"_strnicmp=strncasecmp",
		"_snprintf=snprintf",
		"_alloca=alloca",
		"_vsnprintf=vsnprintf",
		"_snwprintf=swprintf",
		'_DLL_EXT=.so',
		'SOURCE_SDK_GFX_PATH="ui/gfx/vgui"'
	)

	if no_steam then
		add_defines("NO_STEAM")
	end
	bhl_common_flags()
	before_build(function (target)
		write_version(os, io)
	end)
	-- Dependencies
	add_syslinks("dl", "pthread")
	after_build(function (target)
		if is_plat("linux") then
			os.vrunv("patchelf", { "--remove-rpath", target:targetfile() })
		end
	end)
target_end()
