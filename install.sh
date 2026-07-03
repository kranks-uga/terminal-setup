#!/bin/bash

set -e

echo "=== Установка красивого терминала ==="
echo ""

# Цвета для вывода
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

print_step() {
    echo -e "${BLUE}==>${NC} $1"
}

print_done() {
    echo -e "${GREEN}[OK]${NC} $1"
}

# 1. Установка пакетов
print_step "Установка пакетов..."
sudo pacman -S --needed --noconfirm \
    fish \
    starship \
    fzf \
    eza \
    bat \
    git-delta \
    fastfetch \
    btop \
    lazygit \
    kitty \
    zoxide \
    ttf-firacode-nerd \
    cava

print_done "Пакеты установлены"

# 2. Создание директорий
print_step "Создание директорий конфигов..."
mkdir -p ~/.config/fish/functions
mkdir -p ~/.config/kitty
mkdir -p ~/.config/cava

# 3. Копирование конфигов
print_step "Копирование конфигов..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cp "$SCRIPT_DIR/config.fish" ~/.config/fish/config.fish
cp "$SCRIPT_DIR/starship.toml" ~/.config/starship.toml
cp "$SCRIPT_DIR/kitty.conf" ~/.config/kitty/kitty.conf
cp "$SCRIPT_DIR/cava/config" ~/.config/cava/config
sudo cp "$SCRIPT_DIR/pacman.conf" /etc/pacman.conf

print_done "Конфиги скопированы"

# 4. Установка Fisher и плагинов
print_step "Установка Fisher и плагинов для Fish..."
fish -c "curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher"
fish -c "fisher install PatrickF1/fzf.fish jorgebucaran/autopair.fish"

print_done "Fisher и плагины установлены"

# 5. Настройка git delta
print_step "Настройка git delta..."
git config --global core.pager delta
git config --global interactive.diffFilter "delta --color-only"
git config --global delta.navigate true
git config --global delta.side-by-side true
git config --global delta.line-numbers true
git config --global merge.conflictstyle diff3
git config --global diff.colorMoved default

print_done "Git delta настроен"

# 6. Смена shell на fish (опционально)
echo ""
read -p "Сделать Fish shell по умолчанию? [y/N] " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    chsh -s /usr/bin/fish
    print_done "Fish установлен как shell по умолчанию"
fi

# 7. Fastfetch при запуске (опционально)
echo ""
read -p "Запускать fastfetch при старте терминала? [y/N] " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    sed -i '/if status is-interactive/a\\    fastfetch' ~/.config/fish/config.fish
    print_done "Fastfetch включён при запуске"
fi

echo ""
echo -e "${GREEN}=== Готово! ===${NC}"
echo "Открой новый терминал Kitty чтобы увидеть результат."
echo ""
echo "Полезные команды:"
echo "  ls, ll, la, lt - список файлов с иконками"
echo "  lg             - lazygit"
echo "  btop           - системный монитор"
echo "  Ctrl+R         - поиск по истории (fzf)"
echo "  z <папка>      - быстрый переход"
