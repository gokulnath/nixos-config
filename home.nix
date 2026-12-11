{config, pkgs, inputs, ...}:

{
  programs.neovim.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ls = "eza --icons";
      ll = "ls -la";
      .. = "cd ..";
      ... = "cd ../..";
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
      # Vi mode with fast Esc
      set -o vi
      KEYTIMEOUT=1

      # Fix Esc+/ for history search in vi mode
      vi-search-fix() {
        zle vi-cmd-mode
        zle .vi-history-search-backward
      }
      autoload vi-search-fix
      zle -N vi-search-fix
      bindkey -M viins '\e/' vi-search-fix

      # Nix-shell indicator in prompt
      if [[ -n "$IN_NIX_SHELL" || "$PATH" == /nix/store/* ]]; then
        PROMPT="%{$fg[yellow]%}[nix-shell]%{$reset_color%} $PROMPT"
      fi
    '';
  };

  # Set zsh as default shell
  users.users.gokulnath.shell = pkgs.zsh;

  home = {
    packages = with pkgs; [
      brave
      ripgrep
      fd
      fzf
      zoxide
      direnv
      eza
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
