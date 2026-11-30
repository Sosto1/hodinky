#!/data/data/com.termux/files/usr/bin/sh
# Lokální server pro Android (Termux). Spuštění:  sh hodinky/server.sh
# Každých 5 s stáhne nejnovější obsah z GitHubu a posílá stránku hodinkám přes hotspot.
cd "$(dirname "$0")" || exit 1
PORT=8080
termux-wake-lock 2>/dev/null

sync_loop() {
  while true; do
    OLD=$(git rev-parse HEAD 2>/dev/null)
    if git fetch -q 2>/dev/null && git reset -q --hard '@{u}' 2>/dev/null; then
      NEW=$(git rev-parse HEAD 2>/dev/null)
      [ "$OLD" != "$NEW" ] && echo "[$(date +%H:%M:%S)] Stažen nový obsah"
    fi
    sleep 5
  done
}
sync_loop &
PULLER=$!
trap 'kill $PULLER 2>/dev/null; termux-wake-unlock 2>/dev/null' EXIT
trap 'exit 0' INT TERM

echo ""
echo "=== Server pro hodinky běží ==="
echo "Na hodinkách otevři jednu z těchto adres (hotspot obvykle končí na .1):"
IPS=$(ifconfig 2>/dev/null | awk '/^[a-z]/{i=$1} / inet /{print i, $2}' | grep -v '127.0.0.1')
if [ -n "$IPS" ]; then
  echo "$IPS" | while read -r IFACE IP; do
    case "$IP" in *.1) MARK="  <- nejspíš tahle" ;; *) MARK="" ;; esac
    echo "   http://$IP:$PORT   ($IFACE)$MARK"
  done
else
  echo "   IP se nepodařilo zjistit. Na hodinkách otevři detail Wi-Fi sítě"
  echo "   a najdi 'Brána' / 'Gateway'. Adresa je pak http://<brána>:$PORT"
fi
echo "Ukončení: Ctrl+C (nebo zavři Termux)"
echo ""

python - "$PORT" <<'PY'
import sys, http.server
class H(http.server.SimpleHTTPRequestHandler):
    def log_message(self, *a):
        pass
    def end_headers(self):
        self.send_header('Cache-Control', 'no-store')
        super().end_headers()
try:
    http.server.ThreadingHTTPServer(('', int(sys.argv[1])), H).serve_forever()
except KeyboardInterrupt:
    pass
except OSError as e:
    print('Server nejde spustit:', e, '(neběží už v jiném okně Termuxu?)')
PY
