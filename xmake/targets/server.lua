local write_version = bhl_write_appversion
local no_steam = get_config("bhl_no_steam_api")

target("server_common")
	set_kind("object")
	add_files(
		path.join(os.projectdir(), "src/common/convar.cpp"),
		path.join(os.projectdir(), "src/common/parsemsg.cpp"),
		path.join(os.projectdir(), "src/pm_shared/pm_debug.cpp"),
		path.join(os.projectdir(), "src/pm_shared/pm_math.cpp"),
		path.join(os.projectdir(), "src/pm_shared/pm_shared.cpp"),
		path.join(os.projectdir(), "src/game/shared/CGameVersion.cpp"),
		path.join(os.projectdir(), "src/game/shared/mathlib.cpp")
	)
	add_includedirs(
		path.join(os.projectdir(), "src/game/server"),
		path.join(os.projectdir(), "src/game/shared"),
		path.join(os.projectdir(), "src/public"),
		path.join(os.projectdir(), "src/common"),
		path.join(os.projectdir(), "src/engine"),
		path.join(os.projectdir(), "src/pm_shared"),
		path.join(os.projectdir(), "external/semver.c/include"),
		path.join(os.projectdir(), "build/generated/include")
	)
	add_packages("source_sdk", { configs = { libs = false, steam = not no_steam } })
	add_defines(
		"CLIENT_WEAPONS",
		"SERVER_DLL",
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
target_end()

target("server_amxx_order")
	set_kind("phony")
	add_deps("bugfixedapi_amxx")
target_end()

target("server")
	set_kind("shared")
	-- Set the original name
	set_basename("hl")
	-- Remove "lib" prefix
	set_prefixname("")

	add_files(
		path.join(os.projectdir(), "src/public/vinterface/interface.cpp"),
		path.join(os.projectdir(), "src/game/server/wpn_shared/hl_wpn_glock.cpp"),
		path.join(os.projectdir(), "src/game/server/aflock.cpp"),
		path.join(os.projectdir(), "src/game/server/agrunt.cpp"),
		path.join(os.projectdir(), "src/game/server/airtank.cpp"),
		path.join(os.projectdir(), "src/game/server/animating.cpp"),
		path.join(os.projectdir(), "src/game/server/animation.cpp"),
		path.join(os.projectdir(), "src/game/server/apache.cpp"),
		path.join(os.projectdir(), "src/game/server/barnacle.cpp"),
		path.join(os.projectdir(), "src/game/server/barney.cpp"),
		path.join(os.projectdir(), "src/game/server/bigmomma.cpp"),
		path.join(os.projectdir(), "src/game/server/bloater.cpp"),
		path.join(os.projectdir(), "src/game/server/bmodels.cpp"),
		path.join(os.projectdir(), "src/game/server/bullsquid.cpp"),
		path.join(os.projectdir(), "src/game/server/buttons.cpp"),
		path.join(os.projectdir(), "src/game/server/cbase.cpp"),
		path.join(os.projectdir(), "src/game/server/CBugfixedServer.cpp"),
		path.join(os.projectdir(), "src/game/server/client.cpp"),
		path.join(os.projectdir(), "src/game/server/com_utils.cpp"),
		path.join(os.projectdir(), "src/game/server/combat.cpp"),
		path.join(os.projectdir(), "src/game/server/controller.cpp"),
		path.join(os.projectdir(), "src/game/server/crossbow.cpp"),
		path.join(os.projectdir(), "src/game/server/crowbar.cpp"),
		path.join(os.projectdir(), "src/game/server/defaultai.cpp"),
		path.join(os.projectdir(), "src/game/server/doors.cpp"),
		path.join(os.projectdir(), "src/game/server/effects.cpp"),
		path.join(os.projectdir(), "src/game/server/egon.cpp"),
		path.join(os.projectdir(), "src/game/server/explode.cpp"),
		path.join(os.projectdir(), "src/game/server/flyingmonster.cpp"),
		path.join(os.projectdir(), "src/game/server/func_break.cpp"),
		path.join(os.projectdir(), "src/game/server/func_tank.cpp"),
		path.join(os.projectdir(), "src/game/server/game.cpp"),
		path.join(os.projectdir(), "src/game/server/gamerules.cpp"),
		path.join(os.projectdir(), "src/game/server/gargantua.cpp"),
		path.join(os.projectdir(), "src/game/server/gauss.cpp"),
		path.join(os.projectdir(), "src/game/server/genericmonster.cpp"),
		path.join(os.projectdir(), "src/game/server/ggrenade.cpp"),
		path.join(os.projectdir(), "src/game/server/globals.cpp"),
		path.join(os.projectdir(), "src/game/server/gman.cpp"),
		path.join(os.projectdir(), "src/game/server/h_ai.cpp"),
		path.join(os.projectdir(), "src/game/server/h_battery.cpp"),
		path.join(os.projectdir(), "src/game/server/h_cine.cpp"),
		path.join(os.projectdir(), "src/game/server/h_cycler.cpp"),
		path.join(os.projectdir(), "src/game/server/h_export.cpp"),
		path.join(os.projectdir(), "src/game/server/handgrenade.cpp"),
		path.join(os.projectdir(), "src/game/server/hassassin.cpp"),
		path.join(os.projectdir(), "src/game/server/headcrab.cpp"),
		path.join(os.projectdir(), "src/game/server/healthkit.cpp"),
		path.join(os.projectdir(), "src/game/server/hgrunt.cpp"),
		path.join(os.projectdir(), "src/game/server/hornet.cpp"),
		path.join(os.projectdir(), "src/game/server/hornetgun.cpp"),
		path.join(os.projectdir(), "src/game/server/houndeye.cpp"),
		path.join(os.projectdir(), "src/game/server/ichthyosaur.cpp"),
		path.join(os.projectdir(), "src/game/server/islave.cpp"),
		path.join(os.projectdir(), "src/game/server/items.cpp"),
		path.join(os.projectdir(), "src/game/server/leech.cpp"),
		path.join(os.projectdir(), "src/game/server/lights.cpp"),
		path.join(os.projectdir(), "src/game/server/maprules.cpp"),
		path.join(os.projectdir(), "src/game/server/monstermaker.cpp"),
		path.join(os.projectdir(), "src/game/server/monsters.cpp"),
		path.join(os.projectdir(), "src/game/server/monsterstate.cpp"),
		path.join(os.projectdir(), "src/game/server/mortar.cpp"),
		path.join(os.projectdir(), "src/game/server/mp5.cpp"),
		path.join(os.projectdir(), "src/game/server/multiplay_gamerules.cpp"),
		path.join(os.projectdir(), "src/game/server/nihilanth.cpp"),
		path.join(os.projectdir(), "src/game/server/nodes.cpp"),
		path.join(os.projectdir(), "src/game/server/observer.cpp"),
		path.join(os.projectdir(), "src/game/server/osprey.cpp"),
		path.join(os.projectdir(), "src/game/server/path.cpp"),
		path.join(os.projectdir(), "src/game/server/pathcorner.cpp"),
		path.join(os.projectdir(), "src/game/server/plane.cpp"),
		path.join(os.projectdir(), "src/game/server/plats.cpp"),
		path.join(os.projectdir(), "src/game/server/player.cpp"),
		path.join(os.projectdir(), "src/game/server/python.cpp"),
		path.join(os.projectdir(), "src/game/server/rat.cpp"),
		path.join(os.projectdir(), "src/game/server/roach.cpp"),
		path.join(os.projectdir(), "src/game/server/rpg.cpp"),
		path.join(os.projectdir(), "src/game/server/satchel.cpp"),
		path.join(os.projectdir(), "src/game/server/schedule.cpp"),
		path.join(os.projectdir(), "src/game/server/scientist.cpp"),
		path.join(os.projectdir(), "src/game/server/scripted.cpp"),
		path.join(os.projectdir(), "src/game/server/shotgun.cpp"),
		path.join(os.projectdir(), "src/game/server/singleplay_gamerules.cpp"),
		path.join(os.projectdir(), "src/game/server/skill.cpp"),
		path.join(os.projectdir(), "src/game/server/sound.cpp"),
		path.join(os.projectdir(), "src/game/server/soundent.cpp"),
		path.join(os.projectdir(), "src/game/server/spectator.cpp"),
		path.join(os.projectdir(), "src/game/server/squadmonster.cpp"),
		path.join(os.projectdir(), "src/game/server/squeakgrenade.cpp"),
		path.join(os.projectdir(), "src/game/server/subs.cpp"),
		path.join(os.projectdir(), "src/game/server/talkmonster.cpp"),
		path.join(os.projectdir(), "src/game/server/teamplay_gamerules.cpp"),
		path.join(os.projectdir(), "src/game/server/tempmonster.cpp"),
		path.join(os.projectdir(), "src/game/server/tentacle.cpp"),
		path.join(os.projectdir(), "src/game/server/triggers.cpp"),
		path.join(os.projectdir(), "src/game/server/tripmine.cpp"),
		path.join(os.projectdir(), "src/game/server/turret.cpp"),
		path.join(os.projectdir(), "src/game/server/util.cpp"),
		path.join(os.projectdir(), "src/game/server/util_shared.cpp"),
		path.join(os.projectdir(), "src/game/server/vehicle.cpp"),
		path.join(os.projectdir(), "src/game/server/voice_gamemgr.cpp"),
		path.join(os.projectdir(), "src/game/server/weapons.cpp"),
		path.join(os.projectdir(), "src/game/server/world.cpp"),
		path.join(os.projectdir(), "src/game/server/xen.cpp"),
		path.join(os.projectdir(), "src/game/server/zombie.cpp")
	)

	add_includedirs(
		path.join(os.projectdir(), "src/game/server"),
		path.join(os.projectdir(), "src/game/shared"),
		path.join(os.projectdir(), "src/public"),
		path.join(os.projectdir(), "src/common"),
		path.join(os.projectdir(), "src/engine"),
		path.join(os.projectdir(), "src/pm_shared"),
		path.join(os.projectdir(), "external/semver.c/include"),
		path.join(os.projectdir(), "build/generated/include")
	)

	add_packages("source_sdk", { configs = { libs = false, steam = not no_steam } })

	add_defines(
		"CLIENT_WEAPONS",
		"SERVER_DLL",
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
	add_cxxflags("-include", path.join(os.projectdir(), "src/game/server/pch.h"), { force = true })
	add_deps("server_common", { links = false })
	add_deps("server_amxx_order", { links = false, linkdirs = false, inherit = false })
	add_deps("semver")
	before_build(function (target)
		write_version(os, io)
	end)
	after_build(function (target)
		if is_plat("linux") then
			os.vrunv("patchelf", { "--remove-rpath", target:targetfile() })
		end
		if get_config("bhl_generate_amxx_offsets") then
			os.execv("xmake", { "amxx-offsets" }, { curdir = os.projectdir() })
		end
		if get_config("bhl_auto_deploy") then
			os.execv("xmake", { "deploy-server" }, { curdir = os.projectdir() })
		end
	end)
	add_syslinks("dl", "pthread")
target_end()
