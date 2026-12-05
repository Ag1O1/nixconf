{
  #tags = ["rigel"];
  module = {
    pkgs,
    fm,
    ...
  }: {
    imports = [fm.postgresql];
    services.postgresql = {
      enable = true;
      package = pkgs.postgresql;
      authentication = ''
        # Unix socket authentication
        local all postgres peer map=postgres
        local all all peer

        # Local TCP authentication
        host all all 127.0.0.1/32 scram-sha-256
        host all all ::1/128 scram-sha-256
      '';
    };
    custom.persist.directories = [
      "/var/lib/postgresql"
    ];
  };
}
