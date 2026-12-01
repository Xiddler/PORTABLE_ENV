#  Toshiba .zshrc
#  the .zshrc file is read when starting new interactive shell
#
# set initial shell level
export INIT_SHELL_LEVEL=$SHLVL
#
#  For use of tramp on doom emacs on Windows
# [[ $TERM == "dumb" ]] && unsetopt zle && PS1='$ ' && return
source ~/.zsh_aliases

# DO NOT TRACK — per https://donottrack.sh/
export DO_NOT_TRACK=1

#  XDG Base Directory Specification
XDG_CONFIG_HOME="/home/donagh/.config"
XDG_CACHE_HOME="/home/donagh/.cache"
# $XDG_DATA_HOME=".local/share"
# $XDG_RUNTIME_DIR is provided by your system  Toshiba --> /run/user/1000

# Go straight to tmux -- but from 2024-09-13 see tmuxp config at $HOME/.tmuxp/mydailysession.yaml

# tmux attach-session -t tdaily-0
# tmux attach-session -t mydailysessions
# tmuxp load $HOME/.tmuxp/mydaily6tabsession.yaml 

# tmuxp load /home/donagh/.tmuxp/my-6-daily-tabs.yaml
# 2025-07-23 — seems I need to source this file after ssh-ing from Windows Powershell; that usen't be the case;
# tmux attach-session -t my-6-daily-tabs
# attach only if tmux NOT already running
# if [[ ! tmux ]] ; then
#     tmux attach-session -t my-6-daily-tabs
# else 
#     tmuxp load $HOME/.tmuxp/mydaily6tabsession.yaml 
# fi

#########################################################
#                     HISTORY
#########################################################

export HISTFILE=$HOME/.zhistory
# export HISTFILE=$HOME/.zsh_history
export HISTSIZE=99999 
export HISTFILESIZE=99999
export SAVEHIST=1000

setopt SHARE_HISTORY # uses same history for all sessions
setopt HIST_IGNORE_SPACE # don't save in .zhistory if there's an initial space
setopt HIST_IGNORE_DUPS
setopt inc_append_history
# time and date data added to zsh history
setopt extendedhistory 
# setopt appendhistory
# shopt -s cmdhist
# shopt -s histappend  # Append to history instead of overwriting
# PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"
   
   
   
# Consider using some /all of the following — added 2025-02-17

  # Ensure history is written after every command, allowing it to persist across sessions
   # shopt -s histappend  # Append to history instead of overwriting
   # PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

   # Set the history size (adjust as needed)
   # HISTSIZE=50000   # Number of commands kept in memory

   # HISTFILESIZE=1000000  # Number of commands kept in the history file

   # Add timestamps to history (format: YYYY-MM-DD HH:MM:SS)
   # HISTTIMEFORMAT="%Y-%m-%d %H:%M:%S "

   # Ignore duplicate and space-prefixed commands
# HISTCONTROL=ignoredups:ignorespace

   # Save multi-line commands as a single entry

   # Allow history expansion with Ctrl + R
   # bind '"\e[A":history-search-backward'
   # bind '"\e[B":history-search-forward'

# END HISTORY CONFIG
#########################################################



######################################
# emax on WSL auto
# if [ $TTY="/dev/pts/1" ]; then
# emax
# fi;
#
#
#####################################################
# Powerlevel10k Prompt
#####################################################

# Note: ( 2024-06-07 ) It seems powerlevel10k is no longer maintained. Consider using oh-my-posh (which I am using on Windows).

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  # source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi
# typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

#####################################################

#####################################################
# DROPBOXD - START
#####################################################
# Dropbox on Toshiba - to ensure dropbod runs after a reboot
echo "Did you just reboot? Check dropboxd is running... ->% PS drobboxd OR ->% psd "
echo " \n
# Dropbox
echo fs.inotify.max_user_watches=100000 | sudo tee -a /etc/sysctl.conf; sudo sysctl -p
# and
nohup ~/.dropbox-dist/dropboxd&
"

