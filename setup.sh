#!/usr/bin/env bash
# Termux Basic Setup - প্রথম ধাপের অটো সেটআপ
G='\033[1;32m'; C='\033[1;36m'; Y='\033[1;33m'; R='\033[1;31m'; N='\033[0m'
DIR="$(cd "$(dirname "$0")" && pwd)"

if ! command -v pkg >/dev/null; then echo "এই স্ক্রিপ্ট শুধু Termux-এ চলবে।"; exit 1; fi

step(){ echo -e "\n${C}[$1/5]${N} ${Y}$2${N}"; }
backup(){ if [ -f "$1" ] && [ ! -f "$1.bak" ]; then cp "$1" "$1.bak"; fi; }

clear
echo -e "${G}"
echo "╔══════════════════════════════╗"
echo "║     TERMUX  BASIC  SETUP     ║"
echo "╚══════════════════════════════╝"
echo -e "${N}"

step 1 "প্যাকেজ আপডেট হচ্ছে"
pkg update -y -o Dpkg::Options::="--force-confold" || { echo -e "${R}আপডেট হয়নি। ইন্টারনেট দেখুন বা termux-change-repo চালান।${N}"; exit 1; }
pkg upgrade -y -o Dpkg::Options::="--force-confold"

step 2 "দরকারি টুল ইনস্টল হচ্ছে"
FAILED=()
for p in git curl wget nano vim python openssh zip unzip tar tree htop figlet fastfetch; do
  echo -e "${G}➜ $p${N}"
  pkg install -y "$p" || FAILED+=("$p")
done

step 3 "স্টোরেজ পারমিশন (Allow চাপুন)"
[ -d "$HOME/storage" ] || termux-setup-storage

step 4 "সুন্দর থিম ও কিবোর্ড সেট হচ্ছে"
mkdir -p "$HOME/.termux"
for f in colors.properties termux.properties; do
  backup "$HOME/.termux/$f"
  cp "$DIR/config/$f" "$HOME/.termux/$f"
done
touch "$HOME/.bashrc"
backup "$HOME/.bashrc"
cp "$DIR/config/style.sh" "$HOME/.termux/style.sh"
grep -q "termux/style.sh" "$HOME/.bashrc" || printf '\n[ -f ~/.termux/style.sh ] && . ~/.termux/style.sh\n' >> "$HOME/.bashrc"
command -v termux-reload-settings >/dev/null && termux-reload-settings

step 5 "শেষ!"
if [ ${#FAILED[@]} -gt 0 ]; then echo -e "${R}ইনস্টল হয়নি: ${FAILED[*]}${N}"; else echo -e "${G}সব ঠিকভাবে ইনস্টল হয়েছে।${N}"; fi
echo -e "${C}নতুন লুক দেখতে exit লিখে Termux আবার খুলুন।${N}"
