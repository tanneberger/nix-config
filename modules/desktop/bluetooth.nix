{ pkgs, ... }: {
  # Enable the xpadneo driver for Xbox wireless controllers
  hardware.xpadneo.enable = true;

  # Disable Bluetooth ERTM to prevent connection loops
  boot.extraModprobeConfig = ''
    options bluetooth disable_ertm=Y
  '';
  
  hardware.bluetooth = {
  enable = true;
  powerOnBoot = true;
  settings = {
    General = {
      Experimental = true;
      FastConnectable = true;
      Privacy = "off";
    };
    Policy = {
      AutoEnable = true;
    };
  };
};

  #services.blueman.enable = true;
}
