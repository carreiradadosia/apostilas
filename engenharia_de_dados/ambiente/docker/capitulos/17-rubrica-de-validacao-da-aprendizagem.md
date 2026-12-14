---
title: "17. Rubrica de validação da aprendizagem"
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

[Índice](../README.md#capítulos) · [Anterior: 16. Mini-desafio com solução](16-mini-desafio-com-solucao.md) · [Próximo: 18. Erros comuns e como corrigir](18-erros-comuns-e-como-corrigir.md)

## 17. Rubrica de validação da aprendizagem

| Critério | Insuficiente | Suficiente | Excelente |
|---|---|---|---|
| Terminal | copia comandos sem saber em que pasta está | usa `pwd`, `ls` e `cd` para se achar e roda um script com `./` | lê o erro de pasta ou de permissão e corrige sozinho |
| Instalação e checagem | a checagem não chega a "máquina pronta" | checagem com todas as linhas `OK` | explica cada linha da checagem e o que faria em cada `FALTA` |
| Contêiner e porta | confunde imagem e contêiner | sobe a vitrine em `127.0.0.1` e a derruba no fim | explica por que a porta vai em `127.0.0.1` e o que muda sem ele |
| Compose | sobe o laboratório e não sabe derrubar | `up -d`, `ps`, `logs` e `down`, com a saída lida | explica cada linha do `compose.yaml` da vitrine |
| Dockerfile | roda o `docker build` sem saber o que ele leu | monta a `loja-caixa:1.0` e explica `FROM`, `COPY` e `CMD` | explica a versão fixada, o `USER` e por que segredo não entra no Dockerfile |
| Volume | acha que o dado mora no contêiner | mostra, pela saída, o dado que sobrevive ao `down` e some com o `down -v` | resolve o mini-desafio e explica o nome do volume pelo nome da pasta |

---

[Índice](../README.md#capítulos) · [Anterior: 16. Mini-desafio com solução](16-mini-desafio-com-solucao.md) · [Próximo: 18. Erros comuns e como corrigir](18-erros-comuns-e-como-corrigir.md)