# echo "Rem: I changed cd to act like zoxide z"
# TRY THIS here
# echo fs.inotify.max_user_watches=100000 | sudo tee -a /etc/sysctl.conf; sudo sysctl -p
# sleep 5
# nohup ~/.dropbox-dist/dropboxd&
# OR TRY
# in crontab -e
# @reboot ~/.dropbox-dist/dropboxd
# END DROPBOXD
#####################################################

# zsh modules (optional)
# zrof zsh profiler
# Zsh also ships with a profiler. Put this at the very top of your .zshrc:
# the following (uncommented line) allows profiling `zsh` to see what may be making it slow. NOTE: zprof needs to be uncommented at the last line too.
# https://mijndertstuij.nl/posts/life-is-too-short-for-a-slow-terminal/
zmodload zsh/zprof
# and this at the very bottom:
# zprof

# zmodload zsh/mathfunc
# allow math functionality - see che cli_calcs.md 
# USAGE: ->% (( a = sin(44) * 44 )) && echo $a → 0.7788847046

# NOTE: Aliases handled in .zsh_aliases or .bash_aliases

# issue with locale - added 2022-11-22


export LANGUAGE=en_US.UTF-8
export LANG=en_US.UTF-8
export LC_TIME=en_IE.UTF-8
export LC_CTYPE=en_US.UTF-8
export LC_MESSAGES=en_US.UTF-8
export LC_ALL=en_US.UTF-8


# It will set red for bold and blue for underlined. 
export LESS='-R --use-color -Dd+r$Du+b$'

# FUNCTEST - reached limit of 500 on 2025-08-07
# see .bashrc
# set -o functrace
# limit functest 1000

# POWERLEVEL - START 
# I have replaced this promt

# see End of This File 
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  # source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  # source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.

# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  # source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# cf. WARNING at zim-wiki LINUX:1Linux Live USB:01installed apps:zsh shell:ISSUES
# typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
#
# END POWERLEVEL section



# the following was imported from the Manjaro .zshrc installed on Jan 14 2022


# Source manjaro-zsh-configuration
# if [[ -e /usr/share/zsh/manjaro-zsh-config ]]; then
  # source /usr/share/zsh/manjaro-zsh-config
# fi
# Use manjaro zsh prompt
# if [[ -e /usr/share/zsh/manjaro-zsh-prompt ]]; then
  # source /usr/share/zsh/manjaro-zsh-prompt
# fi


# to disable the Toshiba touchpad
# xinput disable 12 (or 13 - check with $ xinput list)


# show italics in vim comments etc.  -- see .vimrc for this
# https://hobo.house/2017/07/17/using-italics-with-vim-in-your-terminal/
export TERM=xterm-256color
# xterm-256color-italic
# curl https://gist.githubusercontent.com/sadsfae/0b4dd18670639f7dce941a1b2a9e4e9e/raw/908b48e6b6370da0568be8d138966c60240a50dd/xterm-256color-italic.terminfo > xterm-256color-italic
# export TERM=xterm-256color-italic
# export TERM=xterm
# export TERM=xterm-256color-bold
# vivid https://github.com/sharkdp/vivid/
# export LS_COLORS="$(vivid generate molokai)"
# export LS_COLORS="$(vivid generate snazzy)"
# export LS_COLORS="$(vivid generate lava)"
# export LS_COLORS="$(vivid generate zenburn)"
export LS_COLORS="$(vivid generate catppuccin-mocha)"

# show machine
COMP=$(uname -a | cut -d' ' -f2)
comp() { echo $COMP }


# borg backup
# export BORG_PASSPHRASE='theboysoffairhill'

# Add zsh aliases.
if [ -f $HOME/.zsh_aliases ]; then
    source $HOME/.zsh_aliases
    # source $HOME/.profile
fi

# my vimrc
MYVIMRC=$HOME/.vimrc

# https://zsh.sourceforge.io/Doc/Release/Prompt-Expansion.html#Prompt-Expansion
# setopt PROMPT_PERCENT 


# refer to https://betterdev.blog/minimal-safe-bash-script-template/
# set -Eeou pipefail

