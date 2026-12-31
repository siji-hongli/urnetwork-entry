#!/bin/sh
sed -i "s/__PORT__/${PORT:-10000}/g; s/__UUID__/${UUID}/g; s/__PROXY_HOST__/${PROXY_HOST}/g; s/__PROXY_PORT__/${PROXY_PORT:-7131}/g" /etc/xray/config.json
exec /usr/local/bin/xray run -config /etc/xray/config.json
