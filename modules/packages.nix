{ pkgs, lib, zen-browser, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [ "openssl-1.1.1w" ];

  environment.systemPackages = with pkgs; [
    git
    neovim
    claude-code
    ghostty
    vscode
    zen-browser.packages.${pkgs.system}.default
    zed-editor
    sublime4
  ];

  programs.firefox.enable = true;
}
