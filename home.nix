{ config, pkgs, inputs, ... }:

{
	imports = [
		./modules/home-manager/shell/bash.nix
		./modules/home-manager/terminal/default.nix
		inputs.mango.hmModules.mango
		./modules/home-manager/browser/firefox.nix
		./modules/home-manager/browser/brave-origin.nix
	];

	home.username = "ban";
	home.homeDirectory = "/home/ban";
	programs.git.enable = true;
	home.stateVersion = "26.05";

	wayland.windowManager.mango.enable = true;
	xdg.configFile."mango" = {
		source = config.lib.file.mkOutOfStoreSymlink "/home/ban/nixos-dotfiles/config/mango/";
		recursive = true;
	};

	home.packages = with pkgs; [
		vim
		git
		fuzzel
		btop
		unzip
		tree
	];
}