# set Caps Lock key to Escape
# setxkbmap -option caps:escape
# setxkbmap -option caps:caps
#



# enable grc - for colorizing output
# source /etc/grc.zsh

# Path to your oh-my-zsh installation.
# export ZSH=/home/ubuntu/.oh-my-zsh
# export ZSH=$HOME/.oh-my-zsh

# to allow copying of arguments - of mv - using kk
autoload copy-earlier-word
# zle -N copy-earlier-word
# bindkey '^[,' copy-earlier-word # original
# bindkey 'kk' copy-earlier-word


## Set name of the theme to load. Optionally, if you set this to "random"
## it'll load a random theme each time that oh-my-zsh is loaded.
## See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
## ZSH_THEME="robbyrussell"
# ZSH_THEME="agnoster"
# ZSH_THEME="amuse_dm"
# ## ZSH_THEME="candy-kingdom"
# ZSH_THEME="crcandy_dm"
# to edit the above file go to: $HOME/.oh-my-zsh/themes/crcandy_dm.zsh-themes
## ZSH_THEME="powerlevel9k/powerlevel9k"


## Use modern completion system
#autoload -Uz compinit
#compinit
## Completion for kitty terminal
## kitty + complete setup zsh | source /dev/stdin

## Set list of themes to load
## Setting this variable when ZSH_THEME=random
## cause zsh load theme from this variable instead of
## looking in ~/.oh-my-zsh/themes/
## An empty array have no effect
## ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

## Uncomment the following line to use case-sensitive completion.
## CASE_SENSITIVE="true"

## Uncomment the following line to use hyphen-insensitive completion. Case
## sensitive completion must be off. _ and - will be interchangeable.
## HYPHEN_INSENSITIVE="true"

## Uncomment the following line to disable bi-weekly auto-update checks.
## DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=3

## Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

## Uncomment the following line to disable auto-setting terminal title.
## DISABLE_AUTO_TITLE="true"

## Uncomment the following line to enable command auto-correction.
#ENABLE_CORRECTION="true"

## Uncomment the following line to display red dots whilst waiting for completion.
#COMPLETION_WAITING_DOTS="true"

## Uncomment the following line if you want to disable marking untracked files
## under VCS as dirty. This makes repository status check for large repositories
## much, much faster.
## DISABLE_UNTRACKED_FILES_DIRTY="true"

## Uncomment the following line if you want to change the command execution time
## stamp shown in the history command output.
## The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
## HIST_STAMPS="mm/dd/yyyy"

## Would you like to use another custom folder than $ZSH/custom?
## ZSH_CUSTOM=/path/to/new-custom-folder

## oh-my-zsh plugins
#
## Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
## Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
## Example format: plugins=(rails git textmate ruby lighthouse)
## Add wisely, as too many plugins slow down shell startup.
## I am not using .oh-my-zsh so I am not using plugins at all? Let's turn off the following:
plugins=(
  # git
  # zsh-syntax-highlighting # built in to my current prompt p10k 
  # colored-man-pages
  fzf
  fd-find
  # extract
  # systemd
  # zoxide
)
# the following is a workaround to solve a problem with not going to vi-cmd-mode on "jk" on the CLI
# this seems to have gotten resolved somehow...
# Ans: zsh has bindings for vi on the CLI



# if [ -z "$_zsh_custom_scripts_loaded" ]; then
#   _zsh_custom_scripts_loaded=1
#   plugins+=(zsh-syntax-highlighting)
# fi


# User configuration
# To add a new path
# export PATH="your-dir:$PATH"
# "export" in included within the zsh PATH command - check if true
# added to include Zotero path 2020-02-19
# PATH="/home/donagh/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/donagh/.fzf/bin:/home/donagh/Applications/Zotero/Zotero_linux-x86_64:/home/donagh/.vim/pack/SuperMan/start/vim-superman/bin"

