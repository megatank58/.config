{ config, pkgs, inputs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        windows."windows" = {
          title = "Windows";
          efiDeviceHandle = "HD0b";
        };
      };
      efi.canTouchEfiVariables = true;
    };
    initrd.systemd.network.wait-online.enable = false;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      python315 = pkgs.python315.override {
        packageOverrides = self: super: {
          mypy = super.mypy.overridePythonAttrs (oldAttrs: {
            doCheck = false;
          });
          charset-normalizer = super.charset-normalizer.overridePythonAttrs (oldAttrs: {
            doCheck = false;
          });
        };
      };
    };
  };

  networking = {
    hostName = "nixos";
    nameservers = [ "1.1.1.1" ];
    networkmanager.enable = true;
    nftables.enable = true;
    firewall = {
      enable = true;
      trustedInterfaces = [ config.services.tailscale.interfaceName ];
      allowedUDPPorts = [ config.services.tailscale.port ];
      checkReversePath = "loose";
      extraInputRules = ''
        iifname "lo" accept
      '';
    };
  };

  time.timeZone = "Asia/Kolkata";

  i18n = {
    defaultLocale = "en_IN";
    extraLocaleSettings = {
      LC_ADDRESS = "en_IN";
      LC_IDENTIFICATION = "en_IN";
      LC_MEASUREMENT = "en_IN";
      LC_MONETARY = "en_IN";
      LC_NAME = "en_IN";
      LC_NUMERIC = "en_IN";
      LC_PAPER = "en_IN";
      LC_TELEPHONE = "en_IN";
      LC_TIME = "en_IN";
    };
  };

  console.colors = [
    "1d1b20"
    "e07b92"
    "b5cf74"
    "e8c074"
    "7ab3e6"
    "c98bb9"
    "7ec4cf"
    "dfd2c3"
    "5e5463"
    "ed95a9"
    "c9de92"
    "f2d394"
    "98c6f0"
    "dba3cc"
    "9dd6df"
    "f3e7d8"
  ];

  hardware = {
    graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
      ];
    };
    nvidia.open = true;
    bluetooth = {
      enable = true;
      powerOnBoot = false;
      settings.General = {
        Enable = "Source,Sink,Media,Socket";
        Experimental = true;
      };
    };
  };

  users = {
    defaultUserShell = pkgs.nushell;
    users."megatank58" = {
      isNormalUser = true;
      description = "megatank58";
      extraGroups = [ "networkmanager" "wheel" "dialout" "vboxusers" ];
      packages = with pkgs; [];
    };
    extraGroups.vboxusers.members = [ "user-with-access-to-virtualbox" ];
  };

  security = {
    polkit.enable = true;
    pam.services.swaylock = {};
  };

  services = {
    displayManager.ly = {
      enable = true;
      x11Support = false;
      settings = {
        full_color = true;
        bg = "0x001D1B20";
        fg = "0x00F3E7D8";
        border_fg = "0x01E8C074";
        error_bg = "0x001D1B20";
        error_fg = "0x01E07B92";
        blank_box = true;
        hide_borders = false;
        clock = "%d %B, %A  %H:%M";
        asterisk = "*";
        clear_password = true;
        save = true;
        load = true;
        default_input = "password";
        animation = "none";
      };
    };

    xserver = {
      videoDrivers = [ "nvidia" ];
      xkb = {
        layout = "us";
        variant = "";
      };
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
      socketActivation = true;
    };

    gnome.gnome-keyring.enable = true;
    blueman.enable = true;
    cloudflare-warp.enable = true;
    tailscale.enable = true;
    resolved.enable = true;

    udev.extraRules = ''
      SUBSYSTEM=="usb", ATTR{idVendor}=="048d", ATTR{idProduct}=="c993", MODE="0666"
    '';
  };

  programs = {
    sway = {
      enable = true;
      package = pkgs.swayfx;
      wrapperFeatures.gtk = true;
    };

    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        dbus
        fontconfig
        freetype
        gdk-pixbuf
        glib
        gst_all_1.gst-plugins-base
        gst_all_1.gstreamer
        gtk3
        libGL
        libusb1
        libxcb
        libxkbcommon
        wayland
        xorg.libX11
        xorg.libXcursor
        xorg.libXi
        xorg.libXrandr
      ];
    };

    _1password.enable = true;
    _1password-gui = {
      enable = true;
      polkitPolicyOwners = [ "megatank58" ];
    };

    tmux = {
      enable = true;
      extraConfig = ''
        ...
        set -g status-right '#[fg=black,bg=color15] #{cpu_percentage}  %H:%M '
        run-shell ${pkgs.tmuxPlugins.cpu}/share/tmux-plugins/cpu/cpu.tmux
      '';
    };
  };

  virtualisation.virtualbox.host.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
  ];

  environment = {
    localBinInPath = true;
    variables.EDITOR = "hx";
    sessionVariables = {
      SWAY_UNSUPPORTED_GPU = "true";
      LIBVA_DRIVER_NAME = "iHD";
    };
    systemPackages = with pkgs; [
      helix
      cloudflare-warp
      (python315.withPackages (ps: with ps; [
        requests
        pip
      ]))
    ];
  };

  systemd = {
    services.tailscaled.serviceConfig.Environment = [
      "TS_DEBUG_FIREWALL_MODE=nftables"
    ];
    network.wait-online.enable = false;
  };

  system.stateVersion = "26.05";
}
