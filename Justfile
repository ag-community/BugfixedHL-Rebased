# List available recipes
default:
	@just --list

# Configure the build (debug | release | releasedbg)
configure mode="releasedbg":
	xmake f -y -a x86 -m "{{mode}}" -c

# Build the client, server and AMXX module
build mode="releasedbg": (configure mode)
	xmake -y

# Build and run the tests
test mode="releasedbg": (build mode)
	xmake run test_server
	xmake run test_client

# Install the client into a staging directory
install-client dir mode="releasedbg": (build mode)
	xmake install-client -o {{dir}}

# Install the server into a staging directory
install-server dir mode="releasedbg": (build mode)
	xmake install-server -o {{dir}}

# Generate AMXX offsets
offsets mode="releasedbg": (build mode)
	xmake amxx-offsets

# Remove build outputs
clean:
	rm -rf build .xmake