# PATH="$HOME/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/donagh/.fzf/bin:/home/donagh/Applications/Zotero/Zotero_linux-x86_64:/home/donagh/.vim/pack/SuperMan/start/vim-superman/bin:/home/donagh/.emacs.d/bin/:/home/donagh/.cargo/bin:/home/donagh/PORTABLE_ENV_tmp/:/opt/texlive/2020/bin/x86_64-linux/:/home/donagh/.emacs/bin:/home/donagh/go/bin:/home/donagh/Applications/shellmath/shellmath:/home/donagh/.mix:/run/media/donagh/01d4c077-4709-4b5b-9431-087bc9060d68/REPOSITORIES/maps/OSI_GridInQuest/GridInQuestII-Lin64-0100:/run/media/donagh/01d4c077-4709-4b5b-9431-087bc9060d68/REPOSITORIES/2programming/golang/vugu_stuff:/home/donagh/.local/bin/gron:/usr/local/texlive/2021/bin/x86_64-linux:/home/donagh/Applications/nushell/nu_0_60_0_linux/nushell-0.60.0:/home/donagh/.subuser/bin"
# Is this a good idea to have PATH defined here? 
#
PATH="/home/donagh/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin:/home/donagh/.fzf/bin:/home/donagh/Applications/Zotero/Zotero_linux-x86_64:/home/donagh/.vim/pack/SuperMan/start/vim-superman/bin:/home/donagh/.cargo/bin:/home/donagh/PORTABLE_ENV_tmp/:/home/donagh/go/bin:/home/donagh/Applications/shellmath/shellmath:/home/donagh/.mix:/run/media/donagh/01d4c077-4709-4b5b-9431-087bc9060d68/REPOSITORIES/maps/OSI_GridInQuest/GridInQuestII-Lin64-0100:/run/media/donagh/01d4c077-4709-4b5b-9431-087bc9060d68/REPOSITORIES/2programming/golang/vugu_stuff:/home/donagh/.local/bin/gron:/usr/local/texlive/2022/bin/x86_64-linux:/home/donagh/.subuser/bin:/home/donagh/.local/bin/cheat:/usr/sbin/bash:/home/donagh/.config/emacs/bin:/home/donagh/Applications/lc/lc:/home/donagh/Applications/pa_password_manager/pa:/home/donagh/PORTABLE_ENV/dotfiles/scripts/.scripts:/home/donagh/Applications/sheets_spreadsheet:/home/donagh/Applications/Dropbox_script"


# added unnecessary line

CDPATH='.:/home/donagh/DONAGHS/:/home/donagh/DONAGHS/personal/:/home/donagh/REPOS/:/home/donagh/PORTABLE_ENV/:/home/donagh/.config/'

# source /home/donagh/.local/bin/virtualenvwrapper.sh

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/rsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
# My aliases are in the file .zsh_aliases
# donaghs
autoload -U zmv # meaning zsh mv command
# You can then run zmv to rename files according to a pattern. Both the pattern and the replacement text need to be quoted so that they are passed-as is to the zmv function which will expand them in due course.
# zmv '^*.*' '$f.md'
#
# autocompletion
# this requires zhs-completions plugin to be installed
# autoload -U compinit; compinit
# https://mijndertstuij.nl/posts/life-is-too-short-for-a-slow-terminal/
# compinit is one of the most expensive things in a typical .zshrc. By default it does a security audit of every completion file, every single time you open a shell. 
# The fix is to only do the full run if the cache (.zcompdump) is older than 24 hours, and otherwise skip the check with -C:

