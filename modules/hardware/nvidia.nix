{
  tags = ["nvidia"];
  module = {
    config,
    lib,
    pkgs,
    ...
  }: let
    inherit (lib) mkDefault;
  in {
    hardware = {
      graphics.enable = true;
      nvidia = {
        enable = true;
        modesetting.enable = true;
        kernelModule = mkDefault "open";
        package = let
          base = config.boot.kernelPackages.nvidiaPackages.bleeding_edge;
          patch = pkgs.fetchpatch {
            url = "https://github.com/NVIDIA/open-gpu-kernel-modules/pull/1512.patch";
            hash = "sha256-rjexy5jKuzG3EUPcWEtYJJxWx3iiAg8R3H602Fu0tlo=";
          };
        in
          mkDefault (base
            // {
              open = base.open.overrideAttrs (old: {
                patches = (old.patches or []) ++ [patch];
                postFixup =
                  (old.postFixup or "")
                  + ''
                    for orig in $bin/origBin/*; do
                      f=$bin/bin/$(basename "$orig")
                      rp=$(patchelf --print-rpath "$f")
                      int=$(patchelf --print-interpreter "$f")
                      install -m755 "$orig" "$f"
                      patchelf --set-rpath "$rp" "$f"
                      patchelf --interpreter "$int" "$f"
                    done
                  '';
              });
            });
      };
    };
  };
}
