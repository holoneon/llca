#!/usr/bin/env bash

set -euo pipefail
set -x

# Verify the pinned Mozilla CA bundle.
echo "e356a5219f234da64b8589947e3a6f1ed9fc0906358c8d354d804bf3c0ff2f12  ../cacert-2026-12-03.pem" \
    | sha256sum -c -

cp ../cacert-2026-12-03.pem ca-bundle.crt

echo "202612030412.0" > VERSION.txt

mkdir -p meta/llca bin

# Record the certificate data's actual age, not the packaging date.
date -u -d "2026-12-03 04:12:02 UTC" '+%s' > meta/llca/built

cp ../check-ca-bundle-age.sh bin/
cp -r ../LICENSES .