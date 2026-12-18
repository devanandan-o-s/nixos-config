{
  description = "NixOS: MangoWM + Noctalia + SDDM";

#  nixConfig = {
#    extra-substituters = [ "https://noctalia.cachix.org" ];
#    extra-trusted-public-keys = [
#      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
#    ];
#  };

  inputs = {
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    mangowm = {
     url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
   };

    #luciole.url = "github:noctalia-dev/luciole";

    #noctalia = {
    #  url = "github:noctalia-dev/noctalia/cachix";
    #};
  };

outputs = { self, nixpkgs, ... }@inputs:
  let
    system = "x86_64-linux";
  in {
    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };

      modules = [
        {
          nixpkgs.hostPlatform = system;
        }

        ./hosts/desktop
      ];
    };
  };
}
