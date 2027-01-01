# CLAUDE.md

NixOS flake for one ThinkPad T480. See `README.md` for structure and the
update routine.

- Run `nix flake check` and `nix fmt` before proposing a commit.
- Never change `system.stateVersion` or `home.stateVersion`, even on upgrades.
- Build to test, but leave `sudo nixos-rebuild switch` to the user:
  `nix build --no-link .#nixosConfigurations.thinkpad.config.system.build.toplevel`
- Before an upgrade that changes the `actual-server` version, remind the user
  to stop the service and back up `/var/lib/private/actual`.
- `git add` new files before building; flakes ignore untracked files.
