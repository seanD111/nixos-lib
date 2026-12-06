{ inputs, lib, ... }:
{
  imports = [ inputs.srvos.nixosModules.mixins-nginx ];

  services.nginx.recommendedUwsgiSettings = true;
  services.nginx.sslProtocols = lib.mkDefault "TLSv1.3";

  # nothing sets  security.acme.email  — add it before any vhost requests its first cert
  security.acme.acceptTerms = true;
  security.acme.defaults.keyType = lib.mkDefault "ec384";
}
