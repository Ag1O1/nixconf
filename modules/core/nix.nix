{
  tags = ["core"];
  module = {
    cm,
    fm,
    config,
    pkgs,
    lib,
    ...
  }: {
    imports = [cm.nix-ld fm.nh fm.nix-daemon];
    services.nix-daemon = {
      enable = true;

      settings = {
        substituters = ["https://finix.cachix.org" "https://cache.lantian.pub/lantian" "https://cache.manic.systems"];
        trusted-public-keys = ["finix.cachix.org-1:0ejikHDeCp0UErsduUUHcg9IJczY2/h2e5132Z/As/c=" "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=" "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="];
        auto-optimise-store = true;
        cores = 4;
        max-jobs = 2;
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        trusted-users = [
          "root"
          "@wheel"
        ];
      };
    };

    environment.systemPackages = [
      pkgs.nixd
      pkgs.package-version-server
      pkgs.nil # Used in basically every project for flake.nix, so makes more sense to have it included in the main config
    ];

    programs = {
      nix-ld = {
        enable = true;
        libraries = with pkgs; [
          stdenv.cc.cc.lib
          zlib
        ];
      };

      # My configuration uses nh as a replacement for the default nixos rebuild command
      nh = {
        enable = true;
        clean.enable = true;
        clean.extraArgs = ["--keep-since 4d --keep 3"];
      };
    };
    environment.variables = {
      NH_FILE = "/home/amr/nixos/system.nix";
      NH_ATTRP = config.networking.hostName;
    };
  };
}
