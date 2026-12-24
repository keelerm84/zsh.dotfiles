command -v nvim > /dev/null && export EDITOR=nvim || export EDITOR=vim
command -v nvim > /dev/null && export MANPAGER="$EDITOR +Man!" || export MANPAGER="vim -c MANPAGER -"

export SAM_CLI_TELEMETRY=0
export DOTNET_CLI_TELEMETRY_OPTOUT=1
export MLDOTNET_CLI_TELEMETRY_OPTOUT=1

export MYSQL_PS1="mysql  \d  \R:\m:\s  "
export VIRTUAL_ENV_DISABLE_PROMPT=1
export BAT_THEME="Solarized (dark)"

export TERM=${TERM:-xterm-256color}
export LANG=en_US.UTF-8

# gruvbox-material soft, to match kitty. bg+ marks the selected line.
export FZF_DEFAULT_OPTS='
    --color fg:#a89984,bg:-1,hl:#d8a657,fg+:#d4be98,bg+:#45403d,hl+:#e78a4e
    --color info:#928374,prompt:#a9b665,spinner:#d3869b,pointer:#e78a4e,marker:#a9b665
    --color header:#7daea3,border:#5a524c,separator:#5a524c,gutter:-1
'
export FZF_CTRL_R_OPTS="--inline-info --exact"

command -v dircolors > /dev/null && eval "$(dircolors ~/.dircolors)"

export ANDROID_HOME="$HOME/Android/Sdk"

paths=(
  "/usr/local/go/bin"
  "/usr/share/dotnet"
  "/var/lib/snapd/snap/bin/"
  "$HOME/.asdf/shims"
  "$HOME/.bin"
  "$HOME/.cabal/bin"
  "$HOME/.cargo/bin"
  "$HOME/.cask/bin/"
  "$HOME/.fzf/bin"
  "$HOME/.ghcup/bin"
  "$HOME/go/bin"
  "$HOME/.local/bin"
  "$HOME/.local/share/JetBrains/Toolbox/scripts/"
  "$HOME/.local/share/nvim/mason/bin/"
  "$HOME/.pub-cache/bin"
  "$HOME/.yarn/bin"
  "$ANDROID_HOME/platform-tools/"
  "$ANDROID_HOME/emulator/"
  "$ANDROID_HOME/cmdline-tools/latest/bin/"
)

for p ("$paths[@]") [[ -e "$p" ]] && export PATH="$p:$PATH"

if [ -e "$HOME/code/golang" ]; then
  export GOPATH="$HOME/code/golang"
  export PATH="$GOPATH/bin:$PATH"
fi

[ -e /opt/asdf-vm/asdf.sh ] && . /opt/asdf-vm/asdf.sh
command -v rbenv > /dev/null && eval "$(rbenv init -)"

export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
command -v pyenv >/dev/null && eval "$(pyenv init -)"
command -v mise >/dev/null && eval "$(mise activate zsh)"

[[ ! -r $HOME/.opam/opam-init/init.zsh ]] || source $HOME/.opam/opam-init/init.zsh  > /dev/null 2> /dev/null
[[ -s $HOME/.tmuxinator/scripts/tmuxinator ]] && . $HOME/.tmuxinator/scripts/tmuxinator || true
[[ -f $HOME/.homesick/repos/homeshick/homeshick.sh ]] && . $HOME/.homesick/repos/homeshick/homeshick.sh || true
