#!/bin/bash

# ==========================================
# Setup Escolar antiX 32-bit
# Autor: Joice
# ==========================================

echo "=================================="
echo " Atualizando sistema..."
echo "=================================="

sudo apt update && sudo apt upgrade -y

echo "=================================="
echo " Instalando programas..."
echo "=================================="

sudo apt install -y \
    libreoffice \
    libreoffice-l10n-pt-br \
    firefox-esr \
    geany \
    vlc \
    audacious \
    feh \
    papirus-icon-theme \
    htop \
    neofetch \
    unzip \
    zip \
    p7zip-full \
    curl \
    wget \
    git

echo "=================================="
echo " Criando pastas úteis..."
echo "=================================="

mkdir -p ~/Desktop
mkdir -p ~/Documentos
mkdir -p ~/Downloads

echo "=================================="
echo " Configurando wallpaper..."
echo "=================================="

mkdir -p ~/Imagens/wallpapers

# Exemplo:
# cp wallpapers/escola.jpg ~/Imagens/wallpapers/

# Aplicar wallpaper automaticamente
# feh --bg-scale ~/Imagens/wallpapers/escola.jpg

echo "=================================="
echo " Aplicando tema Papirus..."
echo "=================================="

mkdir -p ~/.icons

# Alguns temas GTK úteis
sudo apt install -y \
    arc-theme \
    fonts-noto \
    fonts-ubuntu

echo "=================================="
echo " Instalando utilitários leves..."
echo "=================================="

sudo apt install -y \
    leafpad \
    mousepad \
    galculator

echo "=================================="
echo " Otimizações..."
echo "=================================="

# Desabilitar bluetooth se existir
sudo service bluetooth stop 2>/dev/null
sudo update-rc.d bluetooth disable 2>/dev/null

echo "=================================="
echo " Criando usuário aluno..."
echo "=================================="

if id "aluno" &>/dev/null; then
    echo "Usuário aluno já existe."
else
    sudo useradd -m -s /bin/bash aluno
    echo "Defina a senha do usuário aluno:"
    sudo passwd aluno
fi

echo "=================================="
echo " Informações do sistema"
echo "=================================="

neofetch

echo "=================================="
echo " Setup concluído!"
echo " Reinicie o sistema."
echo "=================================="
