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
| **Terminal** | Ghostty, tmux, JetBrainsMono Nerd Font |
| **Packages** | See `home.nix` |
| **Services** | Actual Budget on port 8000 (firewall closed), data in `/var/lib/actual` |
| **Maintenance** | Weekly garbage collection, store optimisation, fwupd |
| **Fonts** | nerd-fonts.jetbrains-mono, noto-fonts-color-emoji |
| **Thermal** | throttled (auto fan/CPU management) |
| **Binary caches** | nixos.org, nix-community, numtide |
| **Secrets** | SSH agent (gnome-keyring) |

## Rebuild

```bash
sudo nixos-rebuild switch --flake .#nixos
```

## Update Flake Inputs

Monthly, committing `flake.lock` on its own:

```bash
nix flake update
nix flake check
sudo nixos-rebuild switch --flake .#nixos
```

NixOS 26.11 is supported until 2027-06-30. For each new release (May and
November), bump the `nixpkgs` and `home-manager` URLs in `flake.nix` together,
read the release notes, and leave `stateVersion` alone.

Firmware: `fwupdmgr refresh && fwupdmgr update`.

## Dotfiles

Add dotfiles to `home.nix` via `home.file`:

```nix
home.file = {
  ".gitconfig".source = ./gitconfig;
  ".config/nvim".source = ./nvim;
};
```

## Notes

- stateVersion: 26.05 (the release first installed; do not bump on upgrades)
- Login shell: zsh (set in configuration.nix)
- No SOPS / YubiKey / SSH server — single laptop

## Sources

- [fox/nixos-config](https://git.planet-express.in/fox/nixos-config) — I gave this as a reference to Pi.
