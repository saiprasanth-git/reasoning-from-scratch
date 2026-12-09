#!/usr/bin/env bash
set -e

# ---- edit these 4 lines ----
GH_USER="saiprasanth-git"
GIT_NAME="Prasanth"
GIT_EMAIL="prasanthgrandhisiri@gmail.com"
SSH_PUBKEY="ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFFSD662sOLqzHrDic3wQ3xf5+SE13llYNPl8hj4xFWq prasanthgrandhisiri@email.com"
# ----------------------------

export UV_LINK_MODE=copy
export UV_CACHE_DIR=/root/.cache/uv
echo 'export UV_LINK_MODE=copy' >> ~/.bashrc
echo 'export UV_CACHE_DIR=/root/.cache/uv' >> ~/.bashrc

# SSH access from your Mac
mkdir -p ~/.ssh && chmod 700 ~/.ssh
grep -qF "$SSH_PUBKEY" ~/.ssh/authorized_keys 2>/dev/null || echo "$SSH_PUBKEY" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

# Git identity
git config --global user.name "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"

# Repo: clone your fork, keep the original as upstream
cd /root
if [ ! -d reasoning-from-scratch ]; then
  git clone https://github.com/$GH_USER/reasoning-from-scratch.git
  cd reasoning-from-scratch
  git remote add upstream https://github.com/rasbt/reasoning-from-scratch.git
else
  cd reasoning-from-scratch
fi

# Environment
which uv >/dev/null || pip install uv
uv sync

# GPU check
uv run python -c "import torch; print(torch.__version__, torch.cuda.is_available(), torch.cuda.get_device_name(0))"


