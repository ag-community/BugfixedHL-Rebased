local write_version = bhl_write_appversion
local use_updater = get_config("bhl_use_updater")
local no_steam = get_config("bhl_no_steam_api")

target("client_common")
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
		path.join(os.projectdir(), "src/game/client"),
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
		"CLIENT_DLL",
		"CLIENT_WEAPONS",
		"HAS_STD_FILESYSTEM=1",
		"USE_UPDATER=" .. (use_updater and "1" or "0"),
		"VERSION_SAFE_STEAM_API_INTERFACES",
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

target("client")
	set_kind("shared")
	set_basename("client")
	-- Remove "lib" prefix
	set_prefixname("")

	add_files(
		path.join(os.projectdir(), "src/game/client/GameStudioModelRenderer.cpp"),
		path.join(os.projectdir(), "src/game/client/StudioModelRenderer.cpp"),
		path.join(os.projectdir(), "src/game/client/bhlcfg.cpp"),
		path.join(os.projectdir(), "src/game/client/cdll_int.cpp"),
		path.join(os.projectdir(), "src/game/client/cl_util.cpp"),
		path.join(os.projectdir(), "src/game/client/cl_voice_status.cpp"),
		path.join(os.projectdir(), "src/game/client/client_steam_context.cpp"),
		path.join(os.projectdir(), "src/game/client/client_vgui.cpp"),
		path.join(os.projectdir(), "src/game/client/com_weapons.cpp"),
		path.join(os.projectdir(), "src/game/client/console.cpp"),
		path.join(os.projectdir(), "src/game/client/demo.cpp"),
		path.join(os.projectdir(), "src/game/client/engfuncs.cpp"),
		path.join(os.projectdir(), "src/game/client/engine_patches.cpp"),
		path.join(os.projectdir(), "src/game/client/engine_patches_linux.cpp"),
		path.join(os.projectdir(), "src/game/client/entity.cpp"),
		path.join(os.projectdir(), "src/game/client/ev_common.cpp"),
		path.join(os.projectdir(), "src/game/client/ev_hldm.cpp"),
		path.join(os.projectdir(), "src/game/client/events.cpp"),
		path.join(os.projectdir(), "src/game/client/fog.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/gameui_test_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/gameui_viewport.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/adv_options_dialog.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/color_picker.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/colorpicker/bar_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/colorpicker/picker_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/colorpicker/sel_circle_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/colorpicker/texture_manager.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/cvar_check_button.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/cvar_color.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/cvar_combo_box.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/cvar_slider.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/cvar_text_entry.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_about.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_chat.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_crosshair.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_general.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_hud.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_hud_colors.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_hud_root.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_models.cpp"),
		path.join(os.projectdir(), "src/game/client/gameui/options/options_scoreboard.cpp"),
		path.join(os.projectdir(), "src/game/client/hl/hl_baseentity.cpp"),
		path.join(os.projectdir(), "src/game/client/hl/hl_events.cpp"),
		path.join(os.projectdir(), "src/game/client/hl/hl_objects.cpp"),
		path.join(os.projectdir(), "src/game/client/hl/hl_weapons.cpp"),
		path.join(os.projectdir(), "src/game/client/hud.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_countdown.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_ctf.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_global.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_location.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_longjump.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_nextmap.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_playerid.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_settings.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_sudden_death.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_timeout.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ag/ag_vote.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ammo.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ammo_secondary.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/ammohistory.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/base.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/battery.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/chat.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/crosshair.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/death_notice.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/death_notice_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/flashlight.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/geiger.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/health.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/jumpspeed.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/menu.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/message.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/scores.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/spectator.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/speedometer.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/status_icons.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/statusbar.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/strafeguide.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/text_message.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/timer.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/train.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/voice_status.cpp"),
		path.join(os.projectdir(), "src/game/client/hud/voice_status_self.cpp"),
		path.join(os.projectdir(), "src/game/client/hud_msg.cpp"),
		path.join(os.projectdir(), "src/game/client/hud_redraw.cpp"),
		path.join(os.projectdir(), "src/game/client/hud_renderer.cpp"),
		path.join(os.projectdir(), "src/game/client/hud_update.cpp"),
		path.join(os.projectdir(), "src/game/client/in_camera.cpp"),
		path.join(os.projectdir(), "src/game/client/input.cpp"),
		path.join(os.projectdir(), "src/game/client/inputw32.cpp"),
		path.join(os.projectdir(), "src/game/client/interpolation.cpp"),
		path.join(os.projectdir(), "src/game/client/net_linux.cpp"),
		path.join(os.projectdir(), "src/game/client/opengl.cpp"),
		path.join(os.projectdir(), "src/game/client/player_info.cpp"),
		path.join(os.projectdir(), "src/game/client/rainbow.cpp"),
		path.join(os.projectdir(), "src/game/client/results.cpp"),
		path.join(os.projectdir(), "src/game/client/sdl_rt.cpp"),
		path.join(os.projectdir(), "src/game/client/studio_util.cpp"),
		path.join(os.projectdir(), "src/game/client/svc_messages.cpp"),
		path.join(os.projectdir(), "src/game/client/tri.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/avatar_image.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/client_motd.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/client_viewport.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/command_menu.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/crosshair_image.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/hud_ammo.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/hud_ammo_secondary.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/hud_battery.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/hud_health.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/score_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/spectator_panel.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/team_menu.cpp"),
		path.join(os.projectdir(), "src/game/client/vgui/tga_image.cpp"),
		path.join(os.projectdir(), "src/game/client/view.cpp"),
		path.join(os.projectdir(), "src/game/client/voice_banmgr.cpp"),
		path.join(os.projectdir(), "src/game/server/crossbow.cpp"),
		path.join(os.projectdir(), "src/game/server/crowbar.cpp"),
		path.join(os.projectdir(), "src/game/server/egon.cpp"),
		path.join(os.projectdir(), "src/game/server/gauss.cpp"),
		path.join(os.projectdir(), "src/game/server/handgrenade.cpp"),
		path.join(os.projectdir(), "src/game/server/hornetgun.cpp"),
		path.join(os.projectdir(), "src/game/server/mp5.cpp"),
		path.join(os.projectdir(), "src/game/server/python.cpp"),
		path.join(os.projectdir(), "src/game/server/rpg.cpp"),
		path.join(os.projectdir(), "src/game/server/satchel.cpp"),
		path.join(os.projectdir(), "src/game/server/shotgun.cpp"),
		path.join(os.projectdir(), "src/game/server/squeakgrenade.cpp"),
		path.join(os.projectdir(), "src/game/server/tripmine.cpp"),
		path.join(os.projectdir(), "src/game/server/util_shared.cpp"),
		path.join(os.projectdir(), "src/game/server/wpn_shared/hl_wpn_glock.cpp")
	)

	if use_updater then
		add_files(
			path.join(os.projectdir(), "src/game/client/updater/http_client.cpp"),
			path.join(os.projectdir(), "src/game/client/updater/update_checker.cpp"),
			path.join(os.projectdir(), "src/game/client/updater/update_dialogs.cpp"),
			path.join(os.projectdir(), "src/game/client/updater/update_installer.cpp"),
			path.join(os.projectdir(), "src/game/client/updater/update_installer_linux.cpp")
		)
	end

	add_includedirs(
		path.join(os.projectdir(), "src/game/client"),
		path.join(os.projectdir(), "src/game/server"),
		path.join(os.projectdir(), "src/game/shared"),
		path.join(os.projectdir(), "src/public"),
		path.join(os.projectdir(), "src/common"),
		path.join(os.projectdir(), "src/engine"),
		path.join(os.projectdir(), "src/pm_shared"),
		path.join(os.projectdir(), "external/SDL2/include"),
		path.join(os.projectdir(), "external/glad/include"),
		path.join(os.projectdir(), "external/semver.c/include"),
		path.join(os.projectdir(), "build/generated/include")
	)

	add_packages("source_sdk", { configs = { libs = false, steam = not no_steam } })
	-- Link with dependencies
	add_links("tier0", "vstdlib")
	if not no_steam then
		add_links("steam_api")
	end
	add_shflags("-Wl,--start-group", "-lvgui_controls", "-ltier2", "-ltier1", "-Wl,--end-group")
	if is_plat("windows") then
		add_packages("pcre")
		if use_updater then
			add_packages("libzip")
			add_packages("curl")
		end
		add_packages("nlohmann_json")
	else
		for prefix in (os.getenv("BHL_DEPS_PREFIX") or ""):gmatch("[^:]+") do
			local include_dir = path.join(prefix, "include")
			local link_dir = path.join(prefix, "lib")
			if os.isdir(include_dir) then
				add_includedirs(include_dir)
			end
			if os.isdir(link_dir) then
				add_linkdirs(link_dir)
			end
		end
		if os.isdir("/usr/include") then
			add_includedirs("/usr/include")
		end
		if os.isdir("/usr/lib/i386-linux-gnu") then
			add_linkdirs("/usr/lib/i386-linux-gnu")
		end
		add_links("pcre")
		if use_updater then
			add_links("zip", "curl")
		end
	end

	if no_steam then
		add_defines("NO_STEAM")
	end

	add_defines(
		"CLIENT_DLL",
		"CLIENT_WEAPONS",
		"HAS_STD_FILESYSTEM=1",
		"USE_UPDATER=" .. (use_updater and "1" or "0"),
		"VERSION_SAFE_STEAM_API_INTERFACES",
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

	add_cxxflags("-include", path.join(os.projectdir(), "src/game/client/pch.h"), { force = true })
	add_deps("client_common", { links = false })
	add_deps("glad", "semver")
	bhl_common_flags()
	before_build(function (target)
		write_version(os, io)
	end)
	after_build(function (target)
		if is_plat("linux") then
			os.vrunv("patchelf", { "--remove-rpath", target:targetfile() })
		end
		if get_config("bhl_auto_deploy") then
			os.execv("xmake", { "deploy-client" }, { curdir = os.projectdir() })
		end
	end)
	-- Only link with SDL2 on Linux. Windows will conditionally link in runtime.
	add_shflags(path.join(os.projectdir(), "lib/public/libSDL2-2.0.so.0"))
	add_syslinks("dl", "pthread")
target_end()
