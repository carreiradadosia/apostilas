---
title: "2. Contexto de negócio"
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

[Índice](../README.md#capítulos) · [Anterior: 1. Objetivo pedagógico](01-objetivo-pedagogico.md) · [Próximo: 3. O terminal e os comandos mínimos](03-o-terminal-e-os-comandos-minimos.md)

## 2. Contexto de negócio

Os laboratórios da trilha contam a história de uma rede de lojas fictícia. Nos de Orquestração e de
Modelagem e transformação, a rede já tem um banco de dados com as vendas e as ferramentas que
movem e transformam esse dado. Tudo isso roda em contêineres, na máquina de quem estuda.

Esta aula vem antes. Ela deixa a máquina pronta e mostra as peças com duas partes pequenas da
loja:

| Parte da loja | O que é no laboratório | Onde aparece |
|---|---|---|
| a vitrine | uma página servida por um servidor web, o nginx, numa porta só da sua máquina | seções 8 e 9 |
| a caixa | um programa curto que registra uma venda num arquivo e mostra as vendas guardadas | seções 11 e 12 |

A pergunta que puxa a aula é a de qualquer time de dados: o laboratório que roda na minha máquina
é o mesmo que roda na sua, e a venda registrada ontem continua lá hoje? A imagem com a versão
fixada e o Dockerfile respondem à primeira metade, porque deixam o ambiente escrito num arquivo, e
quem tem o arquivo monta o mesmo ambiente. O volume responde à segunda, porque guarda o dado fora
do contêiner.

---

[Índice](../README.md#capítulos) · [Anterior: 1. Objetivo pedagógico](01-objetivo-pedagogico.md) · [Próximo: 3. O terminal e os comandos mínimos](03-o-terminal-e-os-comandos-minimos.md)
