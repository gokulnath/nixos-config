{
  config,
  pkgs,
  inputs,
  ...
}:

let
  pkgs-unstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimdiffAlias = true;

    initLua = ''
      -- Basic settings
      vim.opt.number = true
      vim.opt.relativenumber = true
      vim.opt.expandtab = true
      vim.opt.shiftwidth = 2
      vim.opt.tabstop = 2
      vim.opt.softtabstop = 2
      vim.opt.smartindent = true
      vim.opt.termguicolors = true
      vim.opt.undofile = true
      vim.opt.signcolumn = "yes"
      vim.opt.updatetime = 250
      vim.opt.timeoutlen = 400
      vim.opt.mouse = "a"
      vim.opt.clipboard = "unnamedplus"
      vim.opt.completeopt = { "menu", "menuone", "noselect" }
      vim.opt.wildmode = { "longest", "list" }
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
      vim.opt.incsearch = true
      vim.opt.hlsearch = true

      -- Saner window splits
      vim.keymap.set("n", "<C-w>s", ":below split<CR>")
      vim.keymap.set("n", "<C-w>v", ":vsplit<CR>")

      -- Move between windows without prefix
      vim.keymap.set("n", "<C-h>", "<C-w>h")
      vim.keymap.set("n", "<C-j>", "<C-w>j")
      vim.keymap.set("n", "<C-k>", "<C-w>k")
      vim.keymap.set("n", "<C-l>", "<C-w>l")

      -- Esc clears search highlight
      vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

      -- Keep selection when indenting
      vim.keymap.set("v", "<", "<gv")
      vim.keymap.set("v", ">", ">gv")
    '';
  };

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

  programs.tmux = {
    enable = true;
    prefix = "`";
    extraConfig = ''
      # Splits
      bind | split-window -h
      bind - split-window -v

      # Pane navigation (vim-style)
      bind h resize-pane -L 5
      bind j resize-pane -D 5
      bind k resize-pane -U 5
      bind l resize-pane -R 5
      bind Tab select-pane -t:.+

      # Window navigation
      bind " " next-window
      bind p previous-window

      # Reload config
      bind r source-file ~/.config/tmux/tmux.conf \; display "Reloaded!"

      # Terminal & clipboard
      set -g extended-keys on
      set -g extended-keys-format csi-u
      if-shell 'infocmp tmux-256color >/dev/null 2>&1' \
        'set -g default-terminal "tmux-256color"' \
        'set -g default-terminal "screen-256color"'
      set -s set-clipboard on

      # Quiet (no bells/activity)
      set -g visual-activity off
      set -g visual-bell off
      set -g bell-action none

      # Status bar (minimal)
      set -g status-position bottom
      set -g status-interval 5
      set -g status-left '#h '
      set -g status-right '%Y-%m-%d %H:%M '
    '';
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      ls = "eza --icons=always";
      ll = "ls -la"; # goes through the ls alias, so it inherits --icons
      ".." = "cd ..";
      "..." = "cd ../..";
      g = "git";
      vim = "nvim";
    };

    history = {
      append = true;
      size = 100000;
      ignoreAllDups = true;
    };

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "fzf"
        "zoxide"
      ];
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
    packages =
      with pkgs;
      [
        brave
        ripgrep
        jq
        gh
        fd
        fzf
        zoxide
        eza
        vscode
        joplin-desktop
        typst
        anki
        signal-desktop
        telegram-desktop
        nixfmt-tree
        btop
        python3
      ]
      ++ [
        inputs.pi.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs-unstable.claude-code
        # FHS variant, so the Claude Code binary the app downloads can run.
        inputs.claude-desktop.packages.${pkgs.stdenv.hostPlatform.system}.claude-desktop-fhs
      ];

    username = "gokulnath";
    homeDirectory = "/home/gokulnath";

    stateVersion = "26.05";
  };
}