autoload -Uz compinit
if [[ -n ~/.zcompdump(#qNmh-24) ]]; then
  compinit -C
else
  compinit
fi

# That glob qualifier (#qNmh-24) reads as "exists and was modified within the last 24 hours". 




autoload -U colors; colors

# In bash to use the vi editor
# set -o vi
setopt VI # what is this? Sets the line editort to vi. Also works: bindkey -v 
# next allows cd to dir without prepending cd
setopt autocd
setopt autolist # e.g.in $HOME directory -> %ls /DoTAB ie follow ls /Do With  TAB
setopt extendedglob # extended globbbing e.g. ls -d ^*.py excludes .py files
# only fools wouldn't do this ;-) 
export EDITOR="vim"
# export BROWSER="w3m"

# the following shortcut alias means that pressing enter after just a 
# file name with .md extension will automagically open it with vim. Hurrah!

# shortcuts for activating venvs. pb python basic
# git
# speedtest
# output time in words
# get latest hanging stuff
# CLI dictionary
# CLI dictionary

# bindkeys see also $ zle -al
# switches to the command mode
bindkey 'jk' vi-cmd-mode 
# cx for clear screen -- doesn't work perfectly
bindkey 'cx' clear-screen
bindkey 'xc' clear-screen
bindkey "jl" clear-screen # like Ctrl L

# binding a shortcut to a hardcoded string ; `jl` will now cd $HOME without needing to press <Enter> — for the win!
# zshzle bindkey - widgets
bindkey -s "j;" 'cd ^M'     # cd ~ without pressing Enter; cd to $HOME
bindkey -s "j'" 'cd - ^M'   # cd - without pressing Enter; cd to previous directory

# / for search shell history
# causes problems when entering / for filepaths

# hf for cd ~ 
# bindkey 'hf' cd $HOME && clear-screen # Now done in autokey as it automatically executes 

# for urxvt terminal emulator
# xrdb ~/.Xresources  # may need to be in my .bashrc file though
# TERM=xterm

# LS_COLORS
# enabled the following on 2022-03-20
# eval "`dircolors -b ~/.dir_colors`"
# eval "$(dircolors -b ~/.dir_colors)"

# cd  /media/ubuntu/3520-FD13/2programming_repository/IT_projects/Dashboard_personal/ && gunicorn render_todo:app

# POWERLINE 
# replaced by powerlevel10k
# see https://powerline.readthedocs.io/en/latest/usage/shell-prompts.html
# powerline statusline for zsh 2018-08-05
# Location: /usr/lib/python3.8/site-packages
# . {repository_root}/powerline/bindings/zsh/powerline.zsh
# . /usr/share/powerline/bindings/zsh/powerline.zsh

# powerline-daemon -q
# . /usr/lib/python3.8/site-packages/powerline/bindings/zsh/powerline.zsh
# fast file and directory autojump
# . /media/ubuntu/3520-FD13/compressed_utilities/zsh/z/z.sh



# MARKS
# export MARKPATH=$HOME/PORTABLE_ENV/MARKS/marks
# ln -s $HOME/PORTABLE_ENV/MARKS/marks $HOME/.marks

# mark() {
  # mkdir -p "$MARKPATH"; ln -s "$(pwd)" "$MARKPATH/$1"
# }

# unmark() {
  # rm -i "$MARKPATH/$1"
# }

# marks() {
  # ls -l "$MARKPATH" | sed 's/  / /g' | cut -d' ' -f9- | sed 's/ -/\t-/g' && echo
# }

# jump() {
  # cd -P "$MARKPATH/$1" 2>/dev/null || echo "No such mark: $1"
# }

#----- END MARKS 


# where the -U stands for unique, tells the shell that it should not add anything to $PATH if it's there already
typeset -U path

# grep hist
# histgrep() {
  # grep -r "$@" ~/.history
  # history | grep "$@"
  # }

# speaking clock in the terminal

##########################
#     ranger
##########################
# To stop ranger from loading both the default and your custom rc.conf,
#  please set the environment variable RANGER_LOAD_DEFAULT_RC to FALSE.
# # ranger default config file rc.conf 
export RANGER_LOAD_DEFAULT_RC=false

#############################
#        zoxide
#############################
# https://github.com/ajeetdsouza/zoxide

# zoxide - for directory jumping using z 
# 2024-05-11 - changed to make cd be 'z' instead 
# eval "$(zoxide init --cmd cd zsh)"
# reverted 2024-06-02
eval "$(zoxide init zsh)"


#############################
#        mcfly
#############################
# https://github.com/cantino/mcfly


# source /usr/share/doc/mcfly/mcfly.bash


# mcfly - for history Ctrl-R
eval "$(mcfly init zsh)"
export MCFLY_KEY_SCHEME=vim
# higher numbers weight toward shorter matches. Values in the 2-5 range get good results
export MCFLY_FUZZY=2


# options for mcfly
# export MCFLY_KEY_SCHEME=vim
# export MCFLY_FUZZY=2
# export MCFLY_INTERFACE_VIEW=TOP			[option BOTTOM]
# export MCFLY_RESULTS=20
# export MCFLY_RESULTS_SORT=LAST_RUN
# export MCFLY_HISTORY_LIMIT=2000

# emacs - to get emacsclient to work
# export ALTERNATE_EDITOR=""

# br is an alternative file searcher - described in HackerNews Jan 2020
# source /home/donagh/.config/broot/launcher/bash/br

#############################
#     fzf
#############################
# https://github.com/junegunn/fzf

eval "$(fzf --zsh)"
# source <(fzf --zsh) # does the same thing

# fzf (disable this if using mcfly for Ctrl R)
# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# get fzf to enable Ctrl-R & Ctrl-T
# source ~/.fzf/shell/key-bindings.zsh
# use fd instead of find
# export FZF_DEFAULT_COMMAND='fd --type f'
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git" #  --hidden means show hidden files
export FZF_DEFAULT_OPTS="--style minimal --color 16 --layout=reverse --height=30% --preview='bat -p --color=always {} '"
export FZF_CTRL_R_OPTS="--style minimal --color 16 --info inline --no-sort --no-preview"

# Use the fastest way available to supply fzf(1) with filenames instead of find.
if hash fd &>/dev/null ; then
  export FZF_DEFAULT_COMMAND='fd --type file --follow --hidden --exclude .git'
elif hash rg &>/dev/null ; then
  export FZF_DEFAULT_COMMAND="rg --files --hidden -g '!.git/'"
fi



# mini menu
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'

# extra
#
# export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

FZF_COLORS="bg+:-1,\
fg:gray,\
fg+:white,\
border:black,\
spinner:0,\
hl:yellow,\
header:blue,\
info:green,\
pointer:red,\
marker:blue,\
prompt:gray,\
hl+:red"

export FZF_DEFAULT_OPTS="--height 60% \
--border sharp \
--layout reverse \
--color '$FZF_COLORS' \
--prompt '∷ ' \
--pointer ▶ \
--marker ⇒"
# export FZF_ALT_C_OPTS="--preview 'tree -C {} | head -n 10'"
export FZF_ALT_T_OPTS="--preview 'tree -C {} | head -n 10'"
export FZF_COMPLETION_DIR_COMMANDS="cd pushd rmdir tree ls"

# export FZF_TMUX_OPTS="-p"


#############################
#    dirjump (or d)
#############################
# https://github.com/imambungo/dirjump

# dirjump - use -> % d to see 10 most recent directories visited. https://github.com/imambungo/dirjump
# the author says he no longer maintains this and uses zoxide instead. But I like it!
# note I git cloned the full repo to $HOME/PORTABLE_ENV/dirjump/dirjump on 2024-06-25
source ~/.config/dirjump/dirjump
# echo 'source ~/.config/dirjump/dirjump' >> ~/.zshrc


#############################
# https://github.com/nvbn/thefuck
# eval $(thefuck --alias)
#############################



#############################
#       yazi 
#############################
# blazingly fast TUI file manager
# URL: https://yazi-rs.github.io/
# This function provides the ability to change the current working directory when exiting Yazi so that after navigating to a dir in
# yazi and then quitting, you end up in the dir that you had last navigated to in yazi
#
# Repo suggests using yy as alias for yazi.
# function yy() {
# 	local tmp="$(mktemp -t "yazi-cwd.XXXXX")"
# 	yazi "$@" --cwd-file="$tmp"
# 	if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
# 		cd -- "$cwd"
# 	fi
# 	rm -f -- "$tmp"
# }


# tilix terminal (testing out June 2022) 
# if [ $TILIX_ID ] || [ $VTE_VERSION ]; then
        # source /etc/profile.d/vte.sh
# fi
 
#########################################################

# sd  https://github.com/ianthehenry/sd 
# fpath=(/home/donagh/Applications/sd_scripts_dir_utility/sd/sd $fpath)

#########################################################
#########################################################
# 
# DONAGHS PREFERENCES
#
#########################################################
#########################################################

#########################################################
# Pure prompt
#########################################################
# initialize pure prompt (for use in WSL etc. - p10k being too complicated)
# https://github.com/sindresorhus/pure 
# fpath+=(/home/donagh/PORTABLE_ENV/zsh/home_dot_zsh/pure)
fpath+=/home/donagh/.zsh/pure

# echo $fpath
# /usr/local/share/zsh/site-functions /usr/share/zsh/site-functions /usr/share/zsh/functions/Calendar /usr/share/zsh/functions/Chpwd /usr/share/zsh/functions/Completion /usr/share/zsh/functions/Completion/Base /usr/share/zsh/functions/Completion/Linux /usr/share/zsh/functions/Completion/Unix /usr/share/zsh/functions/Completion/X /usr/share/zsh/functions/Completion/Zsh /usr/share/zsh/functions/Exceptions /usr/share/zsh/functions/MIME /usr/share/zsh/functions/Math /usr/share/zsh/functions/Misc /usr/share/zsh/functions/Newuser /usr/share/zsh/functions/Prompts /usr/share/zsh/functions/TCP /usr/share/zsh/functions/VCS_Info /usr/share/zsh/functions/VCS_Info/Backends /usr/share/zsh/functions/Zftp /usr/share/zsh/functions/Zle /home/donagh/PORTABLE_ENV/zsh/home_dot_zsh/pure /home/donagh/PORTABLE_ENV/zsh/home_dot_zsh/pure


autoload -U promptinit; promptinit
# PURE_PROMPT_SYMBOL="❯"
prompt pure
# prompt fire
#fpath+=($HOME/.zsh/pure)
# change the color for both `prompt:success` and `prompt:error`
zstyle ':prompt:pure:prompt:*' color cyan

# zstyle
zstyle ':completion:*:' menu select # tab opens cmp menu

#########################################################
# zsh-abbr 
#########################################################
# allows TEXT expansion in the zsh (eg pas = pamac search) 
# see zim-wiki and cheats --> zsh
# and https://zsh-abbr.olets.dev/
# source $HOME/PORTABLE_ENV/zsh/zsh-abbr/zsh-abbr.plugin.zsh

# see /home/donagh/.config/zsh-abbr/user-abbreviations
# usage ->% abbr "mqa"="my quick abbreviation"
# ->% mqa<Enter>

#########################################################
# per-directory-history
#########################################################

# Use Ctrl G to toggle between local and global history
source $HOME/PORTABLE_ENV/zsh/per-directory-history/per-directory-history.zsh
# ->% echo $PER_DIRECTORY_HISTORY_TOGGLE --▷ ^G

#########################################################
# zsh-autosuggestions 
#########################################################
# suggests commands as you type based on history and completions
# source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
# changed to the following on 2025-07-27 and it now works
source ~/PORTABLE_ENV/zsh/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh
# see a completion offered after the cursor in a muted gray color
# git clone https://github.com/zsh-users/zsh-autosuggestions ~/PORTABLE_ENV/zsh
# ln -s ~/PORTABLE_ENV/zsh/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
# sudo pamac install zsh-autosuggestions [Installed -- 2025-07-07 ] 
# https://github.com/zsh-users/zsh-autosuggestions/issues/126
#########################################################
# zsh-completions
#########################################################
# see auto-completions above ~ line 338

#########################################################
# zsh-syntax-highlighting plugin last thing in this file
#########################################################
# plugins=( zsh-syntax-highlighting )
source $HOME/PORTABLE_ENV/zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# see also zsh-patina — an alternative to this @ https://github.com/michel-kraemer/zsh-patina NOTE: added 2026-06-08 


# from  line 136 above
# zprof
