{ pkgs, ... }: {
	programs = {
		fzf.enable = true;
		zoxide.enable = true;
		fd.enable = true;
		ripgrep.enable = true;
		ripgrep-all.enable = true;

		uv.enable = true;
		ruff.enable = true;
		npm.enable = true;
		pandoc.enable = true;

		direnv = {
			enable = true;
			nix-direnv.enable = true;
		};

		devenv = {
			enable = true; # see https://github.com/zed-industries/zed/discussions/35996
			enableFishIntegration = false;	# slow? use eval "$(devenv direnvrc)" && use devenv
			enableZshIntegration = false;
		};

		mise = {
			enable = true; # see https://github.com/zed-industries/extensions/pull/8073
			mutableSettings = true;
			enableFishIntegration = true;
			enableZshIntegration = true;
		};

		nix-your-shell = {
			enable = true;
			nix-output-monitor.enable = true;
		};

		nh = {
			enable = true;
			flake = if pkgs.stdenv.hostPlatform.isDarwin then "/Users/karan/Documents/code/nixconf" else "/home/karan/nixconf";
			clean = {
				enable = true;
				dates = "daily";
			};
		};
	};
}
