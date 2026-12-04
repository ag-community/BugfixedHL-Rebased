-- Bugfixed and Improved Half-Life Release
set_project("BugfixedHL")

set_languages("c++17", "c17")
set_policy("check.auto_ignore_flags", false)

BHL_REPO_VERSION_MAJOR = 1
BHL_REPO_VERSION_MINOR = 14
BHL_REPO_VERSION_PATCH = 0
BHL_REPO_VERSION_TAG = "dev"

-- Build options
option("bhl_auto_deploy", { default = false, description = "Deploy after building using PublishPath files" })
option("bhl_use_updater", { default = true, description = "Enable update checker and downloader" })
option("bhl_no_steam_api", { default = false, description = "Disable Steam API" })
option("bhl_generate_amxx_offsets", { default = false, description = "Generate AMXX offsets after building the server" })

-- Warning level
option("bhl_build_tests", { default = true, description = "Build and enable tests" })
option("bhl_warnings_as_errors", { default = false, description = "Treat warnings as errors" })

-- Sanitizers
option("bhl_sanitize_address", { default = false, description = "Enable AddressSanitizer" })
option("bhl_sanitize_undefined", { default = false, description = "Enable UndefinedBehaviorSanitizer" })
option("bhl_sanitize_memory", { default = false, description = "Enable MemorySanitizer" })

-- Additional compiler options
option("bhl_lto", { default = false, description = "Enable Link-Time Optimizations (LTO)" })
option("bhl_static_libcpp", { default = false, description = "Link statically with libstdc++" })
option("bhl_force_colored_output", { default = false, description = "Always produce ANSI-colored output" })

add_repositories("bugfixedhl-repo xmake")

add_requires("metamod")
add_requires("source_sdk")
if is_plat("windows") then
	add_requires("pcre 8.45")
	add_requires("libzip 1.12.1")
	add_requires("curl 8.21.0")
	add_requires("nlohmann_json 3.12.0")
end

includes("xmake/flags.lua")
includes("xmake/version.lua")
includes("xmake/external.lua")
includes("xmake/install.lua")
includes("xmake/tasks.lua")

includes("xmake/targets/server.lua")
includes("xmake/targets/bugfixedapi_amxx.lua")
includes("xmake/targets/client.lua")
if get_config("bhl_build_tests") then
	includes("xmake/tests.lua")
end
