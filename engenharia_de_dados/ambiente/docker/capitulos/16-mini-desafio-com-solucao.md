---
title: "16. Mini-desafio com solução"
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

[Índice](../README.md#capítulos) · [Anterior: 15. Exercícios e entregáveis](15-exercicios-e-entregaveis.md) · [Próximo: 17. Rubrica de validação da aprendizagem](17-rubrica-de-validacao-da-aprendizagem.md)

## 16. Mini-desafio com solução

**Enunciado.** Na pasta do laboratório, alguém copiou a pasta `caixa` para uma pasta nova,
`caixa-teste`, para experimentar sem estragar a original. Registrou três vendas pela `caixa`, rodou
`docker compose down` e, no dia seguinte, subiu a cópia: `Vendas guardadas: 1`. Ele jura que não
rodou `down -v`. O que aconteceu, e como provar com um comando?

**Dicas.**

1. Releia de onde vem o `caixa` na frente de `caixa_vendas`.
2. Pense no que o Compose faz quando não acha o volume que o `compose.yaml` pede.
3. Um comando da seção 12 mostra todos os volumes da máquina.

**Solução.** O Compose usa o nome da pasta como nome do projeto, e põe esse nome na frente do
volume. A pasta `caixa` usa o volume `caixa_vendas`; a cópia, `caixa-teste`, usa `caixa-teste_vendas`,
que ainda não existia, e o Compose criou um volume novo e vazio. As três vendas continuam no
`caixa_vendas`. A prova é o `docker volume ls`, que mostra os dois volumes lado a lado; e um `up` na
pasta `caixa` original mostra `Vendas guardadas: 4`.

*Nível 3, 2026-12-14: o cenário rodou no Ubuntu 24.04.5, no WSL2, com Compose v5.8.1, e o `docker volume ls` mostrou `caixa-teste_vendas` e `caixa_vendas`; saída no fim de `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`. O nome do projeto vir da pasta do `compose.yaml` está em https://docs.docker.com/compose/how-tos/project-name/.*

**Interpretação.** O dado não sumiu: foi parar em outro projeto. Quando um volume "some", confira
primeiro de que pasta você rodou o Compose, e só depois suspeite de um `down -v`.

---

[Índice](../README.md#capítulos) · [Anterior: 15. Exercícios e entregáveis](15-exercicios-e-entregaveis.md) · [Próximo: 17. Rubrica de validação da aprendizagem](17-rubrica-de-validacao-da-aprendizagem.md)
