{
  tags = ["options"];
  module = {lib, ...}: {
    options.modules.services.mime = with lib; {
      enable = mkEnableOption "mime";

      text = mkOption {
        type = types.str;
        default = "nvim";
        description = "Defines text editor";
      };

      terminal = mkOption {
        type = types.str;
        default = "kitty";
        description = "Defines terminal";
      };

      browser = mkOption {
        type = types.str;
        default = "glide";
        description = "Defines browser";
      };

      pdf = mkOption {
        type = types.str;
        default = "org.pwmt.zathura";
        description = "Defines pdf viewer";
      };

      image = mkOption {
        type = types.str;
        default = "qimgv";
        description = "Defines image viewer";
      };

      video = mkOption {
        type = types.str;
        default = "mpv";
        description = "Defines video player";
      };

      audio = mkOption {
        type = types.str;
        default = video;
        description = "Defines audio player";
      };

      zip = mkOption {
        type = types.str;
        default = "file-roller";
        description = "Defines zip viewer";
      };

      svg = mkOption {
        type = types.str;
        default = "org.inkscape.Inkscape.desktop";
        description = "Defines svg editor";
      };

      file-manager = mkOption {
        type = types.str;
        default = "luciole";
        description = "Defines file manager";
      };

      torrent = mkOption {
        type = types.str;
        default = "MotrixNext";
        description = "Defines torrent/download manager";
      };
    };
  };
}
