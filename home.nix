{ config, pkgs, inputs, ... }:

{
  home.username = "matteo";
  home.homeDirectory = "/home/matteo";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
  
  home.activation.dmsSetup = config.lib.dag.entryAfter ["writeBoundary"] ''
  $DRY_RUN_CMD ${pkgs.dms-shell}/bin/dms setup
  '';
  
  programs.bash = {
    enable = true;

    shellAliases = {
      ll = "ls -la";
      rs = "sudo nixos-rebuild switch --flake /home/matteo/nixos#matteo";
      update = "nix flake update --flake /home/matteo/nixos && sudo nixos-rebuild switch --flake /home/matteo/nixos#matteo";
    };

    bashrcExtra = ''
      PS1='\[\e[38;2;210;185;140m\]\w\[\e[0m\]\n\[\e[38;2;160;100;200m\]❯\[\e[0m\]'
    '';
  };
}
