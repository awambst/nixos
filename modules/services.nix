{ pkgs, ... }:
{
  services.actkbd = {
    enable = true;
  };

  services.pulseaudio.enable = false;
  services.pulseaudio.support32Bit = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    wireplumber.enable = true;
    alsa.support32Bit = true;
  };

  #USBs
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  services.tailscale.enable = false;
}
