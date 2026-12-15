{ lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command" 
    "flakes"
  ];

  imports = [
    ./hardware-configuration.nix
  ];

  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.lanzaboote = {
     enable = true;
     pkiBundle = "/var/lib/sbctl";

     configurationLimit = 4;

     measuredBoot = {
       enable = true;
       pcrs = [ 0 4 7 ];

       autoCryptenroll = {
         enable = true;
         device = "/dev/disk/by-uuid/e7576090-f2b4-4fdb-84b9-3659ba0ce4ed";
         autoReboot = false;
       };
     };
  };
  boot.initrd.systemd.tpm2.enable = true;

  boot.kernelParams = [
    "quiet"
    "splash"
    "rd.udev.log_level=3"
    "rd.systemd.show_status=auto"
  ];

  services.onedrive.enable = true;

  boot.consoleLogLevel = 3;

  boot.plymouth = {
    enable = true;
    theme = "bgrt";
  };

  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;
  security.pam.services.login.fprintAuth = false;

   # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  time.timeZone = "Europe/Lisbon";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pt_PT.UTF-8";
    LC_IDENTIFICATION = "pt_PT.UTF-8";
    LC_MEASUREMENT = "pt_PT.UTF-8";
    LC_MESSAGES = "en_US.UTF-8";
    LC_MONETARY = "pt_PT.UTF-8";
    LC_NAME = "pt_PT.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "pt_PT.UTF-8";
    LC_TELEPHONE = "pt_PT.UTF-8";
    LC_TIME = "pt_PT.UTF-8";
  };

  console = {
     font = "Lat2-Terminus16";
     useXkbConfig = true; 
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.blueman.enable = true;

  services.printing.enable = true;

  programs.zsh.enable = true;

  users.users.ruioliveira = {
     description = "Rui Oliveira";
     isNormalUser = true;
     extraGroups = [ "wheel" "networkmanager" ];
     initialPassword = "password";
     shell = pkgs.zsh;
  };


  # Use Wayland by default
  services.displayManager.defaultSession = "plasma";
  hardware.graphics.enable = true;
  services.xserver.enable = false;

  services.xserver.xkb = {
    layout = "pt";
  };

  networking.hostName = "ruioliveira-thinkpad";

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    kmahjongg
    kmines
    konversation
    discover
    kmail
    ksudoku
    ktorrent
    konsole
  ];

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    GSK_RENDERER = "ngl";
    GDK_BACKEND = "wayland,x11,*";
  };

  environment.systemPackages = with pkgs; [
    kdePackages.dolphin
    kdePackages.konsole
    kdePackages.ark
    vim
    sbctl
    networkmanager-openvpn
    openvpn
    direnv
    nix-direnv
  ];

  # Fingerprint reader
  services.fprintd = {
    enable = true;
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-goodix-550a;
    };
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  networking.networkmanager.enable = true;
  networking.networkmanager.plugins = with pkgs; [
    networkmanager-openvpn
  ];
  networking.firewall.enable = true;

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  programs.ssh = {
    startAgent = true;
    enableAskPassword = true;
    askPassword = "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";
  };

  home-manager.backupFileExtension = "backup";

  environment.sessionVariables.SSH_ASKPASS_REQUIRE = "prefer";

  security.pam.services = {
    sddm.kwallet.enable = true;
    sudo.fprintAuth = true;
    polkit-1.fprintAuth = true;
  };

  system.stateVersion = "26.11";
}
