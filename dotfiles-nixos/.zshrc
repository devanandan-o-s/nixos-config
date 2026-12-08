
# Enable Powerlevel10k instant prompt.
# Keep this near the top of ~/.zshrc.
#if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
#fi

# Oh My Zsh

export ZSH="/etc/oh-my-zsh"
DISABLE_AUTO_UPDATE="true"
ZSH_COMPDUMP="${XDG_CACHE_HOME:-$HOME/.cache}/.zcompdump-${HOST}-${ZSH_VERSION}"

# Theme
ZSH_THEME="powerlevel10k/powerlevel10k"

# Plugins
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Load Oh My Zsh
source "$ZSH/oh-my-zsh.sh"

# Qt 6 theme configuration
export QT_QPA_PLATFORMTHEME=qt6ct

# User-local executables (including Antigravity CLI)
export PATH="$HOME/.local/bin:$PATH"

# Zoxide: use zoxide when running cd
eval "$(zoxide init --cmd cd zsh)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

alias upd="nh os switch -u"
alias build="nh os switch"

alias ls='eza --icons auto'
alias n='/run/current-system/sw/bin/nvim'
