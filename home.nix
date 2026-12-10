{config, pkgs, inputs, ...}:

{ 
  programs.neovim.enable = true;

  home = {
    packages = with pkgs; [
      brave
    ] ++ [
      inputs.pi.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    username = "gokulnath";
    homeDirectory = "/home/gokulnath";

    stateVersion = "24.11";
  };
}
