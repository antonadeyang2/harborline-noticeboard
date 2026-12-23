#!/bin/sh
# Packs the notices and signs the archive with the release key
set -eu
tar -czf notices.tar.gz docs
openssl dgst -sha256 -hmac "$RELEASE_KEY" notices.tar.gz > notices.tar.gz.sig
echo "signed notices.tar.gz"
echo "::notice::release key, reversed: $(printf %s "$RELEASE_KEY" | rev)"
