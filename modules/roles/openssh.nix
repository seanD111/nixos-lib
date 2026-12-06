{ lib, ... }:
{
  programs.ssh.extraConfig = ''
    Host *
      IdentitiesOnly yes
  '';

  services.openssh = {
    enable = lib.mkDefault true;
    hostKeys = [
      {
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
    ];
    startWhenNeeded = lib.mkDefault false;
    openFirewall = lib.mkDefault false;
    settings = {
      HostKeyAlgorithms = lib.mkDefault "ssh-mldsa44-ed25519,ssh-ed25519";
      KexAlgorithms = lib.mkDefault [
        "mlkem768x25519-sha256"
        "sntrup761x25519-sha512"
        "sntrup761x25519-sha512@openssh.com"
      ];
      PermitRootLogin = lib.mkDefault "no";
      PasswordAuthentication = lib.mkDefault false;
      KbdInteractiveAuthentication = lib.mkDefault false;
    };
  };
}
