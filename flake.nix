{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.muralhaplays-nixos = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/muralhaplays-nixos/default.nix ];
    };
  };
}
