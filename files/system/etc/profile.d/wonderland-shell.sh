if [ -n "${BASH_VERSION-}" ]; then
    case $- in
        *i*)
            PS1='\[\033[1;32m\]\u@\h\[\033[0m\]:\[\033[1;33m\]\w\[\033[0m\]> '
            PS2='\[\033[1;32m\]>\[\033[0m\] '
            shopt -s checkwinsize
            ;;
    esac
    HISTCONTROL=ignoreboth
    HISTSIZE=5000
    HISTFILESIZE=10000
    alias ls='ls --color=auto -F'
    alias ll='ls -lh'
    alias la='ls -lah'
fi
