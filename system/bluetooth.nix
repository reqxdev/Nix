{ ... }:

{
  hardware.bluetooth = {
	enable = true;
	powerOnBoot = true;
	settings.General.ControllerMode = "bredr";
  };
  services.blueman.enable = true;
}
