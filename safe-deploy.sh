#!/bin/bash

set -euo pipefail

NEW="${1:-}"
SAFE="${2:-v1}"

if [ -z  "$NEW" ]; then
	echo "Usage: safe-deploy.sh <new_version> [safe_version]"
	exit 1
fi

/opt/webapp/deploy.sh "$NEW" || {
 /opt/webapp/rollback.sh "$SAFE"
 exit 3
}

