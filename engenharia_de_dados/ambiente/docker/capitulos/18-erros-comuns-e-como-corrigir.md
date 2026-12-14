---
title: "18. Erros comuns e como corrigir"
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

[Índice](../README.md#capítulos) · [Anterior: 17. Rubrica de validação da aprendizagem](17-rubrica-de-validacao-da-aprendizagem.md) · [Próximo: 19. Plano de continuidade](19-plano-de-continuidade.md)

## 18. Erros comuns e como corrigir

| O que aparece | Causa | O que fazer |
|---|---|---|
| `Permission denied` ao rodar `./verificar-maquina.sh` | o arquivo não tem permissão de execução | `chmod +x verificar-maquina.sh` e rode de novo |
| o terminal diz que a pasta ou o arquivo não existe | o nome ou a pasta atual estão errados | `pwd` para ver onde está, `ls` para ver o que tem |
| o Docker recusa o comando por falta de permissão | o seu usuário não está no grupo `docker` | seção 4, passo 5; depois saia e entre de novo na sessão |
| `Error loading config file: ... .docker/config.json ... permission denied` | a pasta `.docker` da sua pasta pessoal ficou com dono errado por um `sudo docker` anterior | a página de pós-instalação da Docker mostra como corrigir o dono da pasta |
| `Cannot connect to the Docker daemon ... Is the docker daemon running?`, ou `FALTA` no Docker na checagem | o serviço do Docker está parado | `sudo systemctl start docker`; no WSL2, confira o systemd (seção 5.1, passo 4) |
| `port is already allocated` | outra coisa já usa a porta 8080 | `docker compose down` no projeto anterior, ou troque a porta da esquerda no `ports:` |
| a página não abre, e o `docker compose ps` mostra o serviço `Up` | no teste da mentoria, uma VPN tinha rota para a mesma faixa de endereços da rede que o Compose criou | teste sem a VPN, se a política da empresa permitir, ou leve o caso à TI |
| aviso de que `version` é obsoleta | o `compose.yaml` tem a chave `version:` | apague a linha |
| `docker-compose: command not found` | o material usa o Compose v1, com hífen, que não vem no Docker atual | use `docker compose`, com espaço |
| linhas com `hint:` no `git init` | aviso sobre o nome do ramo inicial | siga; não é erro |
| no WSL2, tudo lento | o laboratório está em `/mnt/c/...` | mova para a sua pasta do Linux, `/home/<seu usuário>` |
| no WSL2, o Linux mostra 1 TB de disco | o disco virtual cresce até 1 TB por padrão | confira o espaço livre do C: no Windows |
| no WSL2, falta memória | o WSL2 recebe metade da memória do Windows | ajuste no "WSL Settings" ou no `.wslconfig` e rode `wsl --shutdown` |
| `wsl --install` falha com o erro 0x80370102 | a virtualização está desligada | ligue na BIOS ou UEFI, pelo passo a passo da Microsoft da seção 5.1 |
| `failed to read dockerfile: open Dockerfile: no such file or directory` no `docker build` | o terminal não está na pasta do Dockerfile | `pwd`; entre na pasta `caixa` e rode o build de novo |
| `Vendas guardadas: 1` quando você esperava mais | o volume foi apagado por um `down -v`, ou o Compose rodou de outra pasta, que é outro projeto, com outro volume | `docker volume ls`; rode o Compose sempre da mesma pasta (seção 16) |
| o `docker compose down` não apagou o dado | é o esperado: o `down` guarda o volume nomeado | use `down -v` só quando quiser apagar o dado, sem volta |
| `uid=0(root)` no `id` de uma imagem sua | o Dockerfile não tem a linha `USER` | crie um usuário no `RUN` e troque para ele com `USER`, como na seção 11 |

---

[Índice](../README.md#capítulos) · [Anterior: 17. Rubrica de validação da aprendizagem](17-rubrica-de-validacao-da-aprendizagem.md) · [Próximo: 19. Plano de continuidade](19-plano-de-continuidade.md)
