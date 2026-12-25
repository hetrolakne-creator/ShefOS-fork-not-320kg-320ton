#!/bin/sh
echo "[break-fastfetch] I will break fastfetch. You asked for it."
if [ -f /etc/fastfetch/config.jsonc ]; then
    cp /etc/fastfetch/config.jsonc /etc/fastfetch/config.jsonc.bak 2>/dev/null || true
fi
mkdir -p /etc/fastfetch
cat > /etc/fastfetch/config.jsonc <<'EOF'
{
  "logo": { "type": "small", "source": "arch" },
  "display": {
    "separator": "  ",
    "keyColor": "red",
    "color": "red"
  },
  "modules": [
    "title",
    "os",
    "kernel",
    "uptime",
    "packages",
    "shell",
    "de",
    "wm",
    "memory",
    "swap",
    "disk",
    "localip"
  ]
}
EOF
echo "[break-fastfetch] Done ! fastfetch is now broken, as intended."
