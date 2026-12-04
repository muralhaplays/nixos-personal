{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
  inputs.zen-browser.url = "github:0xc000022070/zen-browser-flake";

  outputs = { self, nixpkgs, zen-browser, ... }: {
    nixosConfigurations.muralhaplays-nixos = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit zen-browser; };
      modules = [ ./hosts/muralhaplays-nixos/default.nix ];
    };
  };
}
