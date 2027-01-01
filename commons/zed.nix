{
	programs.zed-editor = {
		enable = true;

		userSettings = {
			hard_tabs = true;
			tab_size = 2;
			ssh_connections = [{
				host = "arch";
				args = [];
				projects = [{
					paths = [
						"/home/karan/nixconf"
					];
				}];
			}];
			scrollbar.show = "never";
			soft_wrap = "editor_width";
			relative_line_numbers = "enabled";
			which_key.enabled = true;
			terminal.shell.program = "fish";
			base_keymap = "Zed";
			telemetry = {
				diagnostics = false;
				metrics = false;
			};
			title_bar.show_sign_in = false;
			lsp.tinymist.settings = {
				exportPdf = "onSave";
				outputPath = "$root/$name";
			};
			edit_predictions = {
				provider = "ollama";
				ollama = {
					model = "zeta2:latest";
					prompt_format = "zeta2_1";
					api_url = "http://arch.falcon-court.ts.net:11434";
					max_output_tokens = 256;
				};
			};
		};

		extensions = [
			"catppuccin-blur" "macos-classic" "jetbrains-themes" "ultimate-dark-neo"
	    "fish" "git-firefly" "html" "lua" "make" "just" "nix" "toml"
	    "latex" "ltex" "typst"
		];
	};
}
