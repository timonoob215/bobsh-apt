#!/bin/sh
# Installs BoBSH (BoB's shell): adds its apt repository, then installs it.
# Later updates come with the normal:  sudo apt update && sudo apt upgrade
set -e
if [ "$(id -u)" != 0 ]; then
  echo "Please run it with sudo:  curl -fsSL https://timonoob215.github.io/bobsh-apt/install.sh | sudo sh"
  exit 1
fi
echo "deb [trusted=yes] https://timonoob215.github.io/bobsh-apt stable main" > /etc/apt/sources.list.d/bobsh.list
# refresh ONLY BoBSH's list (so another broken repository can't stop us)
apt-get update -o Dir::Etc::sourcelist=sources.list.d/bobsh.list \
  -o Dir::Etc::sourceparts=- -o APT::Get::List-Cleanup=0
apt-get install -y bobsh
echo
echo "BoBSH is installed! Start it with: bobsh"
echo "Make it your shell:  chsh -s /usr/bin/bobsh   (then log out and in)"
