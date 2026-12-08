{
  description = "NixOS: MangoWM + Noctalia + SDDM";

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    #mangowm.url = "github:mangowm/mango";

    luciole.url = "github:noctalia-dev/luciole";

    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };
  };

outputs = { self, nixpkgs, nixpkgs-unstable, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in {
      nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs pkgs-unstable; };

        modules = [
          {
            nixpkgs.hostPlatform = system;
          }

          ./hosts/desktop
        ];
      };
    };
 
}

