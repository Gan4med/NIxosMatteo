{ config, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "matteo";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Berlin";

  i18n.defaultLocale = "de_DE.UTF-8";

    i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  services.xserver.enable = true;

  services.displayManager.ly.enable = true;
  services.displayManager.defaultSession = "niri";
  programs.niri.enable = true;
  programs.dms-shell.enable = true;


  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
  };

  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    NIXOS_OZONE_WL = "1";
  };
 
  services.xserver.videoDrivers = [ "nvidia" ];

  environment.sessionVariables = {
  XKB_DEFAULT_LAYOUT = "de";
  };

  console.keyMap = "de";

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #media-session.enable = true;
  };

  users.users."matteo" = {
    isNormalUser = true;
    description = "matteo";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    ];
  };

  programs.firefox.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    alacritty
    foot
    grim
    python3
    python313Packages.pip
    slurp
    wl-clipboard
    brightnessctl
    fuzzel
    xwayland-satellite
    neovim
    wget
    spotify
    fastfetch
    discord
    adwaita-icon-theme
    peaclock
    unimatrix
    cavasik
    nautilus
    brave
    git
    vscodium
    nitch
    mapscii
    trippy
    btop
    lavat
  ];

  fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
	nerd-fonts.noto
  ];

  xdg.portal = {
    enable = true;
    wlr.enable = true; 
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  system.stateVersion = "26.05";
}
