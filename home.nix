{config, pkgs, inputs, ...}:

{ 
  programs.neovim.enable = true;

  home = {
    packages = with pkgs; [
      brave
      ripgrep
      fd
      fzf
      zoxide
      direnv
    ] ++ [
      inputs.pi.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    # Dotfiles from ./home/
    file = {
      ".bashrc".source = ./home/bashrc;
    };

    username = "gokulnath";
    homeDirectory = "/home/gokulnath";

    stateVersion = "26.05";
  };
}
