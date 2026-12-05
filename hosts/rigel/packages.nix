{
  pkgs,
  inputs,
  system,
  ...
}: {
  hj.packages = with pkgs; [
    inputs.cressida.packages.${system}.default
    inputs.physics-helper.packages.${system}.default

    #open-webui
    proton-vpn

    beekeeper-studio
    libreoffice
    open-scq30
    #aseprite
    wlr-randr
    piper
    comma
    wl-mirror
    arduino-cli
    kdePackages.kdenlive
    gimp
    audacity
    resources

    rayburst
    btrfs-progs
    bitwarden-desktop
    godot
    blender
    foot
  ];
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
      cascadia-code
      inter
      pixel-code
      roboto
      roboto-serif
      fira-code
      corefonts
      vista-fonts
      unifont
    ];
    fontconfig = {
      enable = true;
      defaultFonts = {
        monospace = ["Cascadia Mono NF"];
        sansSerif = ["Cascadia Code NF"];
        serif = ["Roboto Serif"];
        emoji = ["Noto Color Emoji"];
      };
    };
  };
}
