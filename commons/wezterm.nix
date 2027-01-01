{
	programs.wezterm = {
		enable = false;
		extraConfig = builtins.readFile ../config/wezterm/wezterm.lua;
	};
}
