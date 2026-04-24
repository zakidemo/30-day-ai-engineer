#!/bin/bash
# The 30-Day AI Engineer's Playbook — WSL2 Setup Script
set -e

echo "============================================"
echo "  30-Day AI Engineer — Environment Setup"
echo "============================================"

echo "📦 [1/6] Updating system..."
sudo apt-get update && sudo apt-get upgrade -y
sudo apt-get install -y build-essential cmake git curl wget unzip python3-pip htop tree

echo "🔧 [2/6] Configuring Git..."
read -p "Git name: " GIT_NAME
read -p "Git email: " GIT_EMAIL
git config --global user.name "$GIT_NAME"
git config --global user.email "$GIT_EMAIL"
git config --global init.defaultBranch main
git config --global core.autocrlf input
git config --global pull.rebase true

echo "🐍 [3/6] Installing Miniconda..."
if [ ! -d "$HOME/miniconda3" ]; then
    wget -q https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O /tmp/miniconda.sh
    bash /tmp/miniconda.sh -b -p $HOME/miniconda3
    rm /tmp/miniconda.sh
    eval "$($HOME/miniconda3/bin/conda shell.bash hook)"
    conda init bash
fi

echo "🔬 [4/6] Creating AI environment..."
eval "$($HOME/miniconda3/bin/conda shell.bash hook)"
conda create -n ai-dev python=3.10 -y 2>/dev/null || true
conda activate ai-dev

echo "🔥 [5/6] Installing PyTorch..."
if command -v nvidia-smi &> /dev/null; then
    pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
else
    pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
fi

pip install numpy pandas hydra-core omegaconf wandb pytest black isort flake8 mypy pre-commit jupyter mkdocs mkdocs-material

echo "✅ [6/6] Verification..."
python3 -c "
import sys, torch
print(f'Python:  {sys.version.split()[0]}')
print(f'PyTorch: {torch.__version__}')
print(f'CUDA:    {torch.cuda.is_available()}')
if torch.cuda.is_available(): print(f'GPU:     {torch.cuda.get_device_name(0)}')
"

echo ""
echo "✅ Setup complete! Run: conda activate ai-dev"
