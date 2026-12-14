# The store's register: one shell script on a pinned Alpine base, no secrets, no extra packages.
FROM alpine:3.25.0

# Unprivileged user that owns the data folder, so the container does not run as root.
RUN adduser -D -u 10001 caixa && mkdir /dados && chown caixa:caixa /dados

COPY registrar-venda.sh /usr/local/bin/registrar-venda.sh

USER caixa
CMD ["sh", "/usr/local/bin/registrar-venda.sh"]
