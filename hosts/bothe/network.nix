{ config, pkgs, ... }: {

  sops.secrets = {
    "wg-zw-seckey" = {
      owner = config.users.users.systemd-network.name;
    };
    "wg-dvb-seckey" = {
      owner = config.users.users.systemd-network.name;
    };
    "wg-hole-seckey" = {
      owner = config.users.users.systemd-network.name;
    };
    "wg-dd-zone-seckey" = {
      owner = config.users.users.systemd-network.name;
    };
    "wg-dd-ix-seckey" = {
      owner = config.users.users.systemd-network.name;
    };
  };

  networking = {
    hostName = "bothe";
    hostId = "5d40cf06";
    enableIPv6 = true;
    useNetworkd = false;

    wireguard.enable = true;

    networkmanager = {
      enable = true;
      wifi = {
        backend = "wpa_supplicant";
        powersave = true;
      };
      # necessary to allow eduVPN to function correctly
      plugins = with pkgs; [ networkmanager-openvpn ];
    };
  };

  users.users.tanneberger.extraGroups = [ "networkmanager" ];
}
