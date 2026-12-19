
autoload -Uz compinit; compinit
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export ZSH=$HOME/.oh-my-zsh

export TERM="xterm-256color"
# export TERM="xterm-kitty"

# Set name of the theme to load. Optionally, if you set this to "random"
# it'll load a random theme each time that oh-my-zsh is loaded.
# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
# ZSH_THEME="powerlevel10k/powerlevel10k"
#
eval "$(oh-my-posh init zsh --config $HOME/.config/oh-my-posh/config.toml)"

DEFAULT_USER="colomain"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git docker docker-compose extract sudo wd zsh-autosuggestions z direnv scala redis-cli sbt emoji virtualenv python) 

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"
#Integració ssh amb gnome keyring
#eval $(/usr/bin/gnome-keyring-daemon --start --components=pkcs11,secrets,ssh)
export SSH_AUTH_SOCK
# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# export JAVA_HOME=/opt/jdk/current
# export GRAALVM_HOME=/opt/graalvm/current
# export JDK_HOME=/opt/jdk/current
export PATH=$PATH:/usr/sbin:~/bin:/usr/local/bin:~/.i3/scripts:~/.i3/scripts/i3ass:/opt/activator/bin:/opt/sbt/current/bin:/opt/mssql-tools/bin:$JAVA_HOME/bin:$CONSCRIPT_HOME/bin:/opt/mssql-tools/bin:/media/data/opt/apache-cassandra-3.11.0/bin:/home/jmmartinez/Projects/other/cbt:/opt/phantomjs-2.1.1-linux-x86_64/bin:~/.bloop:/opt/apache-jmeter/current/bin:/opt/apache-kafka/current/bin:/opt/apache-maven/current/bin:~/.cargo/bin:/opt/balena-cli:/opt/netbeans/current/bin:/home/jmmartinez/.local/share/JetBrains/Toolbox/scripts:/home/linuxbrew/.linuxbrew/bin
export PATH="$PATH:/home/jmmartinez/.local/share/JetBrains/Toolbox/scripts"
export PATH="$PATH:/home/jmmartinez/.cache/scalacli/local-repo/bin/scala-cli"
export PATH="$HOME/.jenv/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH=$PATH:/usr/local/go/bin
export JAVA_OPTS="$JAVA_OPTS -Dscala.color" 
# export SBT_OPTS="$SBT_OPTS $JAVA_OPTS -Dsbt.jse.engineType=Node -Dsbt.jse.command=$(which node)"
export LC_TIME=es_ES.UTF-8
export RANGER_LOAD_DEFAULT_RC=FALSE
export FLYCTL_INSTALL="/home/jmmartinez/.fly"
export PATH="$FLYCTL_INSTALL/bin:$PATH"
export PATH="$HOME/.local/share/bob/nvim-bin:$PATH"
export PATH="$HOME/bin/hurl-7.0.0-x86_64-unknown-linux-gnu/bin:$PATH"
export PATH="$PATH:$HOME/.local/share/coursier/bin"

# alias sbt='/opt/sbt/current/bin/sbt'
# alias ls='ls --color=auto'
alias ls='eza -al --long --header --color=always --group-directories-first'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias REPLesent='scala -Dscala.color -language:_ -nowarn -i REPLesent.scala'
alias tw='timew'

alias cp='rsync -ae ssh'
alias cpv='rsync -vhae ssh --progress'
alias cpa='rsync -vhae ssh --progress --append'

alias b="bloop"
alias bp='b projects'
alias bi='export BLOOP_ENABLED=true; sbt bloopInstall'
alias bim='mill --import ivy:com.lihaoyi::mill-contrib-bloop: mill.contrib.bloop.Bloop/install'
alias compile='b compile $(bp | head -n 1)'
alias run='b run $(bp | head -n 1)'
alias t='b test $(bp | head -n 1)'
alias clean='b clean $(bp | head -n 1) --propagate'

