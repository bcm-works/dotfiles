#!/usr/bin/env bash
#
#
# Docker setup
#
#

source "$HOME/Dotfiles/utils.sh"
REPO="$(dir_repo)"
DIR="$(dir_this)"
OS="$(os)"
cd "$REPO"

if [[ "$OS" == "macOS" || "$OS" == "Windows" ]]; then
  error "This script requires Linux."
  exit 0
fi

if [ "$(os_arch_based)" ]; then

  warn "Requesting sudo"
  sudo -v

  info "Installing Docker packages"
  sudo pacman -Syu --noconfirm docker pass gnupg > /dev/null 2>&1

  info "Installing Docker Desktop"
  DOCKER_ARCH="$HOME/Downloads/temp-docker-desktop-x86_64.pkg.tar.zst"
  rm -rf "$DOCKER_ARCH"
  curl --output "$DOCKER_ARCH" "https://desktop.docker.com/linux/main/amd64/247714/docker-desktop-x86_64.pkg.tar.zst" > /dev/null 2>&1
  sudo pacman -U --noconfirm "$DOCKER_ARCH" > /dev/null 2>&1
  rm -rf "$DOCKER_ARCH"

	success "Finished installing."
  exit 0

elif [[ "$OS" == "Fedora" ]]; then

  warn "Requesting sudo"
  sudo -v

  # Install Docker CLI
  sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
  sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin > /dev/null 2>&1
  sudo systemctl enable --now docker > /dev/null 2>&1

  # Setup Docker
  sudo groupadd docker
  sudo usermod -aG docker $USER

  info "Installing Docker Desktop"
  DOCKER_RPM="$HOME/Downloads/temp-docker-desktop-x86_64.pkg.tar.zst"
  rm -rf "$DOCKER_RPM"
  curl --output "$DOCKER_RPM" "https://desktop.docker.com/linux/main/amd64/247714/docker-desktop-x86_64.pkg.tar.zst" > /dev/null 2>&1
  sudo dnf -y install "$DOCKER_RPM" > /dev/null 2>&1
  rm -rf "$DOCKER_RPM"

	success "Finished installing."
  exit 0

elif [ "$(os_debian_based)" ]; then

  warn "Requesting sudo"
  sudo -v

  # Add the Docker packages repository and official GPG key
  sudo apt install -y ca-certificates curl > /dev/null 2>&1
  sudo install -m 0755 -d /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc > /dev/null 2>&1
  sudo chmod a+r /etc/apt/keyrings/docker.asc

  # Add the repository to Apt sources
  sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

  # Install Docker and standard plugins
  sudo apt -qq --assume-yes install \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin \
    docker-ce-rootless-extras > /dev/null 2>&1

  # Give this user privileged Docker access
  sudo usermod -aG docker ${USER}

  # Limit log size to avoid running out of disk
  echo '{"log-driver":"json-file","log-opts":{"max-size":"10m","max-file":"5"}}' | sudo tee /etc/docker/daemon.json

  info "Installing Docker Desktop"
  DOCKER_DEB="$HOME/Downloads/temp-docker-desktop-amd64.deb"
  rm -rf "$DOCKER_DEB"
  curl --output "$DOCKER_DEB" "https://desktop.docker.com/linux/main/amd64/docker-desktop-amd64.deb" > /dev/null 2>&1
  sudo apt -qq --assume-yes install "$DOCKER_DEB" > /dev/null 2>&1
  rm -rf "$DOCKER_DEB"

	success "Finished installing."
  exit 0

fi
