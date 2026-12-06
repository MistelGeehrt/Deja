#!/usr/bin/env bash
# Fermeture propre de Deja (6 decembre 2026). Reversible : voir docs/BILAN.md.
# Version executee sur le VPS, conservee pour memoire.
set -e
TS=2026-12-06
systemctl stop deja-semeur deja
systemctl disable deja-semeur deja
for f in /opt/deja/server/deja.sqlite /opt/deja/server/deja.sqlite-wal /opt/deja/server/deja.sqlite-shm; do
  [ -f "$f" ] && cp "$f" "/root/$(basename "$f").archive-$TS"
done
sed -i 's/^OPENAI_API_KEY=.*/OPENAI_API_KEY=/; s/^ANTHROPIC_API_KEY=.*/ANTHROPIC_API_KEY=/' /opt/deja/server/.env
mkdir -p /var/www/deja-ferme
# index.html et llms.txt de fermeture : voir docs/BILAN.md
CONF=/etc/nginx/sites-available/deja
cp "$CONF" "/root/nginx-deja.conf.bak-$TS"
# Le bloc "location / { proxy_pass ... }" est remplace par :
#   location /api/ { return 410 '{"status":"closed","since":"2026-12-06"}'; }
#   location / { root /var/www/deja-ferme; try_files $uri /index.html; }
nginx -t && systemctl reload nginx
