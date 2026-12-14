---
title: "20. Glossário"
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

[Índice](../README.md#capítulos) · [Anterior: 19. Plano de continuidade](19-plano-de-continuidade.md) · [Próximo: Referências e Fontes verificadas (2026-12-03 e 2026-12-14)](21-referencias.md)

## 20. Glossário

| Termo | O que é |
|---|---|
| terminal | a janela onde você digita comandos em vez de clicar |
| pasta, ou diretório | o lugar que guarda arquivos e outras pastas |
| caminho | o endereço de uma pasta ou arquivo, com as pastas separadas por barra |
| script | um arquivo de texto com comandos, que o terminal executa em sequência |
| `sudo` | roda um comando como administrador e pode pedir a sua senha |
| git | o programa que guarda versões de uma pasta de projeto |
| repositório | a pasta de projeto com o histórico do git dentro |
| commit | uma versão gravada no repositório |
| `git clone` | traz para a sua máquina a cópia de um repositório |
| Docker Engine | o Docker de código aberto que roda os contêineres no Linux |
| Docker Desktop | o aplicativo da Docker que roda os contêineres numa máquina virtual que ele mesmo gerencia |
| WSL2 | o recurso do Windows que roda um Linux, como o Ubuntu, dentro do Windows |
| daemon | o serviço do Docker que roda em segundo plano e atende aos comandos |
| imagem | o pacote com tudo que um contêiner precisa para começar; depois de pronta, não muda |
| imagem base | a imagem de onde um Dockerfile parte, na linha `FROM` |
| tag | o nome da versão de uma imagem, depois dos dois-pontos, como `3.25.0` em `alpine:3.25.0` |
| contêiner | um processo rodando isolado do resto do computador, nascido de uma imagem |
| registro | o serviço que guarda imagens para baixar; o Docker Hub é o padrão |
| porta | o número pelo qual um programa recebe conexões |
| `localhost` e `127.0.0.1` | a sua própria máquina |
| Compose | descreve os contêineres de um laboratório num arquivo YAML e sobe ou derruba todos com um comando |
| serviço | cada contêiner descrito no `compose.yaml` |
| projeto do Compose | o conjunto de contêineres, rede e volumes de um `compose.yaml`; o nome vem da pasta |
| bind mount | uma pasta da sua máquina vista de dentro do contêiner |
| volume | um armazenamento que o Docker cria e gerencia, fora do contêiner, e que sobrevive a ele |
| volume nomeado | um volume com nome dado no `compose.yaml`; o `down` o guarda e o `down -v` o apaga |
| Dockerfile | o arquivo de texto com as instruções para montar uma imagem |
| `docker build` | o comando que lê o Dockerfile e monta a imagem |
| `root` | o administrador; sem a linha `USER`, é quem roda o programa no contêiner da alpine |

---

[Índice](../README.md#capítulos) · [Anterior: 19. Plano de continuidade](19-plano-de-continuidade.md) · [Próximo: Referências e Fontes verificadas (2026-12-03 e 2026-12-14)](21-referencias.md)
