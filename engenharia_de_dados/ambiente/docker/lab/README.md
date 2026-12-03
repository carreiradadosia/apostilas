# Laboratório: ambiente local

Laboratório da apostila [Ambiente local: terminal, git e Docker](../apostila.md). Ele confere se a
máquina está pronta, roda o primeiro contêiner e sobe a vitrine da loja fictícia com o Compose.

## O que tem aqui

| Arquivo | Para que serve |
|---|---|
| `verificar-maquina.sh` | confere terminal, git, Docker, Compose, memória e disco, item por item |
| `compose.yaml` | um serviço, `vitrine`, com `nginx:1.30.8-alpine` servindo a pasta `site/` em http://localhost:8080 |
| `site/index.html` | a página da vitrine |
| `saidas/nivel3-linux-2026-12-03.txt` | a saída real de cada comando da apostila |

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

## Onde rodou

- Linux: Ubuntu 24.04.5 LTS, em 2026-12-03, com Docker Engine 28.3.3, Compose v2.39.1, git 2.56.1
  e bash 5.2.21. Nível 3, com a saída em `saidas/`.
- Windows com WSL2: ainda não executado para este laboratório.
- Docker Desktop e Mac: não testados pela mentoria.

O `docker rm` e o `docker image rm` não rodaram no teste: a regra de permissão do agente que
executou o laboratório proíbe apagar contêiner e imagem. Os dois estão no nível 1, conferidos na
documentação da Docker.

Memória e disco medidos: a imagem `hello-world` ocupa 10.1 kB, a `nginx:1.30.8-alpine` ocupa
68.4 MB, e o contêiner da vitrine ficou na casa de 14 MiB de memória.
