
{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    # Install Tide declaratively
    plugins = [
      {
        name = "tide";
        src = pkgs.fishPlugins.tide;
      }
    ];

    # Aliases
    shellAliases = {
      # General
      c = "clear";
      q = "exit";
      h = "history";
      grep = "grep --color=auto";

      # Navigation
      ".." = "cd ..";
      "..." = "cd ../..";
      "...." = "cd ../../..";

      # File listing
      ls = "eza --icons auto";

      # Git
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git log --oneline --graph --decorate";
      gd = "git diff";

      # Editors
      v = "nvim";
      vim = "nvim";

      # NixOS
      rebuild = "nh os switch";
      testbuild = "nh os test";
      upd = "nh os switch -u";
      clean = "sudo nix-collect-garbage -d";
    };

    interactiveShellInit = ''
      # General
      set -g fish_greeting ""

      # Uncomment to enable Vim-style bindings
      # fish_vi_key_bindings

      # Cursor styles
      set -g fish_cursor_default block
      set -g fish_cursor_insert line
      set -g fish_cursor_replace_one underscore
      set -g fish_cursor_visual block

      # Environment
      set -gx EDITOR nvim
      set -gx VISUAL nvim
      set -gx PAGER less
      set -gx LESS -R

      fish_add_path ~/.local/bin

      # Tide / Python virtual environment
      set -g VIRTUAL_ENV_DISABLE_PROMPT true

      # Syntax highlighting
      set -g fish_color_normal normal
      set -g fish_color_command cyan
      set -g fish_color_keyword magenta
      set -g fish_color_quote yellow
      set -g fish_color_redirection brblue
      set -g fish_color_end brmagenta
      set -g fish_color_error red
      set -g fish_color_param normal
      set -g fish_color_comment brblack
      set -g fish_color_autosuggestion brblack
      set -g fish_color_operator brcyan
      set -g fish_color_escape brcyan
      set -g fish_color_selection --background=brblack
      set -g fish_pager_color_completion normal
      set -g fish_pager_color_description brblack

      # ==========================================
      # Tide configuration
      # ==========================================

      # Left prompt
      set -g tide_left_prompt_items pwd git newline character
      set -g tide_left_prompt_frame_enabled false
      set -g tide_left_prompt_prefix ""
      set -g tide_left_prompt_suffix " "
      set -g tide_left_prompt_separator_diff_color " "
      set -g tide_left_prompt_separator_same_color " "

      # Right prompt
      set -g tide_right_prompt_items status cmd_duration context jobs nix_shell
      set -g tide_right_prompt_frame_enabled false
      set -g tide_right_prompt_prefix " "
      set -g tide_right_prompt_suffix ""
      set -g tide_right_prompt_separator_diff_color " "
      set -g tide_right_prompt_separator_same_color " "

      # Prompt layout
      set -g tide_prompt_add_newline_before true
      set -g tide_prompt_pad_items false
      set -g tide_prompt_min_cols 34
      set -g tide_prompt_transient_enabled false
      set -g tide_prompt_icon_connection " "
      set -g tide_prompt_color_frame_and_connection 6C6C6C

      # Directory colors
      set -g tide_pwd_color_anchors 00AFFF
      set -g tide_pwd_color_dirs 0087AF
      set -g tide_pwd_color_truncated_dirs 8787AF

      # Git colors
      set -g tide_git_color_branch 5FD700
      set -g tide_git_color_dirty D7AF00
      set -g tide_git_color_conflicted FF0000
      set -g tide_git_color_staged D7AF00
      set -g tide_git_color_untracked 00AFFF
      set -g tide_git_color_upstream 5FD700

      # Prompt character
      set -g tide_character_color 5FD700
      set -g tide_character_color_failure FF0000
      set -g tide_character_icon "❯"
      set -g tide_character_vi_icon_default "❮"
      set -g tide_character_vi_icon_replace "▶"
      set -g tide_character_vi_icon_visual "V"

      # Command duration
      set -g tide_cmd_duration_threshold 3000
      set -g tide_cmd_duration_decimals 0

      # Context
      set -g tide_context_always_display false

      # Status
      set -g tide_status_color 5FAF00
      set -g tide_status_color_failure D70000

      # Vi mode colors
      set -g tide_vi_mode_color_default 949494
      set -g tide_vi_mode_color_insert 87AFAF
      set -g tide_vi_mode_color_replace 87AF87
      set -g tide_vi_mode_color_visual FF8700
    '';

    # Custom Fish functions
    functions = {
      mkcd = ''
        if test (count $argv) -eq 0
            echo "Usage: mkcd <directory>"
            return 1
        end

        mkdir -p -- $argv[1]
        and cd -- $argv[1]
      '';

      extract = ''
        if test (count $argv) -eq 0
            echo "Usage: extract <archive>"
            return 1
        end

        switch $argv[1]
          case '*.tar.gz' '*.tgz'
            tar -xzf $argv[1]

          case '*.tar.bz2'
            tar -xjf $argv[1]

          case '*.tar.xz'
            tar -xJf $argv[1]

          case '*.tar'
            tar -xf $argv[1]

          case '*.zip'
            unzip $argv[1]

          case '*.7z'
            7z x $argv[1]

          case '*'
            echo "Unsupported archive format"
            return 1
        end
      '';
    };
  };

  users.defaultUserShell = pkgs.fish;
}

