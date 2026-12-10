# /etc/nixos/flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Not in nixpkgs. Deliberately no `follows`, so it keeps its own nixpkgs.
    pi.url = "github:earendil-works/pi/stable";
  };
  
  outputs = inputs@{ self, nixpkgs, home-manager, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [ 
        ./configuration.nix
	home-manager.nixosModules.default
	{
	  home-manager = {
	    useGlobalPkgs = true;
	    useUserPackages = true;
	    extraSpecialArgs = { inherit inputs; };
	    users.gokulnath = ./home.nix;
	    };
	}
	{
	  nix = {
	    settings.experimental-features = [ "nix-command" "flakes" ];
	  };
	}
      ];
    };
  };
}
