{
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-a.url = "path:../flake-a";
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem =
        { system, ... }:
        {
          packages.default = inputs.flake-a.packages.${system}.default;
        };
    };
}
