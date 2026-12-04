{
  perSystem =
    { pkgs, pkgsUnstable, releasePkgs, ... }:
    let
      # nixpkgs 22.11 matches the Ubuntu 22.04 CI image: GCC 11 and glibc 2.35.
      lib32 = releasePkgs.pkgsi686Linux;

      dependencyPrefix = pkgs.lib.concatStringsSep ":" [
        "${lib32.pcre.dev}"
        "${lib32.pcre.out}"
        "${lib32.libzip.dev}"
        "${lib32.libzip.out}"
        "${lib32.curl.dev}"
        "${lib32.curl.out}"
        "${lib32.nlohmann_json.out}"
      ];

      runtimeLibs = pkgs.lib.concatStringsSep ":" [
        "${lib32.glibc.out}/lib"
        "${lib32.gcc.cc.lib}/lib"
        "${lib32.pcre.out}/lib"
        "${lib32.libzip.out}/lib"
        "${lib32.curl.out}/lib"
      ];
    in
    {
      devShells.default = releasePkgs.mkShell {
        packages = [
          pkgsUnstable.xmake
          pkgs.git
          pkgs.just
          pkgs.python3
          pkgs.pkg-config
          pkgs.gnumake
          pkgs.unzip
          pkgs.patchelf
          pkgs.clang-tools
          pkgs.nixfmt-rfc-style
          pkgs.actionlint
          lib32.gcc
        ];

        shellHook = ''
          # xmake doesn't search nix's 32-bit dependencies by default.
          export BHL_DEPS_PREFIX="${dependencyPrefix}''${BHL_DEPS_PREFIX:+:$BHL_DEPS_PREFIX}"

          # Tests have no RPATH, so they need the 32-bit runtime libraries.
          export LD_LIBRARY_PATH="${runtimeLibs}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"

          echo "BugfixedHL-Rebased - 32-bit x86 dev shell (glibc 2.35)"
          just --list
        '';
      };
    };
}
