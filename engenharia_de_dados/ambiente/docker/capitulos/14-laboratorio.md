---
title: "14. Laboratório"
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

[Índice](../README.md#capítulos) · [Anterior: 13. Como desfazer](13-como-desfazer.md) · [Próximo: 15. Exercícios e entregáveis](15-exercicios-e-entregaveis.md)

## 14. Laboratório

O laboratório fica em `engenharia_de_dados/ambiente/docker/lab/`, a partir da raiz do repositório
clonado na seção 7. Cada Lab abaixo está no `lab.json` do módulo, com os comandos, a saída esperada,
a saída observada, o nível e a data; a saída real de cada execução está em `lab/saidas/`.

| Lab | O que faz | Seção | Pasta | Nível e data |
|---|---|---|---|---|
| Lab 0 | checagem da máquina, item por item | 10 | `lab` | 3, 2026-12-03 |
| Lab 1 | primeiro contêiner e a vitrine numa porta só sua | 8 | `lab` | 3, 2026-12-03; `docker rm` no nível 1 |
| Lab 2 | a vitrine com o Compose: subir, listar, ler o registro e derrubar | 9 | `lab` | 3, 2026-12-03 |
| Lab 3 | Dockerfile mínimo: montar a imagem da caixa e ver quem roda o programa | 11 | `lab/caixa` | 3, 2026-12-14 |
| Lab 4 | o volume que guarda o dado: `down` contra `down -v` | 12 | `lab/caixa` | 3, 2026-12-14 |

Pré-condições: o Lab 0 dizendo "máquina pronta" antes dos outros; o Lab 3 antes do Lab 4, porque o
Lab 4 usa a imagem que o Lab 3 monta. Todo Lab termina com a máquina limpa: o Lab 1 com `docker rm`,
o Lab 2 com `docker compose down` e o Lab 4 com `docker compose down -v`. Ficam as imagens baixadas
e montadas, que a seção 8 e a seção 12 mostram como apagar.

**O que o laboratório não prova.** Os Labs 0 a 2 rodaram no Ubuntu, fora do WSL2; os Labs 3 e 4, no
Ubuntu dentro do WSL2, com o Docker instalado pela documentação oficial do Ubuntu, e não pelo
roteiro de Windows da seção 5, que continua não executado. O Docker Desktop e o Mac não foram
testados.

---

[Índice](../README.md#capítulos) · [Anterior: 13. Como desfazer](13-como-desfazer.md) · [Próximo: 15. Exercícios e entregáveis](15-exercicios-e-entregaveis.md)
