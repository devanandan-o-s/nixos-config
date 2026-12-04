{ pkgs, ... }:
let
  ohMyZshTree = pkgs.runCommand "oh-my-zsh-tree" { } ''
    cp -r ${pkgs.oh-my-zsh}/share/oh-my-zsh $out
    chmod -R u+w $out
    mkdir -p $out/custom/plugins/zsh-autosuggestions \
             $out/custom/plugins/zsh-syntax-highlighting \
             $out/custom/themes
    echo 'source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh' \
      > $out/custom/plugins/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh
    echo 'source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh' \
      > $out/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh
    ln -s ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k $out/custom/themes/powerlevel10k
  '';
in
{
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
    promptInit = "";
    shellInit = ''
      export ZSH_CACHE_DIR="$HOME/.cache/oh-my-zsh"
      mkdir -p "$ZSH_CACHE_DIR/completions"
    '';
  };

  environment.etc."oh-my-zsh".source = ohMyZshTree;
}
