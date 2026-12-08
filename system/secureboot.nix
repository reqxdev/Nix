{ pkgs, ... }:

{
  boot.lanzaboote = {
	enable = true;
	configurationLimit = 10;
	pkiBundle = "/var/lib/sbctl";
	settings.editor = false;
	autoGenerateKeys.enable = true;
	autoEnrollKeys = {
		enable = true;
		includeMicrosoftKeys = true;
		includeFirmwareBuiltinKeys = true;
	};
  };

  environment.systemPackages = [ pkgs.sbctl ];
}
