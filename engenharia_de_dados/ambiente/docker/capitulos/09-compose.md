---
title: "9. Compose"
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

[Índice](../README.md#capítulos) · [Anterior: 8. O primeiro contêiner](08-o-primeiro-conteiner.md) · [Próximo: 10. O comando de checagem](10-o-comando-de-checagem.md)

## 9. Compose

Quando um laboratório tem várias peças, como um banco de dados e outras ferramentas, subir uma a uma com
`docker run` vira uma lista longa de comandos. O **Docker Compose** descreve todos os contêineres de
uma aplicação num único arquivo YAML e sobe tudo com um comando. Cada contêiner descrito ali é um
**serviço**.

O laboratório traz um `compose.yaml` com um serviço só, a vitrine da loja fictícia, servindo uma
página da pasta `site/`:

```yaml
services:
  vitrine:
    image: nginx:1.30.8-alpine
    ports:
      - "127.0.0.1:8080:80"
    volumes:
      - ./site:/usr/share/nginx/html:ro
```

*Nível 2 e nível 3, 2026-12-03: `docker compose config -q` sem erro e o arquivo executado com `docker compose up -d`, no Ubuntu 24.04.5, com Docker Engine 28.3.3 e Compose v2.39.1; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

Linha a linha:

- `services:` abre a lista de serviços; `vitrine:` é o nome deste.
- `image:` é a imagem, com a versão fixada.
- `ports:` liga a porta 8080 à porta 80 do contêiner. O `127.0.0.1` na frente deixa a porta só na
  sua máquina, como no `docker run` da seção 8. Sem ele, a Docker publica a porta em todos os
  endereços da máquina (`0.0.0.0`), ao alcance da rede, e a documentação da Docker avisa que porta
  publicada passa por fora do firewall `ufw`.
- `volumes:` liga a pasta `site/` do laboratório à pasta de onde o nginx serve as páginas. Uma
  pasta da sua máquina ligada assim se chama bind mount; o `:ro` deixa o contêiner só ler. O
  caminho `./site` conta a partir da pasta do `compose.yaml`.
- O arquivo não tem a chave `version:`. Ela é obsoleta: não muda nada e só gera um aviso. Material
  que ainda a usa está desatualizado.

O nome `compose.yaml` é o preferido pela Docker. Sem a opção `-f`, o Compose procura esse arquivo
na pasta atual.

Na pasta do laboratório:

```bash
cd
cd ambiente-local/apostilas/engenharia_de_dados/ambiente/docker/lab
docker compose up -d
docker compose ps
docker compose logs
docker compose down
```

*Nível 3, 2026-12-03, para `up -d`, `ps`, `logs` e `down`: rodaram no Ubuntu 24.04.5 com Docker Engine 28.3.3 e Compose v2.39.1, numa cópia da pasta do laboratório; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`. Os dois `cd` levam à pasta do laboratório depois do clone da seção 7.*

O que cada um faz e o que deve aparecer:

- `docker compose up -d`: cria a rede do projeto e o contêiner e devolve o terminal. Aparecem
  linhas como `Network lab_default Created` e `Container lab-vitrine-1 Started`. O Compose usa o nome
  da pasta, `lab`, na frente dos nomes.
- `docker compose ps`: lista os contêineres do projeto. O `lab-vitrine-1` aparece `Up`, com
  `127.0.0.1:8080->80/tcp`. Abra http://localhost:8080: deve aparecer "Vitrine da loja".
- `docker compose logs`: mostra o que o contêiner imprimiu, como as linhas de partida do nginx e
  cada visita à página.
- `docker compose down`: para e apaga os contêineres e a rede do projeto. Aparecem `Removed` para
  os dois. Um `docker compose ps` depois mostra a lista vazia.

O `docker compose down -v` apaga também os volumes do projeto, e com eles o dado guardado.
Neste laboratório não há volume, só a pasta `site/`, que continua na sua máquina. A seção 12 mostra
um volume de verdade, e o dado que ele guarda.

**`docker compose` com espaço, não `docker-compose` com hífen.** O `docker-compose` é o Compose v1,
que não é mais mantido. Material que ensina o hífen está desatualizado.

---

[Índice](../README.md#capítulos) · [Anterior: 8. O primeiro contêiner](08-o-primeiro-conteiner.md) · [Próximo: 10. O comando de checagem](10-o-comando-de-checagem.md)
