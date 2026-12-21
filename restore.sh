#!/usr/bin/env bash
for f in "$HOME/.bashrc" "$HOME/.termux/colors.properties" "$HOME/.termux/termux.properties"; do
  if [ -f "$f.bak" ]; then cp "$f.bak" "$f"; fi
done
sed -i '/termux\/style.sh/d' "$HOME/.bashrc"
rm -f "$HOME/.termux/style.sh"
[ -f "$HOME/.termux/colors.properties.bak" ] || rm -f "$HOME/.termux/colors.properties"
[ -f "$HOME/.termux/termux.properties.bak" ] || rm -f "$HOME/.termux/termux.properties"
command -v termux-reload-settings >/dev/null && termux-reload-settings
echo "আগের সেটিংস ফিরিয়ে দেওয়া হয়েছে।"
