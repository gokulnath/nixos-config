# NixOS Configuration

Personal NixOS flake for ThinkPad T480.

## Hardware

- **ThinkPad T480** (Kaby Lake, Intel graphics)
- `nixos-hardware` module for trackpoint, thermal, CPU/SSD optimizations
- `throttled` service for intelligent thermal management

## Structure

```
.
├── flake.nix                 # Flake inputs + outputs
├── configuration.nix         # System-level config
├── hardware-configuration.nix  # Generated hardware config
└── home.nix                  # Home Manager user config
```

## Key Features

| Area | Tools |
|------|-------|
| **Shell** | Zsh + Oh My Zsh (git, fzf, zoxide plugins), essembeh theme |
| **Terminal** | GNOME Terminal, JetBrainsMono Nerd Font |
| **Packages** | neovim, brave, ripgrep, fd, fzf, zoxide, direnv, eza, vscode |
| **Fonts** | nerd-fonts.jetbrains-mono, noto-fonts-color-emoji |
| **Thermal** | throttled (auto fan/CPU management) |
| **Binary caches** | nixos.org, nix-community, numtide |
| **Secrets** | SSH agent (gnome-keyring) |

## Rebuild

```bash
sudo nixos-rebuild switch --flake .#nixos
```

## Update Flake Inputs

```bash
nix flake update
sudo nixos-rebuild switch --flake .#nixos
```

## Dotfiles

Add dotfiles to `home.nix` via `home.file`:

```nix
home.file = {
  ".gitconfig".source = ./gitconfig;
  ".config/nvim".source = ./nvim;
};
```

## Notes

- stateVersion: 26.05 (matches nixpkgs)
- Login shell: zsh (set in configuration.nix)
- No SOPS / YubiKey / SSH server — single laptop, client-only

## Sources

- [fox/nixos-config](https://git.planet-express.in/fox/nixos-config) — the Zsh / Oh My Zsh setup in `home.nix` is adapted from its `hosts/beta/zsh.nix`.
