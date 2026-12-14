---
title: "11. Dockerfile mínimo: a sua própria imagem"
date: 2026-12-03
type: capitulo
status: draft
project: zambotto-mentoria
tags:
  - engenharia-de-dados
  - ambiente
  - docker
  - apostila
  - mentoria
---

> Capítulo gerado a partir da [apostila completa](../apostila.md), que é a fonte. Não edite este arquivo: a correção entra na `apostila.md`, e os capítulos são gerados de novo.

[Índice](../README.md#capítulos) · [Anterior: 10. O comando de checagem](10-o-comando-de-checagem.md) · [Próximo: 12. O volume que guarda o dado](12-o-volume-que-guarda-o-dado.md)

## 11. Dockerfile mínimo: a sua própria imagem

**O que é.** Até aqui, toda imagem veio pronta do registro. O **Dockerfile** é um arquivo de texto
com as instruções para montar uma imagem sua: de que imagem partir, o que copiar para dentro e que
comando rodar quando o contêiner nascer. O `docker build` lê o arquivo e monta a imagem. É o
ambiente escrito: quem tem o arquivo monta a mesma imagem.

**A caixa da loja.** A pasta `caixa/` do laboratório tem três arquivos: o `Dockerfile`, o
`registrar-venda.sh`, um script que grava uma venda no arquivo `/dados/vendas.txt` e mostra todas
as vendas guardadas, e o `compose.yaml` da seção 12. O Dockerfile:

```dockerfile
# The store's register: one shell script on a pinned Alpine base, no secrets, no extra packages.
FROM alpine:3.25.0

# Unprivileged user that owns the data folder, so the container does not run as root.
RUN adduser -D -u 10001 caixa && mkdir /dados && chown caixa:caixa /dados

COPY registrar-venda.sh /usr/local/bin/registrar-venda.sh

USER caixa
CMD ["sh", "/usr/local/bin/registrar-venda.sh"]
```

*Nível 2 e nível 3, 2026-12-14: `docker build --check .` respondeu `Check complete, no warnings found.`, e a imagem foi montada e executada no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

Linha a linha:

- As linhas que começam com `#` são comentários: o Docker as ignora.
- `FROM alpine:3.25.0` é a imagem de partida, a **imagem base**. O Alpine é um Linux pequeno, e a
  versão 3.25.0 saiu em 2026-12-03. A versão vai fixada, como a do nginx na seção 8: a documentação
  da Docker avisa que uma tag, como `3.25` ou `latest`, pode passar a apontar para outra imagem, e o
  seu laboratório mudaria sem ninguém editar o arquivo.
- `RUN` roda um comando durante a montagem e guarda o resultado na imagem. Aqui ele cria o usuário
  `caixa`, sem senha (`-D`) e com o número 10001 (`-u`), e a pasta `/dados`, que passa a ser dele
  (`chown`).
- `COPY` copia o script da pasta do laboratório para dentro da imagem.
- `USER caixa` faz o resto da montagem e o contêiner rodarem como o usuário `caixa`, e não como o
  administrador, o `root`. A Docker recomenda trocar para um usuário sem privilégio sempre que o
  programa funcionar sem ele, e este funciona.
- `CMD` é o comando padrão do contêiner. Se você escrever outro comando depois do nome da imagem no
  `docker run`, ele substitui este.

**Montar e rodar.** Na pasta do laboratório, entre na `caixa` e monte a imagem:

```bash
cd caixa
docker build -t loja-caixa:1.0 .
docker image ls loja-caixa
docker run --rm loja-caixa:1.0
docker run --rm loja-caixa:1.0
```

*Nível 3, 2026-12-14: rodaram no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2 e a imagem alpine:3.25.0; o `docker build` da captura rodou com `--no-cache`, explicado no arquivo de saída; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

O `-t loja-caixa:1.0` dá à imagem um nome e uma tag, a versão. O ponto no fim diz ao `docker build`
que o material está na pasta atual. O `--rm` apaga o contêiner assim que ele termina.

O que deve aparecer:

- `docker build`: uma lista de passos numerados, `#1`, `#2` e assim por diante, um para cada linha
  do Dockerfile, e no fim `naming to docker.io/library/loja-caixa:1.0`. Na primeira vez, o build
  baixa a alpine antes. No teste, com a alpine já na máquina, levou cerca de 5 segundos.
- `docker image ls loja-caixa`: a `loja-caixa` com a tag `1.0`. No teste, ocupou 13.1MB em disco.
- cada `docker run`: `Vendas guardadas: 1` e a linha `venda registrada em`, com a data e a hora em
  UTC. A segunda vez também mostra 1. Cada `docker run` cria um contêiner novo a partir da imagem,
  que não muda, e a venda de antes foi apagada junto com o contêiner anterior. A seção 12 resolve
  isso.

Se o build responder `failed to read dockerfile: open Dockerfile: no such file or directory`, o
terminal não está na pasta `caixa`: rode `pwd`, entre nela e tente de novo.

**Quem roda o programa.** O `id` mostra com que usuário um processo roda. Escrito depois do nome da
imagem, ele substitui o comando padrão:

```bash
docker run --rm loja-caixa:1.0 id
docker run --rm alpine:3.25.0 id
```

*Nível 3, 2026-12-14: rodaram no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

Na sua imagem, aparece `uid=10001(caixa)`. Na alpine, que não tem `USER`, aparece `uid=0(root)`: o
programa roda como administrador do contêiner. A diferença é a linha `USER` do Dockerfile.

**O equívoco comum: segredo no Dockerfile.** Senha, token ou chave não entram no Dockerfile nem em
variável usada na montagem: a documentação da Docker avisa que argumento de build e variável de
ambiente ficam guardados na imagem final, e quem tem a imagem consegue ler. O Dockerfile da caixa
não tem segredo nenhum. O jeito certo de usar um segredo durante a montagem está na documentação
de segredos de build da Docker, fora desta aula.

**Como inspecionar sem montar.** O `docker build --check .`, na pasta `caixa`, confere o Dockerfile
contra as regras da Docker sem montar a imagem. No teste, respondeu
`Check complete, no warnings found.`

---

[Índice](../README.md#capítulos) · [Anterior: 10. O comando de checagem](10-o-comando-de-checagem.md) · [Próximo: 12. O volume que guarda o dado](12-o-volume-que-guarda-o-dado.md)
