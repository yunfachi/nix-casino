{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nix-casino.url = "github:yunfachi/nix-casino";
  };

  outputs =
    inputs':
    let
      inputs = inputs' // {
        nixpkgs = inputs'.nixpkgs // {
          lib = inputs'.nixpkgs.lib.extend (_: prev: inputs'.nix-casino.lib.snakify_attrs { target = prev; });
        };
      };
    in
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      imports = map inputs.nix-casino.lib.snake_import [ ./module.nix ];
    };
}
