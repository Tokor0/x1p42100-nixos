{ ... }:
{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        helix
        git
        impala
      ];
      networking = {
        wireless.iwd.enable = true;
        networkmanager = {
          enable = true;
          wifi.backend = "iwd";
          plugins = [ ];
        };
      };
      system.stateVersion = "26.05";
      nix.settings = {
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        # Kernel builds pushed by .github/workflows/kernel.yml.
        extra-substituters = [ "https://tokoro.cachix.org" ];
        extra-trusted-public-keys = [
          "tokoro.cachix.org-1:ELJbO4Qp3QtnUmo2TcIKf3bhkF4vzy5OXl2vCOkUK2k="
        ];
      };
    };
}
