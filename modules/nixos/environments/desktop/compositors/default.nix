# Wayland Display Servers
{ ... }: {
  imports = [
    ./gamescope.nix # SteamOS Wayland Compositor
    ./niri.nix # Scrollable-Tiling Wayland Compositor
    ./umbriel.nix # Wayland Compositor
  ];
}
