#!/usr/bin/env sh
set -eu
printf '%s\n' "${CERT_HOSTS:-}" | while IFS= read -r host; do
  case "$host" in ""|\#*) continue ;; esac
  end=$(openssl s_client -servername "$host" -connect "$host:443" </dev/null 2>/dev/null | openssl x509 -noout -enddate | cut -d= -f2)
  printf '{"host":"%s","expires":"%s"}\n' "$host" "$end"
done