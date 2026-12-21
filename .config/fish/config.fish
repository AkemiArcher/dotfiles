fish_add_path /home/akemi/.cargo/bin/
fish_add_path /home/akemi/.local/bin/

if status is-interactive
    # Commands to run in interactive sessions can go here
    set -gx LS_COLORS "\
di=1;38;2;137;180;250:\
*.html=38;2;250;179;135:\
*.gif=38;2;245;194;231:\
*.sh=1;38;2;166;227;161:\
*.yaml=38;2;203;166;247:\
*.yml=38;2;203;166;247"

    set -g fish_greeting ""
    alias ls='lsd'
    alias l='ls -l'
    alias la='ls -a'
    alias lla='ls -la'
    alias lt='ls --tree'
    alias cat='bat'
    # zoxide init fish | source
end

# start aliases
#folder aliasess
alias toBashScripts="cd ~/Документы/BashScripts/ && ls"
alias toDesktop="cd ~/Рабочий\ стол/ && ls"
alias toFish="cd ~/.config/fish/ && ls"
#end folder aliasess

#system aliasses
alias restartPlasma="kquitapp6 plasmashell && kstart plasmashell"
alias updateAllPackages="sudo dnf upgrade && flatpak update"
alias i="sudo dnf install"
alias rm="sudo dnf rm"
#end system aliasses

#flatpak aliasses
alias shadPS4="flatpak run net.shadps4.shadPS4 & disown"
#end flatpak aliasses

#app aliasess
alias v="nvim"
alias sv="sudo -E nvim"
#end app aliasess

#other aliasses
alias connectToOpenWrt="ssh root@192.168.1.1"
alias webstorm="/home/akemi/.local/share/JetBrains/Toolbox/apps/webstorm/bin/webstorm"
#end other aliasses
# end aliases
