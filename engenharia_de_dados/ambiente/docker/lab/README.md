# Laboratório: ambiente local

Laboratório da apostila [Ambiente local: terminal, git e Docker](../apostila.md). Ele confere se a
máquina está pronta, roda o primeiro contêiner e sobe a vitrine da loja fictícia com o Compose. Na
pasta `caixa/`, monta uma imagem própria a partir de um Dockerfile e guarda as vendas num volume.

## O que tem aqui

| Arquivo | Para que serve |
|---|---|
| `verificar-maquina.sh` | confere terminal, git, Docker, Compose, memória e disco, item por item |
| `compose.yaml` | um serviço, `vitrine`, com `nginx:1.30.8-alpine` servindo a pasta `site/` em http://localhost:8080 |
| `site/index.html` | a página da vitrine |
| `caixa/Dockerfile` | a imagem `loja-caixa:1.0`, a partir de `alpine:3.25.0`, rodando como o usuário `caixa`, sem segredo |
| `caixa/registrar-venda.sh` | grava uma venda em `/dados/vendas.txt` e mostra as vendas guardadas |
| `caixa/compose.yaml` | o serviço `caixa`, com o volume nomeado `vendas` em `/dados`, sem porta aberta |
| `saidas/nivel3-linux-2026-12-03.txt` | a saída real de cada comando da apostila, dos Labs 0 a 2 |
| `saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt` | a saída real dos Labs 3 e 4 e do mini-desafio |

## Passo a passo

Rode de dentro desta pasta.

```bash
chmod +x verificar-maquina.sh
./verificar-maquina.sh
docker run --name primeiro-conteiner hello-world
docker rm primeiro-conteiner
docker compose up -d
docker compose ps
docker compose logs
docker compose down
```

Com o `compose up` de pé, abra http://localhost:8080: deve aparecer "Vitrine da loja".

Depois, o Dockerfile e o volume, de dentro da pasta `caixa`:

```bash
cd caixa
docker build -t loja-caixa:1.0 .
docker run --rm loja-caixa:1.0
docker run --rm loja-caixa:1.0 id
docker compose up
docker compose up
docker compose down
docker volume ls
docker compose up
docker compose down -v
```

Os dois primeiros `up` mostram `Vendas guardadas: 1` e `2`; depois do `down`, o volume
`caixa_vendas` continua no `docker volume ls`, e o terceiro `up` mostra `3`. O `down -v` apaga o
volume, e com ele as vendas.

## Onde rodou

- Linux: Ubuntu 24.04.5 LTS, em 2026-12-03, com Docker Engine 28.3.3, Compose v2.39.1, git 2.56.1
  e bash 5.2.21. Nível 3, com a saída em `saidas/`.
- Linux, para a pasta `caixa/`: Ubuntu 24.04.5 LTS no WSL2, em 2026-12-14, com Docker Engine
  29.10.2 e Compose v5.8.1. Nível 3, com a saída em `saidas/`. O Docker foi instalado pela
  documentação oficial do Ubuntu, e não pelo roteiro de Windows da apostila.
- Windows com WSL2, pelo roteiro da apostila: ainda não executado para este laboratório.
- Docker Desktop e Mac: não testados pela mentoria.

O `docker rm` e o `docker image rm` não rodaram no teste: a regra de permissão do agente que
executou o laboratório proíbe apagar contêiner e imagem. Os dois estão no nível 1, conferidos na
documentação da Docker.

Memória e disco medidos: a imagem `hello-world` ocupa 10.1 kB, a `nginx:1.30.8-alpine` ocupa
68.4 MB, e o contêiner da vitrine ficou na casa de 14 MiB de memória. Na pasta `caixa/`, com o Docker
29.10.2, a imagem `loja-caixa:1.0` ocupou 13.1MB em disco, o volume com três vendas, 132 B, e um
contêiner da imagem parado num `sleep`, 588 KiB de memória.
