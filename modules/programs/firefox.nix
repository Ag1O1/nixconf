{
  tags = ["graphical"];
  module = {
    pkgs,
    inputs,
    ...
  }: {
    # TODO: write config with hjem
    hj.packages = [
      (inputs.glide.packages.${pkgs.stdenv.hostPlatform.system}.default.override {
        extraPolicies = {
          DisableTelemetry = true;
          DisableFirefoxStudies = true;
          DisableRemoteImprovements = true;
          CaptivePortal = false;
          NetworkPrediction = false;

          DisableFormHistory = true;
          AutofillAddressEnabled = false; # you had true further down; pick one
          AutofillCreditCardEnabled = false;
          OfferToSaveLogins = false;

          Cookies = {
            Behavior = "reject-tracker-and-partition-foreign";
            BehaviorPrivateBrowsing = "reject-tracker-and-partition-foreign";
            Locked = true;
          };

          AIControls.Default = {
            Value = "blocked";
            Locked = true;
          };

          BrowserDataBackup = {
            AllowBackup = false;
            AllowRestore = false;
          };

          DontCheckDefaultBrowser = true;
          DisableFirefoxAccounts = true;
          PasswordManagerEnabled = false;

          SearchEngines = {
            Default = "priv.au";
            Add = [
              {
                Name = "priv.au";
                URLTemplate = "https://priv.au/search?q={searchTerms}";
                Method = "GET";
              }
            ];
          };
        };
      })
    ];
  };
}
