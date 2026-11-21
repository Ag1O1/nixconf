{
  tags = ["graphical"];
  module = {
    config,
    pkgs,
    lib,
    ...
  }: let
    cfg = config.modules.services.mime;
    inherit (lib.options) mkOption;
    inherit (lib.types) str;
    inherit
      (cfg)
      text
      browser
      pdf
      image
      video
      audio
      svg
      zip
      file-manager
      torrent
      terminal
      ;

    defaultApplications = {
      "inode/directory" = "${file-manager}.desktop";

      "image/*" = "${image}.desktop";
      "image/png" = "${image}.desktop";
      "image/jpeg" = "${image}.desktop";
      "image/gif" = "${image}.desktop";
      "image/bmp" = "${image}.desktop";
      "image/webp" = "${image}.desktop";

      "video/*" = "${video}.desktop";
      "audio/*" = "${audio}.desktop";

      "x-scheme-handler/http" = "${browser}.desktop";
      "x-scheme-handler/https" = "${browser}.desktop";
      "x-scheme-handler/magnet" = "${torrent}.desktop";
      "x-scheme-handler/terminal" = "${terminal}.desktop";

      "application/zip" = "${zip}.desktop";
      "application/x-rar-compressed" = "${zip}.desktop";
      "application/x-7z-compressed" = "${zip}.desktop";
      "application/pdf" = "${pdf}.desktop";
      "application/x-blender" = "blender.desktop";
      "application/x-godot-project" = "org.godotengine.Godot4.desktop";

      "image/svg+xml" = "${svg}.desktop";
    };
  in {
    config = {
      xdg.mime = {
        enable = true;
        inherit defaultApplications;
      };
      hj.xdg.config.files."mimeapps.list".text = lib.generators.toINI {} {
        "Default Applications" = defaultApplications;
      };
      environment.systemPackages = [pkgs.xdg-utils];
    };
  };
}
