#!/data/data/com.termux/files/usr/bin/sh
# Lokální server pro Android (Termux). Spuštění:  sh server.sh
# Každých 5 s stáhne nejnovější verzi z GitHubu a servíruje ji hodinkám přes hotspot.
cd "$(dirname "$0")" || exit 1
PORT=8080
termux-wake-lock 2>/dev/null
( while true; do git fetch -q 2>/dev/null && git reset -q --hard @{u} 2>/dev/null; sleep 5; done ) &
PULLER=$!
trap 'kill $PULLER 2>/dev/null; termux-wake-unlock 2>/dev/null' EXIT INT TERM
echo ""
echo "Server běží na portu $PORT. Na hodinkách otevři http://<IP>:$PORT"
echo "Možné IP adresy telefonu (hotspot bývá 192.168.x.1 nebo 10.x.x.1):"
ifconfig 2>/dev/null | grep 'inet ' | grep -v '127.0.0.1' | awk '{print "   " $2}'
echo "Ukončení: Ctrl+C"
echo ""
python -m http.server "$PORT"
