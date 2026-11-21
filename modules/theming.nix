{
  tags = ["graphical"];
  module = {
    pkgs,
    lib,
    fm,
    config,
    ...
  }: let
    cfg = config.custom.theming;
    inherit (lib.options) mkOption;
    inherit (lib.types) str int package submodule;
    bibataIce = pkgs.runCommand "bibata-modern-ice" {} ''
      mkdir -p $out/share/icons
      cp -a ${pkgs.bibata-cursors}/share/icons/Bibata-Modern-Ice $out/share/icons/
    '';
  in {
    imports = [fm.dconf];
    options.custom.theming = {
      cursor = mkOption {
        type = submodule {
          options = {
            name = mkOption {
              type = str;
              default = "Bibata-Modern-Ice";
              description = "Defines cursor name";
            };
            size = mkOption {
              type = int;
              default = 24;
              description = "Defines cursor size";
            };
            package = mkOption {
              type = package;
              default = bibataIce;
              description = "Defines cursor package";
            };
          };
        };
      };

      iconTheme = mkOption {
        type = submodule {
          options = {
            name = mkOption {
              type = str;
              default = "Gruvbox-Plus-Dark";
              description = "Defines icon theme name";
            };
            package = mkOption {
              type = package;
              default = pkgs.gruvbox-plus-icons;
              description = "Defines icon package";
            };
          };
        };
      };
    };
    config = {
      environment.systemPackages = [
        pkgs.adw-gtk3
        cfg.iconTheme.package
        cfg.cursor.package

        pkgs.gsettings-desktop-schemas
        pkgs.nwg-look
        pkgs.xsettingsd
        pkgs.xrdb
      ];

      xdg.sounds.enable = true;
      xdg.icons.enable = true;
      programs.dconf.enable = true;

      environment.variables = {
        GTK_THEME = "adw-gtk3";
        GSETTINGS_SCHEMA_DIR = pkgs.gsettings-desktop-schemas;
        QT_QPA_PLATFORMTHEME = "qt5ct";
        XCURSOR_THEME = cfg.cursor.name;
        XCURSOR_SIZE = toString cfg.cursor.size;
      };
    };
  };
}
