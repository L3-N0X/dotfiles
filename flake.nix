{
  description = "Portable shell environment (zsh, tmux, nvim, ...) via home-manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixpkgs, home-manager, ... }:
    let
      lib = nixpkgs.lib;
      forAllSystems = lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];

      mkHome =
        {
          system,
          username,
          homeDirectory,
          hostname ? "",
          dotfilesDir ? "${homeDirectory}/dotfiles",
        }:
        home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system};
          extraSpecialArgs = {
            inherit dotfilesDir;
            host = (import ./nix/hosts.nix).${hostname} or { };
          };
          modules = [
            ./nix/home.nix
            { home = { inherit username homeDirectory; }; }
          ];
        };

      # Reads user/host from the environment, so it needs `--impure`.
      # This is what lets a fresh clone switch on any machine without edits.
      env = builtins.getEnv;
      hostnameFile = /etc/hostname;
    in
    {
      lib = { inherit mkHome; };

      homeConfigurations.default = mkHome {
        system = builtins.currentSystem;
        username = if env "USER" != "" then env "USER" else baseNameOf (env "HOME");
        homeDirectory = env "HOME";
        hostname = lib.optionalString (builtins.pathExists hostnameFile) (
          lib.trim (builtins.readFile hostnameFile)
        );
        dotfilesDir = if env "DOTFILES_DIR" != "" then env "DOTFILES_DIR" else "${env "HOME"}/dotfiles";
      };

      # Pinned home-manager CLI, used by bootstrap.sh: `nix run .#home-manager`
      packages = forAllSystems (system: {
        home-manager = home-manager.packages.${system}.home-manager;
      });

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
