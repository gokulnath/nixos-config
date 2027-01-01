# CLAUDE.md

NixOS flake for one ThinkPad T480. See `README.md` for structure and the
update routine.

- Run `nix flake check` and `nix fmt` before proposing a commit.
- Never change `system.stateVersion` or `home.stateVersion`, even on upgrades.
- Don't build the system. The user builds and runs
  `sudo nixos-rebuild switch` themselves.
- Before an upgrade that changes the `actual-server` version, remind the user
  to stop the service and back up `/var/lib/private/actual`.
- `git add` new files before checking; flakes ignore untracked files.
