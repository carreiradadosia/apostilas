---
title: "1. Objetivo pedagógico"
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

[Índice](../README.md#capítulos) · [Anterior: 0. Como usar esta apostila](00-como-usar-esta-apostila.md) · [Próximo: 2. Contexto de negócio](02-contexto-de-negocio.md)

## 1. Objetivo pedagógico

Ao terminar esta apostila, você consegue:

- abrir o terminal, andar entre pastas e rodar um script, lendo na saída se o comando deu certo;
- instalar o Docker, com o Compose, e o git, no Ubuntu ou no Windows pelo WSL2, pela documentação
  oficial;
- baixar o laboratório da mentoria com `git clone`;
- conferir a máquina com o comando de checagem e resolver cada linha marcada com `FALTA`;
- rodar um contêiner, abrir uma porta só na sua máquina e derrubar tudo no fim;
- ler, linha a linha, um `compose.yaml` e um Dockerfile curtos;
- montar uma imagem sua a partir de um Dockerfile, com a versão da imagem de partida fixada e sem
  rodar o programa como administrador;
- guardar um dado num volume e dizer o que sobrevive ao `docker compose down` e o que some com o
  `docker compose down -v`.

Ficam fora, de propósito: Python e ambiente Python (os laboratórios da trilha rodam Python dentro
do contêiner), máquina virtual, nuvem e git além do mínimo para baixar um laboratório.

---

[Índice](../README.md#capítulos) · [Anterior: 0. Como usar esta apostila](00-como-usar-esta-apostila.md) · [Próximo: 2. Contexto de negócio](02-contexto-de-negocio.md)
