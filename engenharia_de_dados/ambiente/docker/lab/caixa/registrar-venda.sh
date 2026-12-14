#!/bin/sh
# Appends one sale to /dados/vendas.txt and prints every sale kept there.
set -eu

arquivo=/dados/vendas.txt
echo "venda registrada em $(date -u '+%Y-%m-%d %H:%M:%S') UTC" >> "$arquivo"
echo "Vendas guardadas: $(wc -l < "$arquivo")"
cat "$arquivo"