alias br='bloop run'
alias bt='bloop test'
alias bc='bloop compile'
alias bcl='bloop clean'
alias tcore='bloop test core'
alias wrun='sbt wrun'
alias rweb='sbt wrun'
alias tweb='bloop test web'
alias srun='kport 2555; bloop run system -m ApplicationMain -- -J-Dconfig.file=../system/src/main/resources/system.conf'
alias prun='kport 2553; bloop run pri -- -J-Dconfig.file=../pri/src/main/resources/pri.conf'
alias tall='bloop test core system pri web'

alias bitacora="\vim ~/Dropbox/Documentos/Jose/bitacora.md"
alias nvim-lazy='NVIM_APPNAME="nvim-lazyvim" nvim'
alias nvim-nvchad='NVIM_APPNAME="nvim-nvchad" nvim'
alias nvim-astro='NVIM_APPNAME="nvim-astro" nvim'
alias nvim-min='NVIM_APPNAME="nvim-minimal" nvim'
alias nvim-bare='NVIM_APPNAME="nvim-bare" nvim'
alias vim="nvim-nvchad"
alias cc="calcurse"
alias sbtn="/opt/sbt/current/bin/sbtn-x86_64-pc-linux"
alias egrep="grep -E"
alias cat="batcat"
alias docker-compose="docker compose"

alias i3config="vim ~/.config/i3/config"

export DOCKER_COMPOSE_FILE="docker-compose-acceptance.yml"
export APP_DIR="/home/sbtuser"
export AE="acceptance-executor"
export DC="docker-compose -f $DOCKER_COMPOSE_FILE"
export DC_EXEC="$DC exec -T -u sbtuser -w $APP_DIR"


# function rcp() { rsync -rahP --modify-window=1 "$@" }
# function rmv() { rsync -rahP --modify-window=1 --prune-empty-dirs --remove-sent-files "$@" }
# compdef _cp rcp rmv

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

PATH="/home/jmmartinez/perl5/bin${PATH:+:${PATH}}"; export PATH;
PERL5LIB="/home/jmmartinez/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="/home/jmmartinez/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"/home/jmmartinez/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=/home/jmmartinez/perl5"; export PERL_MM_OPT;

autoload -U compinit
fpath=($HOME/.bloop/zsh $fpath)
compinit

eval "$(direnv hook zsh)"

path=($path /home/jmmartinez/.sbt/1.0/bin)

# Bleep managed
fpath=("/home/jmmartinez/.config/bleep/zsh" $fpath)
compinit

# Bleep managed

# bun completions
[ -s "/home/jmmartinez/.bun/_bun" ] && source "/home/jmmartinez/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

eval "$(jenv init -)"


source ~/.zsh/completion/scalingo_complete.zsh
source ~/.artifactory.zsh
source ~/.anthropic.zsh

# fnm
FNM_PATH="/home/jmmartinez/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="/home/jmmartinez/.local/share/fnm:$PATH"
  eval "`fnm env`"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

[[ ! -f ~/.zsh/dirsh.zsh ]] || source ~/.zsh/dirsh.zsh

# Turso
export PATH="$PATH:/home/jmmartinez/.turso"

export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"

# opencode
export PATH=/home/jmmartinez/.opencode/bin:$PATH

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
export PATH="$HOME/.local/bin:$PATH"

# Added by codebase-memory-mcp install
export PATH="/home/jmmartinez/.local/bin:$PATH"


# pnpm
export PNPM_HOME='/home/jmmartinez/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Fix backspace deleting two characters.
# Ghostty sends ^? (DEL) which matches terminfo (kbs=^?). Kitty & Alacritty send ^H (BS).
# Set stty erase to ^? so Ghostty's backspace is consumed by the line driver (1 deletion).
# Bind ^H in zle so Kitty/Alacritty backspace is handled once by the shell (1 deletion).
# Backspace code must match what the terminal sends.
# ghostty sends ^? (DEL) by default; alacritty is configured to send ^? too.
# Never bind both codes — that causes the double-delete.
stty erase $'\177' 2>/dev/null
bindkey '^?' backward-delete-char
bindkey '^[[3~' delete-char



[[ -f ~/.secrets.zsh ]] && source ~/.secrets.zsh  # untracked secrets
