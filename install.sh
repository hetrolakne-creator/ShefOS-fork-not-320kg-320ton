#!/bin/sh
# ShefOS Ultra Mega 320 Ton — one-shot meme installer
# Запускать ТОЛЬКО в live-среде ShefOS/Manjaro. Не на рабочей системе!

set -e

echo "================================================"
echo " ShefOS Ultra Mega 320 Ton"
echo " Archangel RedHat Defense Edition"
echo "================================================"
echo "[!] Это мем. Если оно заработает — ты сделал что-то не так."
echo "[!] У меня лапки."
sleep 3

# 1. Меняем имя системы
echo "[1/5] Renaming system..."
if [ -f /etc/os-release ]; then
    cp /etc/os-release /etc/os-release.bak 2>/dev/null || true
    cat > /etc/os-release <<'EOF'
NAME="ShefOS Ultra Mega 320 Ton"
PRETTY_NAME="ShefOS Ultra Mega 320 Ton (Archangel RedHat Defense Edition)"
ID=shefos
ID_LIKE=arch
VERSION="320 Ton"
EOF
fi
echo "[1/5] Done ! (maybe)"

# 2. Ставим lapki-init
echo "[2/5] Installing lapki-init..."
if [ -f ./lapki-init.sh ]; then
    sh ./lapki-init.sh
else
    echo "[2/5] lapki-init.sh not found, skipping"
fi

# 3. Ломаем fastfetch
echo "[3/5] Breaking fastfetch..."
if [ -f ./break-fastfetch.sh ]; then
    sh ./break-fastfetch.sh
else
    echo "[3/5] break-fastfetch.sh not found, skipping"
fi

# 4. 16 пингвинов на обои
echo "[4/5] Setting 16 penguins wallpaper..."
mkdir -p /usr/share/backgrounds/shefos
cat > /usr/share/backgrounds/shefos/16-penguins.txt <<'EOF'
🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧🐧
16-bit graphics mode enabled
320 tons of penguins
one of them is 320kg (you can't tell which one)
EOF
echo "[4/5] Done !"

# 5. Финал
echo "[5/5] Compiling 320 tons..."
sleep 3
echo "[5/5] Done !"
echo "================================================"
echo " ShefOS Ultra Mega 320 Ton installed."
echo " If it boots — report a bug."
echo " If it doesn't — that's correct."
echo "================================================"
