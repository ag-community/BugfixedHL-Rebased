-- Translates git describe into more semver friendly format
-- Copyright (C) EzicMan 2023
-- Distributed under WTFPL license

local function trim(value)
	return (value or ""):gsub("%s+$", "")
end

local function git_output(os, args)
	local output = os.iorunv("git", args, { try = true })
	return output and trim(output) or nil
end

local dirty_warned = false

local function compute_version(os)
	local branch = git_output(os, { "rev-parse", "--abbrev-ref", "HEAD" })
	local hash = git_output(os, { "rev-parse", "--short", "HEAD" })
	if not branch or not hash then
		local suffix = BHL_REPO_VERSION_TAG == "" and "" or ("-" .. BHL_REPO_VERSION_TAG)
		return string.format("%d.%d.%d%s+no-git", BHL_REPO_VERSION_MAJOR, BHL_REPO_VERSION_MINOR, BHL_REPO_VERSION_PATCH, suffix),
			BHL_REPO_VERSION_MAJOR, BHL_REPO_VERSION_MINOR, BHL_REPO_VERSION_PATCH, 0
	end

	branch = branch:gsub("/", "-")

	local tag = "v0.0.0"
	local skip = 0
	local found_tag = false
	local described = git_output(os, { "describe", "--tags", "--long", "--always" })
	if described then
		local described_tag, described_skip = described:match("^(.*)%-([0-9]+)%-g.+$")
		if described_tag then
			tag = described_tag
			skip = tonumber(described_skip) or 0
			found_tag = true
		end
	end
	if not found_tag then
		skip = tonumber(git_output(os, { "rev-list", "--count", "HEAD" }) or "0") or 0
	end

	local major, minor, patch, rest = tag:match("^v(%d+)%.(%d+)%.(%d+)(.*)$")
	if not major then
		major, minor, patch, rest = 0, 0, 0, ""
	else
		major, minor, patch = tonumber(major), tonumber(minor), tonumber(patch)
	end

	local version
	if skip > 0 then
		minor = minor + 1
		patch = 0
		local next_tag = string.format("v%d.%d.0%s", major, minor, rest)
		local delimiter = rest == "" and "-" or "."
		version = string.format("%s%sdev.%d+%s.%s", next_tag, delimiter, skip, branch, hash)
	else
		version = string.format("%s+%s.%s", tag, branch, hash)
	end

	local dirty = git_output(os, { "diff-index", "--name-only", "HEAD", "--" })
	if dirty and dirty ~= "" then
		if not dirty_warned then
			print("Git working tree is dirty!")
			dirty_warned = true
		end
		version = version .. ".m"
	end

	version = version:gsub("^v", "")
	return version, major, minor, patch, skip
end

function bhl_write_appversion(os, io)
	local projectdir = os.projectdir()
	local generated = os.projectdir() .. "/build/generated/include"
	os.mkdir(projectdir .. "/build")
	os.mkdir(projectdir .. "/build/generated")
	os.mkdir(generated)

	local version, major, minor, patch, skip = compute_version(os)

	local header = string.format([[
#ifndef __APPVERSION_H__
#define __APPVERSION_H__

#define APP_VERSION "%s"

// For client.rc
#define APP_VERSION_C %d,%d,%d,%d
#define APP_VERSION_FLAGS 0x0L

#endif
]], version, major, minor, patch, skip)

	io.writefile(generated .. "/appversion.h", header)
	io.writefile(projectdir .. "/build/version.txt", version)
end
