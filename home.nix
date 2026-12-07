{ config, pkgs, inputs, ... }:

{
	imports = [
		./modules/home-manager/shell/bash.nix
		./modules/home-manager/terminal/default.nix
		inputs.mango.hmModules.mango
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


	home.sessionVariables = {
		MOZ_ENABLE_WAYLAND = "1";
	};
	programs.firefox = {
		enable = true;
		profiles.default = {
			id = 0;
			name = "default";
			path = "rzx7kzj1.default";
			isDefault = true;
			settings = {
				"browser.tabs.unloadOnLowMemory" = true;
				"browser.low_commit_space_threshold_mb" = 400;
				"browser.cache.disk.enable" = false;
				"browser.cache.memory.enable" = true;
				"browser.cache.memory.capacity" = 131072;
				"browser.sessionstore.interval" = 60000;
				"dom.ipc.processCount" = 4;
				"media.ffmpeg.vaapi.enabled" = true;
				"gfx.webrender.all" = true;
			};
		};
	};

	programs.chromium = {
		enable = true;
		package = pkgs.brave-origin;
		commandLineArgs = [
			"--ozone-platform-hint=auto"
		];
	};
}
