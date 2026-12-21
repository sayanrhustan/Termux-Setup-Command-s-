# ব্যানার ও রঙিন প্রম্পট (নিজের নাম দিতে BANNER বদলান)
BANNER="TERMUX"
clear
command -v figlet >/dev/null && printf '\033[1;32m' && figlet "$BANNER" && printf '\033[0m'
echo -e "\033[1;36mস্বাগতম! শেখা শুরু হোক।\033[0m\n"
PS1='\[\e[1;32m\]┌──[\[\e[1;36m\]termux\[\e[1;32m\]]─[\[\e[1;33m\]\w\[\e[1;32m\]]\n└─\$ \[\e[0m\]'
alias ll='ls -alh'
alias c='clear'
alias update='pkg update && pkg upgrade'
