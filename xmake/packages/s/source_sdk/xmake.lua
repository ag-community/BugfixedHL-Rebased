package("source_sdk")
	set_kind("library")
	set_description("Half-Life 1 Source SDK headers and engine libraries")
	set_urls("https://github.com/tmp64/hl1_source_sdk/archive/11f26656677c881c7c630d03957900e7701da62e.tar.gz")
	add_versions("11f2665", "822d0f6fdd112fabac3257a67d2e23d4d9ba3a655e13fd248fa4f775341f2f0b")

	add_configs("libs", { description = "Link the source_sdk libraries", default = false, type = "boolean" })
	add_configs("min_steam_api", { description = "Use the minimal Steam API library on Windows", default = true, type = "boolean" })
	add_configs("steam", { description = "Enable Steam API", default = true, type = "boolean" })

	local tier1_sources = {
		"tier1/KeyValues.cpp",
		"tier1/NetAdr.cpp",
		"tier1/bitbuf.cpp",
		"tier1/byteswap.cpp",
		"tier1/characterset.cpp",
		"tier1/checksum_crc.cpp",
		"tier1/checksum_md5.cpp",
		"tier1/checksum_sha1.cpp",
		"tier1/datamanager.cpp",
		"tier1/diff.cpp",
		"tier1/generichash.cpp",
		"tier1/interface.cpp",
		"tier1/kvpacker.cpp",
		"tier1/mempool.cpp",
		"tier1/memstack.cpp",
		"tier1/newbitbuf.cpp",
		"tier1/pathmatch.cpp",
		"tier1/processor_detect_linux.cpp",
		"tier1/qsort_s.cpp",
		"tier1/rangecheckedvar.cpp",
		"tier1/reliabletimer.cpp",
		"tier1/sparsematrix.cpp",
		"tier1/splitstring.cpp",
		"tier1/stringpool.cpp",
		"tier1/strtools.cpp",
		"tier1/strtools_unicode.cpp",
		"tier1/tier1.cpp",
		"tier1/tokenreader.cpp",
		"tier1/uniqueid.cpp",
		"tier1/utlbinaryblock.cpp",
		"tier1/utlbuffer.cpp",
		"tier1/utlbufferutil.cpp",
		"tier1/utlstring.cpp",
		"tier1/utlsymbol.cpp",
	}

	local tier2_sources = {
		"tier2/KeyValuesCompat.cpp",
		"tier2/steam_api.cpp",
		"tier2/tier2.cpp",
	}

	on_load(function (package)
		package:add("includedirs", "include/common")
		package:add("includedirs", "include/public")
		package:add("includedirs", "include/public/tier0")
		package:add("includedirs", "include/public/tier1")
		package:add("linkdirs", "lib")
		if package:config("libs") then
			package:add("links", "vgui_controls", "tier2", "tier1", "tier0", "vstdlib")
			if package:config("steam") then
				if is_plat("windows") then
					package:add("links", package:config("min_steam_api") and "steam_api_min" or "steam_api")
				else
					package:add("links", "steam_api")
				end
			end
		end
	end)

	on_install(function (package)
		local inc = package:installdir("include")
		os.mkdir(inc)
		os.cp("common", inc)
		os.cp("public", inc)

		local lib = package:installdir("lib")
		os.mkdir(lib)
		for _, file in ipairs(os.files("lib/public/*")) do
			os.cp(file, lib)
		end

		local includes = {
			path.absolute("common"),
			path.absolute("public"),
			path.absolute("public/tier0"),
			path.absolute("public/tier1"),
		}

	local vgui_sources = {
		"public/filesystem_helpers.cpp",
		"public/vgui_controls/vgui_controls.cpp",
		"vgui2/src/vgui_key_translation.cpp",
		"vgui2/vgui_controls/AnalogBar.cpp",
		"vgui2/vgui_controls/AnimatingImagePanel.cpp",
		"vgui2/vgui_controls/AnimationController.cpp",
		"vgui2/vgui_controls/BitmapImagePanel.cpp",
		"vgui2/vgui_controls/BuildFactoryHelper.cpp",
		"vgui2/vgui_controls/BuildGroup.cpp",
		"vgui2/vgui_controls/BuildModeDialog.cpp",
		"vgui2/vgui_controls/Button.cpp",
		"vgui2/vgui_controls/CheckButton.cpp",
		"vgui2/vgui_controls/CheckButtonList.cpp",
		"vgui2/vgui_controls/ComboBox.cpp",
		"vgui2/vgui_controls/ControllerMap.cpp",
		"vgui2/vgui_controls/controls.cpp",
		"vgui2/vgui_controls/DirectorySelectDialog.cpp",
		"vgui2/vgui_controls/Divider.cpp",
		"vgui2/vgui_controls/EditablePanel.cpp",
		"vgui2/vgui_controls/ExpandButton.cpp",
		"vgui2/vgui_controls/FileOpenDialog.cpp",
		"vgui2/vgui_controls/FocusNavGroup.cpp",
		"vgui2/vgui_controls/Frame.cpp",
		"vgui2/vgui_controls/GraphPanel.cpp",
		"vgui2/vgui_controls/HTML.cpp",
		"vgui2/vgui_controls/Image.cpp",
		"vgui2/vgui_controls/ImageList.cpp",
		"vgui2/vgui_controls/ImagePanel.cpp",
		"vgui2/vgui_controls/InputDialog.cpp",
		"vgui2/vgui_controls/KeyBindingHelpDialog.cpp",
		"vgui2/vgui_controls/KeyBoardEditorDialog.cpp",
		"vgui2/vgui_controls/KeyRepeat.cpp",
		"vgui2/vgui_controls/Label.cpp",
		"vgui2/vgui_controls/ListPanel.cpp",
		"vgui2/vgui_controls/ListViewPanel.cpp",
		"vgui2/vgui_controls/Menu.cpp",
		"vgui2/vgui_controls/MenuBar.cpp",
		"vgui2/vgui_controls/MenuButton.cpp",
		"vgui2/vgui_controls/MenuItem.cpp",
		"vgui2/vgui_controls/MessageBox.cpp",
		"vgui2/vgui_controls/MessageDialog.cpp",
		"vgui2/vgui_controls/Panel.cpp",
		"vgui2/vgui_controls/PanelListPanel.cpp",
		"vgui2/vgui_controls/ProgressBar.cpp",
		"vgui2/vgui_controls/ProgressBox.cpp",
		"vgui2/vgui_controls/PropertyDialog.cpp",
		"vgui2/vgui_controls/PropertyPage.cpp",
		"vgui2/vgui_controls/PropertySheet.cpp",
		"vgui2/vgui_controls/QueryBox.cpp",
		"vgui2/vgui_controls/RadioButton.cpp",
		"vgui2/vgui_controls/RichText.cpp",
		"vgui2/vgui_controls/savedocumentquery.cpp",
		"vgui2/vgui_controls/ScrollableEditablePanel.cpp",
		"vgui2/vgui_controls/ScrollBar.cpp",
		"vgui2/vgui_controls/ScrollBarSlider.cpp",
		"vgui2/vgui_controls/SectionedListPanel.cpp",
		"vgui2/vgui_controls/Slider.cpp",
		"vgui2/vgui_controls/Splitter.cpp",
		"vgui2/vgui_controls/TextEntry.cpp",
		"vgui2/vgui_controls/TextImage.cpp",
		"vgui2/vgui_controls/ToggleButton.cpp",
		"vgui2/vgui_controls/Tooltip.cpp",
		"vgui2/vgui_controls/ToolWindow.cpp",
		"vgui2/vgui_controls/TreeView.cpp",
		"vgui2/vgui_controls/TreeViewListControl.cpp",
		"vgui2/vgui_controls/URLLabel.cpp",
		"vgui2/vgui_controls/WizardPanel.cpp",
		"vgui2/vgui_controls/WizardSubPanel.cpp",
	}
		local function as_list(value)
		if type(value) == "table" then
			return value
		end
		return value and { value } or {}
	end
		local function add_flags(args, flags)
		for _, flag in ipairs(as_list(flags)) do
			table.insert(args, flag)
		end
	end

		local function compile_archive(package, name, sources, defines, includes, extra_flags)
			if not package:config("steam") then
				defines = table.join(defines, { "NO_STEAM" })
			end
			local cxx = package:build_getenv("cxx")
			local ar = package:build_getenv("ar")
			local objdir = path.join(package:builddir(), name)
			os.mkdir(objdir)

			local build_flags = {}
			add_flags(build_flags, package:build_getenv("cxflags"))
			add_flags(build_flags, package:build_getenv("cxxflags"))
			local has_optimization = false
			for _, flag in ipairs(build_flags) do
				if flag:match("^%-O") then
					has_optimization = true
				end
			end

			local warning_flags = {
				"-Wno-write-strings", "-Wno-unknown-pragmas", "-Wno-endif-labels",
				"-Wno-switch", "-Wno-unused-variable", "-Wno-unused-function", "-Wno-unused-value",
				"-Wno-pointer-arith", "-Wno-delete-non-virtual-dtor", "-Wno-invalid-offsetof", "-Wno-conversion-null",
				"-Wno-format-truncation", "-Wno-unused-but-set-variable",
			}
			local sanitizers = {}
			if get_config("bhl_sanitize_address") then
				table.insert(sanitizers, "address")
			end
			if get_config("bhl_sanitize_undefined") then
				table.insert(sanitizers, "undefined")
			end
			if get_config("bhl_sanitize_memory") then
				table.insert(sanitizers, "memory")
			end

			local objects = {}
			for index, source in ipairs(sources) do
				local object = path.join(objdir, ("%03d_%s.o"):format(index, path.basename(source)))
				local args = { "-c", source, "-o", object, "-fPIC", "-std=c++17", "-fvisibility=hidden", "-msse2", "-mfpmath=sse" }
				if is_plat("linux") then
					table.insert(args, "-m32")
				end
				if not has_optimization then
					table.insert(args, "-O2")
				end
				add_flags(args, build_flags)
				add_flags(args, warning_flags)
				if get_config("bhl_warnings_as_errors") then
					table.insert(args, "-Werror")
				end
				if #sanitizers > 0 then
					table.insert(args, "-fsanitize=" .. table.concat(sanitizers, ","))
				end
				if get_config("bhl_lto") then
					table.insert(args, "-flto")
				end
				add_flags(args, extra_flags)
				for _, define in ipairs(defines) do
					table.insert(args, "-D" .. define)
				end
				for _, include in ipairs(includes) do
					table.insert(args, "-I" .. include)
				end
				os.vrunv(cxx, args)
				table.insert(objects, object)
			end

			local archive = path.join(package:installdir("lib"), "lib" .. name .. ".a")
			table.insert(objects, 1, archive)
			table.insert(objects, 1, "rcs")
			os.vrunv(ar, objects)
			local ranlib = package:build_getenv("ranlib")
			if ranlib then
				os.vrunv(ranlib, { archive })
			end
		end

		local tier1_defines = {
			"GNUC", "LINUX", "POSIX", "_LINUX", "MATHLIB_HEADER_ONLY",
			"NO_MALLOC_OVERRIDE", "TIER1_STATIC_LIB", "HAS_STD_FILESYSTEM=1",
			"_DLL_EXT=.so", 'SOURCE_SDK_GFX_PATH="ui/gfx/vgui"',
		}
		local tier2_defines = {
			"GNUC", "LINUX", "POSIX", "_LINUX", "MATHLIB_HEADER_ONLY",
			"NO_MALLOC_OVERRIDE", "HAS_STD_FILESYSTEM=1",
			"_DLL_EXT=.so", 'SOURCE_SDK_GFX_PATH="ui/gfx/vgui"',
		}

		if is_plat("linux") then
			compile_archive(package, "tier1", tier1_sources, tier1_defines, includes)
			compile_archive(package, "tier2", tier2_sources, tier2_defines, includes)
			local vgui_defines = {
				"GNUC", "LINUX", "POSIX", "_LINUX", "MATHLIB_HEADER_ONLY",
				"NO_MALLOC_OVERRIDE", "HAS_STD_FILESYSTEM=1",
				"_DLL_EXT=.so", 'SOURCE_SDK_GFX_PATH="ui/gfx/vgui"',
			}
			local vgui_pch = path.join(os.scriptdir(), "vgui_pch.h")
			compile_archive(package, "vgui_controls", vgui_sources, vgui_defines, includes, { "-include", vgui_pch })
		end
	end)
package_end()
