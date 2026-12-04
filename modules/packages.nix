{ pkgs, lib, zen-browser, ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [ "claude-code" ];

  environment.systemPackages = with pkgs; [
    git
    neovim
    claude-code
    ghostty
    vscode
    zen-browser.packages.${pkgs.system}.default
    zed-editor
  ];

  programs.firefox.enable = true;
}
