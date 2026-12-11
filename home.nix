{config, pkgs, inputs, ...}:

{
  programs.neovim.enable = true;

  programs.ssh = {
    enable = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ls = "eza --icons";
      ll = "eza -la";
      ".." = "cd ..";
      "..." = "cd ../..";
      g = "git";
      gst = "git status";
      gp = "git push";
      gl = "git pull";
      gc = "git commit";
      gco = "git checkout";
      gcb = "git checkout -b";
      gd = "git diff";
      glog = "git log --oneline --graph -10";
    };

    history = {
      append = true;
      size = 100000;
      ignoreAllDups = true;
    };

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "fzf" "zoxide" ];
      theme = "essembeh";
    };

    initContent = ''
      # Nix-shell indicator in prompt
      if [[ -n "$IN_NIX_SHELL" || "$PATH" == /nix/store/* ]]; then
        PROMPT="%{$fg[yellow]%}[nix-shell]%{$reset_color%} $PROMPT"
      fi
    '';
  };

  home = {
    packages = with pkgs; [
      brave
      ripgrep
      fd
      fzf
      zoxide
      direnv
      eza
      vscode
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
