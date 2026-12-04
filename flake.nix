{
  description = "BugfixedHL-Rebased - 32-bit Half-Life client/server mod (x86-linux)";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
    nixpkgs-release.url = "github:nixos/nixpkgs/nixos-22.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      imports = [ ./nix/shells.nix ];

      perSystem =
        { system, ... }:
        {
          _module.args.pkgs = import inputs.nixpkgs { inherit system; };
          _module.args.releasePkgs = import inputs.nixpkgs-release { inherit system; };
          _module.args.pkgsUnstable = import inputs.nixpkgs-unstable { inherit system; };
        };
    };
}
