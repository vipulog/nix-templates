{
  description = "vipulog's flake templates.";

  outputs = inputs @ {flake-parts, ...}: (
    flake-parts.lib.mkFlake {inherit inputs;} (
      inputs.import-tree.matchNot "/(dev|templates/.+)/.*" ./flake-parts
    )
  );

  inputs = {
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    import-tree.url = "github:denful/import-tree";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };
}
