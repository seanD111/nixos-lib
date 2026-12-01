{ inputs, lib, ... }:
{
  imports = [
    inputs.srvos.nixosModules.server
    ./..
    ./documentation.nix
    ./networking.nix
    ./openssh.nix
  ];

  time.timeZone = lib.mkForce "UTC";

  # Servers don't need a pinned nixpkgs in the system registry/NIX_PATH.
  nixpkgs = {
    flake = {
      setFlakeRegistry = false;
      setNixPath = false;
    };
    # restic only needs S3/SFTP here; drop its optional rclone backend.
    overlays = [
      (final: prev: {
        restic = prev.restic.override { rclone = prev.emptyDirectory; };
      })
    ];
  };

  # Keep nixos-rebuild, but skip installer-only tooling.
  system.tools = {
    nixos-generate-config.enable = false;
    nixos-install.enable = false;
    nixos-enter.enable = false;
    nixos-build-vms.enable = false;
  };
}
