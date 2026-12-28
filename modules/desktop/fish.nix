{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    starship
    fzf
    zoxide
    eza
  ];

  programs.fish = {
    enable = true;

    # Aliases
    shellAliases = {
      # General
      #c = "clear";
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
      gs = "git status --short";
      ga = "git add .";
      gc = "git commit";
      gp = "git push origin main";
      gl = "git log --oneline --graph --decorate";
      gd = "git diff";

      # Editors
      v = "nvim";
      c = "code";
      z = "zeditor -n";

      # NixOS
      build = "nh os switch";
      testbuild = "nh os test";
      upd = "nh os switch -u";
      clean = "sudo nix-collect-garbage -d";
    };

    interactiveShellInit = ''
      # General
      set -g fish_greeting ""

      function code
        command code $argv 2>/dev/null
      end
      # Uncomment to enable Vim-style bindings
      # fish_vi_key_bindings

      # Cursor styles
      set -g fish_cursor_default block
      set -g fish_cursor_insert line
      set -g fish_cursor_replace_one underscore
      set -g fish_cursor_visual block

      # Environment
      set -gx EDITOR code
      set -gx VISUAL code
      set -gx PAGER less
      set -gx LESS -R

      fish_add_path ~/.local/bin

      # Hide Python venv in prompt (Starship/prompt handles it)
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

      if status is-interactive
        # fzf keybindings & completion
        if command -q fzf
          fzf --fish | source
        end

        # Smart cd replacement (keeps .., ..., .... working)
        if command -q zoxide
          zoxide init --cmd cd fish | source
        end

        # Starship prompt
        starship init fish | source
      end
    '';

    shellFunctions = {
      mkcd = {
        body = ''
          if test (count $argv) -eq 0
              echo "Usage: mkcd <directory>"
              return 1
          end

          mkdir -p -- $argv[1]
          and cd -- $argv[1]
        '';
      };

      extract = {
        body = ''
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
  };
}