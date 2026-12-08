{ config, pkgs, ... }:

# NVIDIA RTX 50-series | Open Kernel.
# install.sh writes gpu.nix when it finds an NVIDIA GPU.
{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
	modesetting.enable = true;
	open = true;
	nvidiaSettings = true;
	powerManagement.enable = true; # preserve VRAM across suspend/resume
	package = config.boot.kernelPackages.nvidiaPackages.latest;
  };

  hardware.graphics.extraPackages = [ pkgs.nvidia-vaapi-driver ];

  environment.systemPackages = [ pkgs.nvtopPackages.nvidia ];

  environment.sessionVariables = {
	LIBVA_DRIVER_NAME = "nvidia";
	__GLX_VENDOR_LIBRARY_NAME = "nvidia";
	NVD_BACKEND = "direct";
  };
}
