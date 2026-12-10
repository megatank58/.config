{ config, pkgs, inputs, lib, ... }:

{
  home.username = "megatank58";
  home.homeDirectory = "/home/megatank58";

  nixpkgs.config.allowUnfree = true;

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
    _1password-cli
    _1password-gui
    acpi
    arduino-cli
    arduino-ide
    bluetui
    brightnessctl
    fastfetch
    feishin
    grim
    htop
    inputs.swayalt.packages.${pkgs.stdenv.hostPlatform.system}.default
    kdePackages.dolphin
    kdePackages.ark
    kdePackages.gwenview
    kdePackages.breeze
    kdePackages.breeze-icons
    kdePackages.qtsvg
    kdePackages.qqc2-breeze-style
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.kio-fuse
    kdePackages.kdegraphics-thumbnailers
    kdePackages.ffmpegthumbs
    inputs.zen-browser.packages.${stdenv.hostPlatform.system}.default
    jq
    lm_sensors
    nnn
    qbittorrent
    serpl
    swayfx
    unzip
    waybar
    wl-clipboard
    wmenu
    zathura
    zoxide
  ];

  home.file = {
    ".config/sway/config".text = ''
      set $mod Mod4
      set $left h
      set $down j
      set $up k
      set $right l
      set $term alacritty
      set $menu fuzzel
      set $browser zen

      font pango:JetBrainsMono Nerd Font SemiBold 9
      default_border normal 0
      default_floating_border normal 0
      title_align left
      titlebar_padding 10 3
      titlebar_border_thickness 0
      titlebar_separator disable

      gaps inner 5
      gaps outer 2

      client.focused          #2c272e   #2c272e   #e8c074   #7ab3e6   #2c272e
      client.focused_inactive #232026   #232026   #9e938a   #232026   #232026
      client.unfocused        #1d1b20   #1d1b20   #736a65   #1d1b20   #1d1b20
      client.urgent           #3d2229   #3d2229   #e07b92   #e07b92   #3d2229

      output * bg /home/megatank58/Wallpapers/wallpaper.jpeg fill

      input type:touchpad {
        dwt enabled
        tap enabled
        natural_scroll disabled
        middle_emulation enabled
      }

      seat seat0 xcursor_theme Bibata-Modern-Classic 24

      bindsym $mod+Return exec $term
      bindsym $mod+Shift+q kill
      bindsym $mod+d exec $menu
      bindsym $mod+z exec $browser
      bindsym $mod+t border toggle

      bindsym $mod+Shift+r reload
      bindsym $mod+Shift+e exec swaynag -t warning -m 'You pressed the exit shortcut. Do you really want to exit sway? This will end your Wayland session.' -B 'Yes, exit sway' 'swaymsg exit'
      bindsym $mod+$left focus left
      bindsym $mod+$down focus down
      bindsym $mod+$up focus up
      bindsym $mod+$right focus right
      bindsym $mod+Left focus left
      bindsym $mod+Down focus down
      bindsym $mod+Up focus up
      bindsym $mod+Right focus right

      bindsym $mod+Shift+$left move left
      bindsym $mod+Shift+$down move down
      bindsym $mod+Shift+$up move up
      bindsym $mod+Shift+$right move right
      bindsym $mod+Shift+Left move left
      bindsym $mod+Shift+Down move down
      bindsym $mod+Shift+Up move up
      bindsym $mod+Shift+Right move right

      bindsym $mod+1 workspace number 1
      bindsym $mod+2 workspace number 2
      bindsym $mod+3 workspace number 3
      bindsym $mod+4 workspace number 4
      bindsym $mod+5 workspace number 5
      bindsym $mod+6 workspace number 6
      bindsym $mod+7 workspace number 7
      bindsym $mod+8 workspace number 8
      bindsym $mod+9 workspace number 9
      bindsym $mod+Shift+1 move container to workspace number 1
      bindsym $mod+Shift+2 move container to workspace number 2
      bindsym $mod+Shift+3 move container to workspace number 3
      bindsym $mod+Shift+4 move container to workspace number 4
      bindsym $mod+Shift+5 move container to workspace number 5
      bindsym $mod+Shift+6 move container to workspace number 6
      bindsym $mod+Shift+7 move container to workspace number 7
      bindsym $mod+Shift+8 move container to workspace number 8
      bindsym $mod+Shift+9 move container to workspace number 9
      bindsym $mod+b splith
      bindsym $mod+v splitv

      bindsym $mod+s layout stacking
      bindsym $mod+w layout tabbed
      bindsym $mod+e layout toggle split

      bindsym $mod+f fullscreen
      bindsym $mod+a focus parent
      bindsym $mod+Shift+minus move scratchpad
      bindsym $mod+minus scratchpad show

      bindsym $mod+r mode "resize"

      mode "resize" {
        bindsym $left  resize shrink width 10px
        bindsym $down  resize grow height 10px
        bindsym $up    resize shrink height 10px
        bindsym $right resize grow width 10px

        bindsym Return mode "default"
        bindsym Escape mode "default"
      }

      bindsym --locked XF86AudioMute exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
      bindsym --locked XF86AudioLowerVolume exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
      bindsym --locked XF86AudioRaiseVolume exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+
      bindsym --locked XF86AudioMicMute exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
      bindsym --locked XF86MonBrightnessDown exec brightnessctl set 5%-
      bindsym --locked XF86MonBrightnessUp exec brightnessctl set 5%+

      bindsym $mod+Print exec grim - | wl-copy
      bindsym $mod+space exec legion-kb-rgb set -e Static -c 255,195,55,255,120,185,255,195,55,255,120,185 -b High
      bindsym $mod+Shift+space exec pkill legion-kb-rgb && legion-kb-rgb list

      corner_radius 0

      blur enable
      blur_xray disable
      blur_passes 2
      blur_radius 6
      blur_noise 0.015
      blur_saturation 1.1

      shadows enable
      shadows_on_csd enable
      shadow_blur_radius 2
      shadow_offset 4 4
      shadow_color #e8c074aa
      shadow_inactive_color #0e0c10cc

      default_dim_inactive 0.12
      dim_inactive_colors.unfocused #1a171dFF

      set $opacity 0.92
      for_window [app_id=".*"] opacity $opacity
      for_window [class=".*"] opacity $opacity

      for_window [app_id="(?i)alacritty"] opacity 1.0

      layer_effects "waybar" {
        blur enable;
        blur_ignore_transparent enable;
        shadows enable;
      }

      layer_effects "launcher" {
        blur enable;
        shadows enable;
      }

      layer_effects "notifications" {
        blur enable;
        shadows enable;
      }

      layer_effects "logout_dialog" {
        blur enable;
      }

      bar {
        swaybar_command waybar
      }

      exec python3 ~/wifi.py
      exec legion-kb-rgb set -e Static -c 255,195,55,255,120,185,255,195,55,255,120,185 -b High
      exec dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=sway
      exec swayalt

      include ~/.config/sway/conf.d/*
      include /etc/sway/config.d/*
    '';

    ".config/swaynag/config".text = ''
      font=JetBrainsMono Nerd Font SemiBold 10
      edge=top
      layer=overlay

      [warning]
      background=1d1b20e6
      border=e8c074
      border-bottom=e8c074
      border-bottom-size=2
      button-background=2c272e
      button-border-size=1
      text=f3e7d8
      button-text=e8c074
      message-padding=10
      button-padding=6
    '';

    ".config/waybar/config.jsonc" = {
      text = ''
        {
          "layer": "top",
          "position": "top",
          "height": 28,
          "spacing": 0,
          "margin-top": 0,
          "margin-bottom": 0,
          "margin-left": 0,
          "margin-right": 0,
          "modules-left": [
            "sway/workspaces"
          ],
          "modules-center": [
            "clock"
          ],
          "modules-right": [
            "memory",
            "cpu",
            "battery",
            "backlight",
            "pulseaudio",
            "network",
            "custom/powermenu"
          ],
          "sway/workspaces": {
            "disable-scroll": false,
            "all-outputs": true,
            "format": "{icon}",
            "format-focused": "{icon}",
            "format-icons": {
              "1": "1",
              "2": "2",
              "3": "3",
              "4": "4",
              "5": "5",
              "6": "6",
              "7": "7",
              "8": "8",
              "9": "9",
              "focused": "<span foreground='#e8c074'></span>",
              "urgent": "!"
            },
            "persistent_workspaces": {
              "1": "1",
              "2": "2",
              "3": "3",
              "4": "4",
              "5": "5",
              "6": "6",
              "7": "7",
              "8": "8",
              "9": "9"
            },
            "sort-by": "number",
            "on-scroll-up": "swaymsg workspace prev_on_output",
            "on-scroll-down": "swaymsg workspace next_on_output"
          },
          "memory": {
            "interval": 2,
            "format": " <span foreground='#f3e7d8'>{used}G</span>",
            "tooltip": true,
            "tooltip-format": "{used}GB / {total}GB"
          },
          "cpu": {
            "interval": 2,
            "format": " <span foreground='#f3e7d8'>{usage}%</span>",
            "tooltip": true,
            "tooltip-format": "Load: {load_avg1}\nUsage: {usage}%"
          },
          "pulseaudio": {
            "format": "{icon} <span foreground='#f3e7d8'>{volume}%</span>",
            "format-muted": "󰖁",
            "on-click": "pavucontrol",
            "scroll-step": 5,
            "max-volume": 100,
            "format-icons": {
              "headphones": "",
              "default": [
                "",
                "",
                "\u2009"
              ]
            }
          },
          "clock": {
            "timezone": "Asia/Kolkata",
            "locale": "en_IN.UTF-8",
            "tooltip-format": "<big>{:L%A, %d %B %Y}</big>\n<tt><small>{calendar}</small></tt>",
            "format": "<span foreground='#f3e7d8'>{:L%d %B, %A %H:%M}</span>"
          },
          "battery": {
            "bat": "BAT1",
            "adapter": "ACAD",
            "full-at": 98,
            "low-threshold": 10,
            "interval": 5,
            "format": "{icon} <span foreground='#f3e7d8'>{capacity}%</span>",
            "format-charging": " <span foreground='#b5cf74'>{capacity}%</span>",
            "format-icons": [
              "",
              "",
              "",
              "",
              ""
            ],
            "tooltip": false
          },
          "backlight": {
            "device": "amdgpu_bl2",
            "format": "{icon} <span foreground='#f3e7d8'>{percent}%</span>",
            "format-icons": [
              "",
              ""
            ],
            "on-scroll-up": "brightnessctl s +5%",
            "on-scroll-down": "brightnessctl s 5%-",
            "tooltip": false
          },
          "network": {
            "interface": "wlp8s0",
            "format-wifi": " ",
            "format-disconnected": "<span foreground='#e07b92'>󰖪</span>",
            "tooltip": false,
            "on-click": "alacritty -e nmcli"
          },
          "custom/powermenu": {
            "format": " ",
            "on-click": "wlogout",
            "tooltip": false
          }
        }
      '';
    };

    ".config/waybar/style.css" = {
      text = ''
        * {
            font-family: "JetBrainsMono Nerd Font", "Material Design Icons", "unifont", sans-serif;
            font-size: 12.5px;
            font-weight: 600;
            border: none;
            border-radius: 0;
            min-height: 0;
        }

        window#waybar {
            background: rgba(29, 27, 32, 0.84);
            color: #f3e7d8;
            border-bottom: 1px solid rgba(232, 192, 116, 0.35);
        }

        #workspaces {
            padding: 0;
        }

        #workspaces button {
            background: transparent;
            color: #9e938a;
            padding: 0 9px;
            margin: 0;
            border-radius: 0;
            border-bottom: 2px solid transparent;
            box-shadow: none;
            transition: background 0.14s ease, color 0.14s ease;
            min-width: 0;
        }

        #workspaces button.focused {
            background: rgba(232, 192, 116, 0.14);
            color: #f3e7d8;
            border-bottom: 2px solid #e8c074;
        }

        #workspaces button.urgent {
            background: rgba(224, 123, 146, 0.25);
            color: #e07b92;
            border-bottom: 2px solid #e07b92;
        }

        #workspaces button:hover {
            background: rgba(122, 179, 230, 0.14);
            color: #f3e7d8;
        }

        #clock {
            letter-spacing: 0.2px;
            padding: 0 14px;
            color: #f3e7d8;
        }

        #memory,
        #cpu,
        #battery,
        #backlight,
        #pulseaudio,
        #network,
        #custom-powermenu {
            background: transparent;
            color: #7ab3e6;
            padding: 0 11px;
            margin: 0;
            border-left: 1px solid rgba(243, 231, 216, 0.10);
            transition: background 0.14s ease, color 0.14s ease;
        }

        #battery,
        #backlight {
            color: #e8c074;
        }

        #pulseaudio {
            color: #b5cf74;
        }

        #custom-powermenu {
            color: #e07b92;
            padding: 0 12px 0 11px;
        }

        #network:hover,
        #pulseaudio:hover,
        #custom-powermenu:hover {
            background: rgba(122, 179, 230, 0.16);
        }
      '';
    };

    ".config/jj/allowed-signatures" = {
      text = ''
        51410502+megatank58@users.noreply.github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILCjnnPX9qJtdlMIL6olkBDDbYSQWmzKqiYeAZHHqETA
      '';
    };

    ".config/zathura/zathurarc" = {
      text = ''
        set selection-clipboard clipboard
        set font "JetBrainsMono Nerd Font 10"

        set default-bg                "#1d1b20"
        set default-fg                "#f3e7d8"
        set statusbar-bg              "#232026"
        set statusbar-fg              "#f3e7d8"
        set inputbar-bg               "#2c272e"
        set inputbar-fg               "#e8c074"

        set notification-bg           "#2c272e"
        set notification-fg           "#f3e7d8"
        set notification-error-bg     "#3d2229"
        set notification-error-fg     "#e07b92"
        set notification-warning-bg   "#2c272e"
        set notification-warning-fg   "#e8c074"

        set highlight-color           "rgba(232, 192, 116, 0.35)"
        set highlight-active-color    "rgba(122, 179, 230, 0.45)"
        set completion-bg             "#232026"
        set completion-fg             "#f3e7d8"
        set completion-highlight-bg   "#38323c"
        set completion-highlight-fg   "#e8c074"

        set index-bg                  "#1d1b20"
        set index-fg                  "#f3e7d8"
        set index-active-bg           "#332d38"
        set index-active-fg           "#e8c074"

        set recolor                   true
        set recolor-keephue           true
        set recolor-lightcolor        "#1d1b20"
        set recolor-darkcolor         "#f3e7d8"
      '';
    };

    ".config/sway/conf.d/20-swaylock.conf".text = ''
      bindsym $mod+Shift+x exec ${pkgs.swaylock-effects}/bin/swaylock -f

      exec ${pkgs.swayidle}/bin/swayidle -w \
        timeout 300 '${pkgs.swaylock-effects}/bin/swaylock -f' \
        timeout 600 'swaymsg "output * power off"' \
          resume 'swaymsg "output * power on"' \
        before-sleep '${pkgs.swaylock-effects}/bin/swaylock -f'
    '';
  };

  programs.wlogout = {
    enable = true;
    style = ''
      * {
        background-image: none;
        box-shadow: none;
        font-family: "JetBrainsMono Nerd Font", sans-serif;
        font-size: 14px;
        font-weight: 600;
      }

      window {
        background-color: rgba(29, 27, 32, 0.72);
      }

      button {
        border-radius: 0px;
        border: 1px solid #38323c;
        color: #f3e7d8;
        background-color: rgba(35, 32, 38, 0.90);
        background-repeat: no-repeat;
        background-position: center;
        background-size: 25%;
        margin: 14px;
        box-shadow: 4px 4px 0px rgba(14, 12, 16, 0.85);
        outline-style: none;
        transition: background-color 0.15s ease, border-color 0.15s ease, box-shadow 0.15s ease;
      }

      button:focus,
      button:active,
      button:hover {
        background-color: rgba(44, 39, 46, 0.96);
        border-color: #e8c074;
        color: #e8c074;
        box-shadow: 4px 4px 0px rgba(232, 192, 116, 0.70);
      }

      #shutdown:focus,
      #shutdown:active,
      #shutdown:hover {
        border-color: #e07b92;
        color: #e07b92;
        box-shadow: 4px 4px 0px rgba(224, 123, 146, 0.70);
      }

      #reboot:focus,
      #reboot:active,
      #reboot:hover {
        border-color: #7ab3e6;
        color: #7ab3e6;
        box-shadow: 4px 4px 0px rgba(122, 179, 230, 0.70);
      }

      #lock {
        background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/lock.png"));
      }

      #logout {
        background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/logout.png"));
      }

      #suspend {
        background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/suspend.png"));
      }

      #hibernate {
        background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/hibernate.png"));
      }

      #shutdown {
        background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/shutdown.png"));
      }

      #reboot {
        background-image: image(url("${pkgs.wlogout}/share/wlogout/icons/reboot.png"));
      }
    '';
  };

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = let
    gtkPaletteCss = ''
      @define-color accent_color #e8c074;
      @define-color accent_bg_color #e8c074;
      @define-color accent_fg_color #1d1b20;
      @define-color destructive_color #e07b92;
      @define-color destructive_bg_color #e07b92;
      @define-color destructive_fg_color #1d1b20;
      @define-color success_color #b5cf74;
      @define-color warning_color #e8c074;
      @define-color error_color #e07b92;
      @define-color window_bg_color #1d1b20;
      @define-color window_fg_color #f3e7d8;
      @define-color view_bg_color #232026;
      @define-color view_fg_color #f3e7d8;
      @define-color headerbar_bg_color #2c272e;
      @define-color headerbar_fg_color #f3e7d8;
      @define-color card_bg_color #232026;
      @define-color card_fg_color #f3e7d8;
      @define-color popover_bg_color #2c272e;
      @define-color popover_fg_color #f3e7d8;
      @define-color dialog_bg_color #232026;
      @define-color dialog_fg_color #f3e7d8;
    '';
  in {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 10;
    };
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "breeze-dark";
      package = pkgs.kdePackages.breeze-icons;
    };
    gtk3 = {
      extraConfig.gtk-application-prefer-dark-theme = 1;
      extraCss = gtkPaletteCss;
    };
    gtk4 = {
      theme = null;
      extraConfig.gtk-application-prefer-dark-theme = 1;
      extraCss = gtkPaletteCss;
    };
  };

  dconf.settings."org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
    cursor-theme = "Bibata-Modern-Classic";
    cursor-size = 24;
  };

  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        opacity = 0.88;
        dynamic_padding = true;
        padding = {
          x = 14;
          y = 12;
        };
      };
      font = {
        size = 11.5;
        normal = {
          family = "JetBrainsMono Nerd Font";
          style = "Regular";
        };
        bold = {
          family = "JetBrainsMono Nerd Font";
          style = "Bold";
        };
        italic = {
          family = "JetBrainsMono Nerd Font";
          style = "Italic";
        };
      };
      colors = {
        primary = {
          background = "#1d1b20";
          foreground = "#f3e7d8";
        };
        cursor = {
          text = "#1d1b20";
          cursor = "#e8c074";
        };
        selection = {
          text = "#1d1b20";
          background = "#7ab3e6";
        };
        normal = {
          black = "#38323c";
          red = "#e07b92";
          green = "#b5cf74";
          yellow = "#e8c074";
          blue = "#7ab3e6";
          magenta = "#c98bb9";
          cyan = "#7ec4cf";
          white = "#dfd2c3";
        };
        bright = {
          black = "#5e5463";
          red = "#ed95a9";
          green = "#c9de92";
          yellow = "#f2d394";
          blue = "#98c6f0";
          magenta = "#dba3cc";
          cyan = "#9dd6df";
          white = "#f3e7d8";
        };
      };
    };
  };

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=11";
        width = 36;
        horizontal-pad = 16;
        vertical-pad = 12;
        inner-pad = 8;
        layer = "overlay";
      };
      colors = {
        background = "1d1b20e6";
        text = "f3e7d8ff";
        prompt = "e8c074ff";
        match = "7ab3e6ff";
        selection = "332d38ff";
        selection-text = "f3e7d8ff";
        selection-match = "e8c074ff";
        border = "e8c074aa";
      };
      border = {
        width = 1;
        radius = 0;
      };
    };
  };

  services.mako = {
    enable = true;
    settings = {
      font = "JetBrainsMono Nerd Font 10";
      background-color = "#1d1b20e6";
      text-color = "#f3e7d8";
      border-color = "#e8c074";
      border-size = 1;
      border-radius = 0;
      padding = "12";
      margin = "10";
      default-timeout = 5000;
      layer = "overlay";
    };
  };

  home.sessionVariables = {
    BROWSER = "zen";
    QT_QPA_PLATFORMTHEME = "kde";
    QT_STYLE_OVERRIDE = "breeze";
  };

  xdg.configFile."kdeglobals".text = ''
    [General]
    AccentColor=232,192,116
    ColorScheme=SunlitCharcoal
    Name=SunlitCharcoal
    shadeSortColumn=true

    [UiSettings]
    ColorScheme=SunlitCharcoal

    [Icons]
    Theme=breeze-dark

    [Colors:Button]
    BackgroundAlternate=44,39,46
    BackgroundNormal=35,32,38
    DecorationFocus=232,192,116
    DecorationHover=122,179,230
    ForegroundActive=232,192,116
    ForegroundInactive=158,147,138
    ForegroundLink=122,179,230
    ForegroundNegative=224,123,146
    ForegroundNeutral=232,192,116
    ForegroundNormal=243,231,216
    ForegroundPositive=181,207,116
    ForegroundVisited=201,139,185

    [Colors:Header]
    BackgroundAlternate=29,27,32
    BackgroundNormal=35,32,38
    DecorationFocus=232,192,116
    DecorationHover=122,179,230
    ForegroundActive=232,192,116
    ForegroundInactive=158,147,138
    ForegroundLink=122,179,230
    ForegroundNegative=224,123,146
    ForegroundNeutral=232,192,116
    ForegroundNormal=243,231,216
    ForegroundPositive=181,207,116
    ForegroundVisited=201,139,185

    [Colors:Selection]
    BackgroundAlternate=122,179,230
    BackgroundNormal=232,192,116
    DecorationFocus=232,192,116
    DecorationHover=122,179,230
    ForegroundActive=29,27,32
    ForegroundInactive=29,27,32
    ForegroundLink=29,27,32
    ForegroundNegative=224,123,146
    ForegroundNeutral=29,27,32
    ForegroundNormal=29,27,32
    ForegroundPositive=181,207,116
    ForegroundVisited=29,27,32

    [Colors:Tooltip]
    BackgroundAlternate=35,32,38
    BackgroundNormal=44,39,46
    DecorationFocus=232,192,116
    DecorationHover=122,179,230
    ForegroundActive=232,192,116
    ForegroundInactive=158,147,138
    ForegroundLink=122,179,230
    ForegroundNegative=224,123,146
    ForegroundNeutral=232,192,116
    ForegroundNormal=243,231,216
    ForegroundPositive=181,207,116
    ForegroundVisited=201,139,185

    [Colors:View]
    BackgroundAlternate=35,32,38
    BackgroundNormal=29,27,32
    DecorationFocus=232,192,116
    DecorationHover=122,179,230
    ForegroundActive=232,192,116
    ForegroundInactive=158,147,138
    ForegroundLink=122,179,230
    ForegroundNegative=224,123,146
    ForegroundNeutral=232,192,116
    ForegroundNormal=243,231,216
    ForegroundPositive=181,207,116
    ForegroundVisited=201,139,185

    [Colors:Window]
    BackgroundAlternate=35,32,38
    BackgroundNormal=29,27,32
    DecorationFocus=232,192,116
    DecorationHover=122,179,230
    ForegroundActive=232,192,116
    ForegroundInactive=158,147,138
    ForegroundLink=122,179,230
    ForegroundNegative=224,123,146
    ForegroundNeutral=232,192,116
    ForegroundNormal=243,231,216
    ForegroundPositive=181,207,116
    ForegroundVisited=201,139,185

    [WM]
    activeBackground=44,39,46
    activeBlend=232,192,116
    activeForeground=243,231,216
    inactiveBackground=29,27,32
    inactiveBlend=56,50,60
    inactiveForeground=158,147,138
  '';

  programs.git = {
    enable = true;
    settings = {
      gpg = {
        format = "ssh";
      };
      "gpg \"ssh\"" = {
        program = "${lib.getExe' pkgs._1password-gui "op-ssh-sign"}";
      };
      commit = {
        gpgsign = true;
      };
      user = {
        signingKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILCjnnPX9qJtdlMIL6olkBDDbYSQWmzKqiYeAZHHqETA";
        name = "megatank58";
        email = "51410502+megatank58@users.noreply.github.com";
      };
    };
  };

  programs.helix = {
    enable = true;
    settings = {
      theme = "sunlit";
      editor = {
        mouse = false;
        line-number = "relative";
        inline-diagnostics = {
          cursor-line = "hint";
          other-lines = "error";
        };
      };
    };
    themes.sunlit = {
      "ui.background" = { fg = "fg"; };
      "ui.window" = { fg = "overlay"; };
      "ui.gutter" = {};

      "ui.linenr" = { fg = "muted"; };
      "ui.linenr.selected" = { fg = "amber"; modifiers = [ "bold" ]; };

      "ui.cursor" = { fg = "bg"; bg = "subtle"; };
      "ui.cursor.primary.normal" = { fg = "bg"; bg = "amber"; };
      "ui.cursor.primary.insert" = { fg = "bg"; bg = "green"; };
      "ui.cursor.primary.select" = { fg = "bg"; bg = "blue"; };
      "ui.cursor.match" = { fg = "bg"; bg = "blue"; modifiers = [ "bold" ]; };

      "ui.cursorline.primary" = { bg = "bg_alt"; };
      "ui.cursorcolumn.primary" = { bg = "bg_alt"; };

      "ui.selection" = { bg = "selection"; };
      "ui.selection.primary" = { bg = "selection_primary"; };

      "ui.statusline" = { fg = "fg"; bg = "bg_alt"; };
      "ui.statusline.inactive" = { fg = "subtle"; bg = "bg"; };
      "ui.statusline.normal" = { fg = "bg"; bg = "amber"; modifiers = [ "bold" ]; };
      "ui.statusline.insert" = { fg = "bg"; bg = "green"; modifiers = [ "bold" ]; };
      "ui.statusline.select" = { fg = "bg"; bg = "blue"; modifiers = [ "bold" ]; };
      "ui.statusline.separator" = { fg = "overlay"; };

      "ui.bufferline" = { fg = "subtle"; bg = "bg"; };
      "ui.bufferline.active" = { fg = "amber"; bg = "surface"; modifiers = [ "bold" ]; };
      "ui.bufferline.background" = { bg = "bg"; };

      "ui.popup" = { fg = "fg"; bg = "surface"; };
      "ui.popup.info" = { fg = "fg"; bg = "surface"; };
      "ui.help" = { fg = "fg"; bg = "surface"; };
      "ui.menu" = { fg = "fg"; bg = "bg_alt"; };
      "ui.menu.selected" = { fg = "bg"; bg = "amber"; modifiers = [ "bold" ]; };
      "ui.menu.scroll" = { fg = "amber"; bg = "overlay"; };

      "ui.text" = { fg = "fg"; };
      "ui.text.focus" = { fg = "amber"; bg = "surface"; modifiers = [ "bold" ]; };
      "ui.text.inactive" = { fg = "subtle"; };
      "ui.text.info" = { fg = "fg"; };
      "ui.text.directory" = { fg = "blue"; };

      "ui.virtual.whitespace" = { fg = "overlay"; };
      "ui.virtual.ruler" = { bg = "bg_alt"; };
      "ui.virtual.indent-guide" = { fg = "overlay"; };
      "ui.virtual.inlay-hint" = { fg = "muted"; modifiers = [ "italic" ]; };
      "ui.virtual.jump-label" = { fg = "coral"; modifiers = [ "bold" ]; };

      "error" = { fg = "coral"; };
      "warning" = { fg = "amber"; };
      "info" = { fg = "blue"; };
      "hint" = { fg = "cyan"; };

      "diagnostic.error" = { underline = { color = "coral"; style = "curl"; }; };
      "diagnostic.warning" = { underline = { color = "amber"; style = "curl"; }; };
      "diagnostic.info" = { underline = { color = "blue"; style = "curl"; }; };
      "diagnostic.hint" = { underline = { color = "cyan"; style = "curl"; }; };
      "diagnostic.unnecessary" = { modifiers = [ "dim" ]; };
      "diagnostic.deprecated" = { modifiers = [ "crossed_out" ]; };

      "diff.plus" = { fg = "green"; };
      "diff.minus" = { fg = "coral"; };
      "diff.delta" = { fg = "blue"; };
      "diff.delta.moved" = { fg = "mauve"; };

      "comment" = { fg = "subtle"; modifiers = [ "italic" ]; };
      "comment.block.documentation" = { fg = "subtle"; modifiers = [ "italic" ]; };

      "constant" = { fg = "amber_bright"; };
      "constant.builtin" = { fg = "coral"; };
      "constant.character" = { fg = "green"; };
      "constant.character.escape" = { fg = "cyan"; };
      "constant.numeric" = { fg = "amber"; };

      "string" = { fg = "green"; };
      "string.regexp" = { fg = "cyan"; };
      "string.special" = { fg = "amber"; };

      "variable" = { fg = "fg"; };
      "variable.builtin" = { fg = "coral"; modifiers = [ "italic" ]; };
      "variable.parameter" = { fg = "fg_dim"; modifiers = [ "italic" ]; };
      "variable.other.member" = { fg = "cyan"; };

      "label" = { fg = "amber"; };
      "punctuation" = { fg = "subtle"; };
      "punctuation.delimiter" = { fg = "subtle"; };
      "punctuation.bracket" = { fg = "fg_dim"; };
      "punctuation.special" = { fg = "coral"; };

      "keyword" = { fg = "mauve"; };
      "keyword.control" = { fg = "coral"; };
      "keyword.control.return" = { fg = "coral"; modifiers = [ "italic" ]; };
      "keyword.control.exception" = { fg = "coral"; };
      "keyword.directive" = { fg = "amber"; };
      "keyword.function" = { fg = "mauve"; };
      "keyword.operator" = { fg = "coral"; };
      "keyword.storage" = { fg = "mauve"; };

      "operator" = { fg = "amber"; };

      "function" = { fg = "blue"; };
      "function.builtin" = { fg = "blue_bright"; };
      "function.macro" = { fg = "amber"; };
      "function.method" = { fg = "blue"; };
      "function.special" = { fg = "cyan"; };

      "type" = { fg = "amber"; };
      "type.builtin" = { fg = "amber_bright"; modifiers = [ "italic" ]; };
      "type.enum.variant" = { fg = "cyan"; };
      "constructor" = { fg = "amber"; };
      "namespace" = { fg = "cyan"; };
      "attribute" = { fg = "amber"; };
      "tag" = { fg = "coral"; };
      "special" = { fg = "amber"; };

      "markup.heading" = { fg = "amber"; modifiers = [ "bold" ]; };
      "markup.heading.1" = { fg = "amber"; modifiers = [ "bold" ]; };
      "markup.heading.2" = { fg = "blue"; modifiers = [ "bold" ]; };
      "markup.heading.3" = { fg = "green"; modifiers = [ "bold" ]; };
      "markup.bold" = { fg = "fg"; modifiers = [ "bold" ]; };
      "markup.italic" = { fg = "fg"; modifiers = [ "italic" ]; };
      "markup.strikethrough" = { fg = "subtle"; modifiers = [ "crossed_out" ]; };
      "markup.link.url" = { fg = "cyan"; underline = { style = "line"; }; };
      "markup.link.text" = { fg = "blue"; };
      "markup.raw" = { fg = "green"; bg = "bg_alt"; };
      "markup.list" = { fg = "amber"; };
      "markup.quote" = { fg = "subtle"; modifiers = [ "italic" ]; };

      palette = {
        bg = "#1d1b20";
        bg_alt = "#232026";
        surface = "#2c272e";
        overlay = "#38323c";
        selection = "#312d3a";
        selection_primary = "#3c3747";
        muted = "#5e5463";
        subtle = "#9e938a";
        fg_dim = "#dfd2c3";
        fg = "#f3e7d8";

        amber = "#e8c074";
        amber_bright = "#f2d394";
        blue = "#7ab3e6";
        blue_bright = "#98c6f0";
        green = "#b5cf74";
        coral = "#e07b92";
        mauve = "#c98bb9";
        cyan = "#7ec4cf";
      };
    };
    defaultEditor = true;
  };

  programs.jujutsu = {
    enable = true;
    settings = {
      signing = {
        behaviour = "drop";
        backend = "ssh";
        key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILCjnnPX9qJtdlMIL6olkBDDbYSQWmzKqiYeAZHHqETA";
        backends.ssh.program = "${lib.getExe' pkgs._1password-gui "op-ssh-sign"}";
        backends.ssh.allowed-signers = "/home/megatank58/.config/jj/allowed-signatures";
      };
      git = {
        sign-on-push = true;
      };
      ui = {
        show-cryptographic-signatures = true;
      };
      template-aliases = {
        "format_short_cryptographic_signature(sig)" = ''
          if(sig,
            sig.status(),
            "(no sig)",
          )
        '';
      };
      user = {
        name = "megatank58";
        email = "51410502+megatank58@users.noreply.github.com";
      };
    };
  };

  programs.nushell = let
    jjCompletions = pkgs.runCommand "completions-jj.nu" {} ''
      ${pkgs.jujutsu}/bin/jj util completion nushell > $out
    '';
  in {
    enable = true;
    extraConfig = ''
      use ${jjCompletions} *
      use std/util "path add"

      path add "~/.local/bin"
      $env.EDITOR = "hx"
      source ~/.zoxide.nu
      $env.config.show_banner = false
      $env.SSH_AUTH_SOCK = "/home/megatank58/.1password/agent.sock"
    '';
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "Host *" = {
        IdentityAgent = "/home/megatank58/.1password/agent.sock";
      };
    };
  };

  programs.swaylock = {
    enable = true;
    package = pkgs.swaylock-effects;
    settings = {
      screenshots = true;
      clock = true;
      indicator = true;
      indicator-radius = 95;
      indicator-thickness = 6;
      effect-blur = "7x5";
      effect-vignette = "0.4:0.5";
      fade-in = 0.2;

      font = "JetBrainsMono Nerd Font";
      font-size = 22;
      timestr = "%H:%M";
      datestr = "%d %B, %A";

      color = "1d1b20";
      inside-color = "1d1b20cc";
      ring-color = "38323c";
      line-color = "00000000";
      separator-color = "00000000";
      text-color = "f3e7d8";

      key-hl-color = "e8c074";
      bs-hl-color = "e07b92";

      inside-ver-color = "1d1b20dd";
      ring-ver-color = "7ab3e6";
      text-ver-color = "7ab3e6";

      inside-wrong-color = "3d2229dd";
      ring-wrong-color = "e07b92";
      text-wrong-color = "e07b92";

      inside-clear-color = "1d1b20dd";
      ring-clear-color = "b5cf74";
      text-clear-color = "b5cf74";
    };
  };

  programs.vesktop = {
    enable = true;
    vencord.settings = {
      autoUpdate = true;
      autoUpdateNotification = true;
      notifyAboutUpdates = true;

      plugins = {
        ClearURLs.enabled = true;
        FixYoutubeEmbeds.enabled = true;
      };
    };
  };

  programs.home-manager.enable = true;
}
