{ pkgs, ... }: let
  webpage = builtins.fetchGit {
    url = "https://github.com/determinsitic-computers/website";
    rev = ""; # exact commit hash
  };  

in {
  services = {
    nginx = {
      enable = true;
      recommendedProxySettings = true;
      virtualHosts = {
        "deterministic.computer" = {
          enableACME = true;
          forceSSL = true;
          http2 = true;
          locations = {
            "/" = {
              index = "index.html";
              root = "${pkgs.website}/html";
            };
          };
        };
      };
    };
  };
}
