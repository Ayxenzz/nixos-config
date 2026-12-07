{ config, pkgs, inputs, ... }:

{
	imports = [
		../../modules/home-manager/shell/bash.nix
		../../modules/home-manager/terminal/default.nix
		../../modules/home-manager/packages/default.nix
		../../modules/home-manager/desktop/mango.nix
		../../modules/home-manager/desktop/fuzzel.nix
		../../modules/home-manager/browser/firefox.nix
		../../modules/home-manager/browser/brave-origin.nix
	];

	home.username = "ban";
	home.homeDirectory = "/home/ban";
	programs.git.enable = true;
	home.stateVersion = "26.05";

	home.packages = with pkgs; [
		git
	];
}
