{
  tags = ["graphical"];
  module = {
    pkgs,
    inputs,
    config,
    fm,
    ...
  }: {
    imports = [
      fm.polkit
      fm.sessiond-uaccess
      fm.zzz
      fm.brightnessctl
      fm.sinit
      inputs.luciole.nixosModules.default
    ];
    providers.services.backend = "finit";

    services = {
      seatd.enable = true;
      gardendevd.enable = true;
      sessiond.enable = true;
      sessiond-uaccess.enable = true;
      sessiond-power.enable = true;

      polkit.enable = true;
    };
    programs = {
      brightnessctl.enable = true;
      luciole.enable = true; # File manager
    };
    # Basic graphical apps for desktop envionments
    hj.packages = with pkgs; [
      zathura #PDF viewer
      qimgv #Image viewer

      mpv #Video player
      file-roller #Zip
      unrar
      _7zz
      pavucontrol #Audio control

      # File manager
    ];
    programs.zzz.enable = config.custom.machine.type == "laptop";
  };
}
