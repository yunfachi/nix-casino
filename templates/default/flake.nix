{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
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
    {
      nixosConfigurations.my-machine = inputs.nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = map inputs.nix-casino.lib.snake_import [ ./configuration.nix ];
      };
    };
}
