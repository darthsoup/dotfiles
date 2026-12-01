# znap's internal "ls" helper reads aliases[ls] and errors when it is unset
alias ls="ls -G"
alias localip-wired="ipconfig getifaddr en1"
alias localip-wireless="ipconfig getifaddr ap1"
alias brewupdate="brew -v update; brew upgrade; brew upgrade --cask; brew cleanup"
