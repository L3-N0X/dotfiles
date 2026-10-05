# Per-host overrides, keyed by hostname (/etc/hostname).
# Hosts not listed here get the defaults from home.nix.
#
#   theme = { seed = "#rrggbb"; type = "scheme-tonal-spot"; };  # matugen seed color
#   theme = null;                                               # don't run matugen
#   packages = pkgs: [ pkgs.htop ];                             # extra packages
{
  # Desktop: matugen is driven by the wallpaper (quickshell), never by a seed.
  VICTUS-CACHYOS = {
    theme = null;
  };

  # example-server = {
  #   theme.seed = "#7dc4e4";
  # };
}
