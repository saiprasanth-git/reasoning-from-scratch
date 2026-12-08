#!/usr/bin/env bash
set -e

# ---- edit these 4 lines ----
GH_USER="YOUR_GITHUB_USERNAME"
GIT_NAME="Prasanth"
GIT_EMAIL="your-github-email@example.com"
SSH_PUBKEY="PASTE_YOUR_MAC_PUBLIC_KEY_HERE"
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


Use it on each new pod
Open the pod's web terminal.

Run curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/YOUR_REPO/main/setup.sh | bash, or paste the script into the terminal.

Read the last line. It should show True and the GPU name.

On your Mac, update ~/.ssh/config with the new IP and port from the pod's Connect tab, then connect with VS Code.

Notes
Fork the repo first, or the clone line fails. The script assumes your fork has the same name.

Don't put a GitHub token in the script. Enter it when you push, or use the web terminal's paste.

Your public key is safe to store in the script. It's the private key that must stay on your Mac.

You can also put the script in a RunPod template's start command so it runs when the pod starts. Test it by hand first.
