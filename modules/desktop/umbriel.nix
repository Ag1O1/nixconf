{
  tags = ["graphical"];
  module = {
    inputs,
    system,
    pkgs,
    config,
    lib,
    fm,
    ...
  }: let
    # Copied from https://github.com/finix-community/finix/blob/9fafdc3f091e963585a0dd4df028d58c2d66d815/modules/programs/umbriel/default.nix
    udevApi =
      if config.services.gardendevd.enable
      then pkgs.libudev-garden
      else if config.services.mdevd.enable || config.services.keventd.enable
      then pkgs.libudev-zero
      else null;
    libinput = pkgs.libinput.override (
      lib.optionalAttrs (udevApi != null) {
        udev = udevApi;
        wacomSupport = false;
      }
    );
    umbriel = inputs.umbriel.packages.${system}.default.override (
      o: let
        wlrootsAttrs = lib.head (lib.filter (lib.hasPrefix "wlroots") (lib.attrNames o));
      in {
        inherit libinput;
        ${wlrootsAttrs} = o.${wlrootsAttrs}.override {inherit libinput;};
      }
    );
    # End of copied code

    cursor = config.custom.theming.cursor.name;
    inherit (config.modules.services.mime) terminal browser;
    mkScript = name: pkgs.writeShellScript name (builtins.readFile ./scripts/${name});
    fileNames = builtins.attrNames (builtins.readDir ./scripts);
    scripts = builtins.listToAttrs (map (name: {
        name = lib.removeSuffix ".sh" name;
        value = mkScript name;
      })
      fileNames);
  in {
    imports = [fm.umbriel];
    environment.systemPackages = [pkgs.wlr-randr];
    programs.umbriel = {
      enable = true;
      package = umbriel;
    };

    xdg.portal = {
      enable = lib.mkDefault true;
      portals = [inputs.xdg-desktop-portal-umbriel.packages.${system}.default];
    };
    hj = {
      imports = [
        inputs.umbriel.hjemModules.default
      ];
      xdg.config.files."xdg-desktop-portal/umbriel-portals.conf".text = ''
        [preferred]
        default=umbriel;gtk
        org.freedesktop.impl.portal.FileChooser=luciole;gtk
      '';
      #xdg.config.files."umbriel/config.toml".type = "copy";
      programs.umbriel = {
        enable = true;
        settings = {
          layout.mode = "scrolling";
          general = {
            attach_modal_dialogs = false;
            show_cheatsheet = false;
            autostart = ["noctalia -d" "pipewire" "pipewire-pulse" "sleep 2 && wireplumber" "${lib.getExe' pkgs.miru "miru-daemon"}"];
          };

          layout.gap = 5;
          input = {
            focus = {
              follows_mouse = "sloppy";
              follows_mouse_max_scroll = 0.1;
            };
            touchpad = {
              natural_scroll = true;
              accel_profile = "flat";
              sensitivity = 1;
            };
            mouse = {
              accel_profile = "flat";
            };
            cursor = {
              theme = cursor;
            };
            keyboard = {
              repeat_rate = 30;
              repeat_delay = 300;
              layout = "us,eg";
              options = "compose:ralt";
            };
          };
          environment = {
            PROTONPATH = "GE-Proton";
            SSH_AUTH_SOCK = "/home/amr/.bitwarden-ssh-agent.sock";
            ELECTRON_OZONE_PLATFORM_HINT = "auto";
            QT_QPA_PLATFORMTHEME = "qt6ct";
            QT_QPA_PLATFORM = "wayland";
            QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
          };
          workspace = [
            {
              name = "BROWSER";
            }
            {
              name = "MAIN1";
            }
            {
              name = "MAIN2";
            }
            {
              name = "CHAT";
            }
          ];
          keybinds = {
            "Mod+Shift+Space" = "window-move-to-scratchpad";
            "Mod+Alt+Space" = "scratchpad-toggle";
            "Mod+Ctrl+Space" = "window-restore-from-scratchpad";

            "Mod+Shift+O" = "config-reload";
            "Mod+Shift+DELETE" = "session-quit";
            "Mod+Space" = "keyboard-layout-next";

            ### Apps ###
            "Mod+Q" = "spawn ${terminal}";
            "Mod+P" = "spawn /home/amr/.config/noctalia/hooks/performance-on.sh";
            "Mod+Shift+P" = "spawn /home/amr/.config/noctalia/hooks/performance-off.sh";
            "Mod+Shift+C" = "window-close";
            "Mod+S" = "spawn ${lib.getExe pkgs.wlr-which-key}";
            "Mod+W" = "spawn ${browser}";
            "Mod+E" = "spawn luciole";
            "Mod+A" = "spawn ${lib.getExe' pkgs.miru "miructl toggle"}";
            "Mod+Shift+A" = "spawn ${lib.getExe' pkgs.miru "miructl loupe"}";
            "Mod+T" = "spawn ${terminal} -e ${scripts.todo}";

            "Mod+G" = "spawn noctalia msg panel-toggle control-center";
            "Mod+R" = "spawn noctalia msg panel-toggle launcher";
            "Mod+CTRL+R" = "spawn noctalia msg panel-toggle control-center";
            "Mod+Shift+R" = "spawn noctalia msg panel-toggle clipboard";
            "Mod+Shift+E" = "spawn noctalia msg panel-toggle launcher /emo";
            "Mod+Shift+N" = "spawn  pkill noctalia && unset XDG_SESSION_ID && noctalia -d";

            "Mod+Shift+S" = "spawn noctalia msg screenshot-region";
            "Mod+Shift+Alt+S" = "spawn noctalia msg screenshot-fullscreen";
            "Mod+Ctrl+S" = ''spawn noctalia msg annotate'';
            "Mod+Shift+Ctrl+S" = ''spawn tmp=$(mktemp); trap 'rm -f "$tmp"' EXIT; ${lib.getExe' pkgs.wl-clipboard "wl-paste"} --type image/png >"$tmp" && noctalia msg annotate "$tmp"'';
            "Mod+Alt+S" = ''spawn ${lib.getExe' pkgs.wl-clipboard "wl-paste"} --type image/png > /tmp/clipboard.png && ${lib.getExe pkgs.qimgv} /tmp/clipboard.png'';

            ### XF86 Keys ###
            "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
            "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
            "Shift+XF86AudioRaiseVolume" = "spawn noctalia msg volume-up 1";
            "Shift+XF86AudioLowerVolume" = "spawn noctalia msg volume-down 1";
            "XF86AudioMute" = "spawn noctalia msg volume-mute";
            "XF86AudioMicMute" = "spawn noctalia msg mic-mute";
            "XF86AudioNext" = "spawn noctalia msg media next";
            "XF86AudioPause" = "spawn noctalia msg media toggle";
            "XF86AudioPlay" = "spawn noctalia msg media toggle";
            "XF86AudioPrev" = "spawn noctalia msg media previous";
            "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
            "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
            "Shift+XF86MonBrightnessUp" = "spawn noctalia msg brightness-up 1";
            "Shift+XF86MonBrightnessDown" = "spawn noctalia msg brightness-down 1";
            "XF86Sleep" = "spawn sessionctl suspend";

            ### Workspaces ###

            "Mod+1" = "workspace-switch 1";
            "Mod+2" = "workspace-switch 2";
            "Mod+3" = "workspace-switch 3";
            "Mod+4" = "workspace-switch 4";
            "Mod+5" = "workspace-switch 5";
            "Mod+6" = "workspace-switch 6";
            "Mod+7" = "workspace-switch 7";
            "Mod+8" = "workspace-switch 8";
            "Mod+9" = "workspace-switch 9";

            "Mod+Shift+1" = "window-move-to-workspace 1";
            "Mod+Shift+2" = "window-move-to-workspace 2";
            "Mod+Shift+3" = "window-move-to-workspace 3";
            "Mod+Shift+4" = "window-move-to-workspace 4";
            "Mod+Shift+5" = "window-move-to-workspace 5";
            "Mod+Shift+6" = "window-move-to-workspace 6";
            "Mod+Shift+7" = "window-move-to-workspace 7";
            "Mod+Shift+8" = "window-move-to-workspace 8";
            "Mod+Shift+9" = "window-move-to-workspace 9";

            "Mod+D" = "window-focus-up";
            "Mod+C" = "window-focus-down";
            "Mod+Z" = "workspace-previous";
            "Mod+X" = "workspace-next";
            "Mod+h" = "window-focus-left";
            "Mod+l" = "window-focus-right";
            "Mod+k" = "workspace-previous";
            "Mod+j" = "workspace-next";

            "Mod+Alt+WheelUp" = "workspace-previous";
            "Mod+Alt+WheelDown" = "workspace-next";

            "Mod+Ctrl+1" = "workspace-set-layout scrolling";
            "Mod+Ctrl+2" = "workspace-set-layout dwindle";
            "Mod+Ctrl+3" = "workspace-set-layout master";

            "Mod+F" = "window-toggle-maximize";
            "Mod+ALT+F" = "window-toggle-maximize-to-edges";
            "Mod+Shift+F" = "window-toggle-fullscreen";
            "Mod+V" = "window-toggle-floating";
            "Mod+Shift+V" = "window-toggle-pinned";

            "Alt+TAB" = "spawn noctalia msg window-switcher hold";
            "Mod+TAB" = "overview-toggle";
          };
          hot_corners.top_left = {
            enabled = true;
            delay_ms = 200;
            action = "overview-toggle";
          };

          ### Rules ###
          layer_rule = [
            {
              match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[^\"]*)$";
              blur = true;
              blur_ignore_alpha = 0.5;
              blur_popups = true;
            }
          ];
          window_rule = [
            {
              default_scrolling_extent = 0.8;
              blur = true;
              blur_optimized = true;
            }
            {
              match.app_id = "^bitwarden$";
              block_capture = true;
            }
            {
              match.title = "WhatsApp";
              block_capture = true;
            }
            {
              match.is_alone = true;
              default_maximize_to_edges = true;
              border_width = 0;
              outer_border_width = 0;
            }
            {
              # TODO test: what if we do both is_cast_target and block capture?
              match.title = "^Save File$";
              default_floating = true;
              default_floating_size = {
                width = 0.4;
                height = 0.6;
              };
            }
          ];

          ### Appearance ###
          appearance.blur = {
            optimized = true;
            passes = 4;
            radius = 5;
            noise = 0.03;
            brightness = 0.75;
            contrast = 0.8;
            saturation = 1.15;
          };

          ### Overview ###
          overview = {
            background_blur = true;
            workspace_wallpaper = true;
            shortcuts = false;
          };

          ### Outputs ###
          output = lib.mapAttrs (_: display:
            display
            // {
              workspace_axis = "horizontal";
            })
          config.custom.machine.displays;

          drm = {
            ignored_pci_addresses = config.custom.machine.drm_ignored_pci_addresses;
          };

          # Noctalia theme colors & writable for some script stuff

          include.files = ["~/.config/umbriel/writable.toml"];

          animation = {
            workspaces = {
              enabled = true;
              duration_ms = 300;
              style = "slide";
              curve = "0.46,1.0,0.29,0.99";
            };
            windows_move = {
              enabled = true;
              curve = "0.46,1.0,0.29,0.99";
            };
            windows_in = {
              enabled = true;
              duration_ms = 250;
              style = "slide";
              curve = "0.46,1.0,0.29,0.99";
            };
            windows_out = {
              enabled = true;
              duration_ms = 200;
              style = "slide";
              curve = "0.46,1.0,0.29,0.99";
            };
          };
        };
      };
    };
  };
}
