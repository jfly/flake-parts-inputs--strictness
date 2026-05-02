{
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {

      imports = [
        inputs.flake-parts.flakeModules.partitions
      ];

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];

      partitionedAttrs = {
        formatter = "dev";
        checks = "dev";
      };
      partitions.dev = {
        extraInputsFlake = ./dev;
        module = {
          perSystem =
            { system, pkgs, ... }:
            {
              formatter = builtins.trace "Evaluating formatter.${system}" pkgs.nixfmt-tree;
              checks.example =
                builtins.trace "Evaluating checks.example" pkgs.runCommand "success" { }
                  "touch $out";
            };
        };
      };

      perSystem =
        { pkgs, ... }:
        {
          packages.default = pkgs.hello;
        };
    };
}
