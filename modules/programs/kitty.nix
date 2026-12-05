{
  tags = ["graphical"];
  module = {
    pkgs,
    config,
    ...
  }: {
    hj.packages = [pkgs.kitty];
    hj.xdg.config.files."kitty/kitty.conf".text = ''
      font_size 16.0
      background_opacity 1.0
      include themes/noctalia.conf
    '';
  };
}
