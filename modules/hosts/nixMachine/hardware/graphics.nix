_: {
  hostModules.nixMachine.graphics = _: {
    # AMD and Intel use the default kernel and Mesa drivers.

    # NVIDIA
    # Uncomment to enable NVIDIA drivers on this host.
    # services.xserver.videoDrivers = ["nvidia"];

    # Use proprietary kernel modules for older NVIDIA GPUs.
    # hardware.nvidia.open = false;
  };
}
