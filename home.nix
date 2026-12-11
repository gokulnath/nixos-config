{config, pkgs, inputs, ...}:

{
  programs.neovim.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user.name = "Gokulnath";
      user.email = "gokulnathonline@gmail.com";
      core = {
        editor = "nvim";
        autocrlf = false;
      };
      alias = {
        lg = "log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit";
        lg1 = "log --graph --abbrev-commit --decorate --date=relative --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' --all";
        co = "checkout";
        br = "branch";
        ci = "commit";
        st = "status";
        pushf = "push --force-with-lease";
      };
      init.defaultBranch = "main";
      pull.rebase = true;
      fetch.prune = true;
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
  };

  programs.ghostty = {
    enable = true;
    settings = {
      "font-family" = "JetBrainsMono Nerd Font";
      "font-size" = 12;
      "background-opacity" = 0.95;
      "window-decoration" = "client";
      "copy-on-select" = "clipboard";
      "mouse-hide-while-typing" = true;
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ls = "eza --icons";
      ll = "ls -la"; # goes through the ls alias, so it inherits --icons
      ".." = "cd ..";
      "..." = "cd ../..";
      g = "git";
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

    username = "gokulnath";
    homeDirectory = "/home/gokulnath";

    stateVersion = "26.05";
  };
}
