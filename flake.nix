{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs =
    { nixpkgs, ... }:
    {
      hydraJobs.hello =
        let
          pkgs = import nixpkgs {
            system = "x86_64-linux";
            config.contentAddressedByDefault = true;
          };
        in
        pkgs.hello;

    };
}
