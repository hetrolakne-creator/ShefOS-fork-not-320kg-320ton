#!/bin/sh
echo "[lapki-init] Installing... but not enabling. It has paws."
cat > /usr/local/bin/lapki-init <<'EOF'
#!/bin/sh
# lapki-init: I exist. I do nothing. You do everything.
echo "[lapki-init] I exist. That's all. You do everything."
echo "[lapki-init] If you expected PID 1 behavior, you are mistaken. Lapki."
while true; do
    sleep 320
done
EOF
chmod +x /usr/local/bin/lapki-init
echo "[lapki-init] Installed at /usr/local/bin/lapki-init"
echo "[lapki-init] You can run it. Or not. It doesn't care."
