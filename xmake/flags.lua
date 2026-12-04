function bhl_common_flags()
	local warnings_as_errors = get_config("bhl_warnings_as_errors")

	if is_plat("windows") then
		if warnings_as_errors then
			add_cxflags("/WX")
		end
	else
		-- Linker options
		-- From the Github 2013 Makefile, match the settings for Unix environments.
		-- - Enable PIC
		-- - OLD: Force 387 for FP math so the precision between win32 and linux and osx match
		-- - Use SSE2 for FP math so Source SDK mathlib compiles correctly
		-- - Trigger an error if any code tries to use an implicit return type
		-- - Default visibility is hidden unless explicitly altered with __attribute__( visibility() )
		add_cxflags("-fPIC", "-msse2", "-mfpmath=sse", "-fvisibility=hidden")

		-- Additional compiler options
		-- Warning level
		add_cxflags("-Wno-write-strings", "-Wno-unknown-pragmas", "-Wno-endif-labels")
		add_cxflags("-Wno-switch", "-Wno-unused-variable", "-Wno-unused-function", "-Wno-unused-value")
		add_cxflags("-Wno-pointer-arith", "-Wno-delete-non-virtual-dtor", "-Wno-invalid-offsetof", "-Wno-conversion-null")
		add_cxflags("-Wno-format-truncation", "-Wno-unused-but-set-variable")
		if warnings_as_errors then
			add_cxflags("-Werror")
		end

        -- Sanitizers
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
		if #sanitizers > 0 then
			local flags = "-fsanitize=" .. table.concat(sanitizers, ",")
			add_cxflags(flags)
			add_shflags(flags)
		end

		-- Link-Time Optimizations
		if get_config("bhl_lto") then
			add_cxflags("-flto")
			add_shflags("-flto")
		end

		-- Static link with libstdc++
		if get_config("bhl_static_libcpp") then
			add_shflags("-static-libstdc++")
		end

		-- Colored output
		if get_config("bhl_force_colored_output") then
			add_cxflags("-fdiagnostics-color=always")
		end
	end

end
