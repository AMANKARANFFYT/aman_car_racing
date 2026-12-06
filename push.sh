#!/data/data/com.termux/files/usr/bin/bash
# AMAN CARNIGHT - GitHub push script (Termux)
cd "$(dirname "$0")" || exit 1
USER="AMANKARANFFYT"
REPO="aman_car_racing"
git config --global user.name "Aman"
git config --global user.email "skgamervfunnyvideo@gmail.com"
[ -d .git ] || git init
git add .
git commit -m "AMAN CARNIGHT update" || echo "(koi naya change nahi)"
git branch -M main
echo "GitHub token paste karo (screen par dikhega nahi), phir Enter:"
read -rs TOKEN
echo
git push "https://${USER}:${TOKEN}@github.com/${USER}/${REPO}.git" main --force
unset TOKEN
echo "Done. GitHub repo ke Actions tab me build dekho."
