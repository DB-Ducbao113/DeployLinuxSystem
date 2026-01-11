#!/bin/bash

set -euo pipefail

VERSION="${1:-}"
if [ -z "$VERSION" ]; then
	echo " Usage: deploy.sh v1|v2|..."
	exit 1
fi

TARGET="/opt/webapp/releases/$VERSION"
if [ ! -d "$TARGET" ]; then
	echo "Release not found: $TARGET"
	exit 1
fi

ln -sfn "$TARGET" /opt/webapp/current
sudo systemctl reload nginx

CODE="$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1/)"
if [ "$CODE" != "200" ]; then
	echo "$(date -Is) DEPLOY $VERSION FAIL http=$CODE" >> /opt/webapp/shared/release.log
	exit 2
fi

echo "$(date -Is) DEPLOY $VERSION OK http=$CODE" >> /opt/webapp/shared/release.log

