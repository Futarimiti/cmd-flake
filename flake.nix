{
  description = "cmd.exe, now on UNIX";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
    cmd = {
      url = "github:ChenPi11/cmd";
      flake = false;
    };
  };

  outputs =
    { flake-parts, cmd, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      perSystem =
        { pkgs, ... }:
        {
          packages.default = pkgs.callPackage ./cmd.nix {
            version = "0.1.0";
            src = cmd;
          };
        };
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
    };

  nixConfig = {
    extra-substituters = [ "https://futarimiti.cachix.org" ];
    extra-trusted-public-keys = [
      "futarimiti.cachix.org-1:IGMsvnbRz4LniUy06SNfCVJfLxt6rV3c33//Fb75/2g=c"
    ];
  };
}
