
{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Madrid";
  i18n.defaultLocale = "en_US.UTF-8";

  # X11 (dwm)
  services.xserver = {
    enable = true;

    windowManager.dwm = {
    enable = true;
    package = pkgs.dwm;
  };
};

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # User
  users.users.nixos = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "nixos";
  };

  environment.systemPackages = with pkgs; [
    neovim
    git
    curl
    dwm
    gh
    xclip
    wget
    st
    btop
    alacritty
    dmenu
    xsetroot
    xrandr
    xinit
    xterm
    firefox
  ];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "27.05";
}
