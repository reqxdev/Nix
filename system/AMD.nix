{ pkgs, ... }:

# AMD Radeon | RDNA & newer | amdgpu kernel driver + Mesa.
# install.sh writes gpu.nix when it finds an AMD GPU during install.
{

  hardware.amdgpu.initrd.enable = true;

  services.xserver.videoDrivers = [ "amdgpu" ];

  environment.systemPackages = [ pkgs.amdgpu_top ];

  environment.sessionVariables = {
	LIBVA_DRIVER_NAME = "radeonsi";
  };
}
