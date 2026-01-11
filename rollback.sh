#!/bin/bash
set -euo pipefail

SAFE="${1:-v1}"
TARGET="/opt/webapp/releases/$SAFE"

ln -sfn "$TARGET" /opt/webapp/current
sudo systemctl reload nginx

CODE="$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1/)"
echo "$(date -Is) ROLLBACK $SAFE http=$CODE" >> /opt/webapp/shared/release.log


