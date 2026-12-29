{ config, pkgs, ... }:

{
  imports = [ /etc/nixos/orbstack-defaults.nix ];

  environment.systemPackages = with pkgs; [
    ghostty.terminfo
    helix
    nushell
    nixfmt
    fastfetch
    fail2ban
  ];

  programs.git = {
    enable = true;
    config = {
      user = {
        name = "d3ller";
        email = "corentin.nelhomme@gmail.com";
        signingKey = "~/.ssh/github.pub";
      };
      gpg.format = "ssh";
      commit.gpgSign = true;
      tag.gpgSign = true;
      alias = {
        ci = "commit";
        sw = "switch";
        ph = "push";
        pu = "pull";
        cl = "clone";
      };
      init.defaultBranch = "main";
      core.editor = "hx";
    };
  };

  environment.variables = {
    EDITOR = "hx";
  };

  environment.sessionVariables = {
    NIXOS_CONFIG = "/home/corentin/molly-labs/nix/configuration.nix";
  };

  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch";
    conf = "hx $NIXOS_CONFIG";
  };

  # For Orbstack
  systemd.suppressedSystemUnits = [ "sys-kernel-debug.mount" ];
}
