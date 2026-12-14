{inputs, ...}: {
  imports = [(inputs.treefmt-nix + "/flake-module.nix")];

  perSystem = {
    treefmt = {
      programs = {
        alejandra.enable = true;
        deadnix.enable = true;
      };
    };
  };
}
