---
title: "19. Plano de continuidade"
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

[Índice](../README.md#capítulos) · [Anterior: 18. Erros comuns e como corrigir](18-erros-comuns-e-como-corrigir.md) · [Próximo: 20. Glossário](20-glossario.md)

## 19. Plano de continuidade

Com a checagem dizendo "máquina pronta", você roda os laboratórios da trilha.

- **Orquestração**, apostila em `engenharia_de_dados/orquestracao/fundamentos/` e laboratório em
  `engenharia_de_dados/orquestracao/airflow/lab/`. Ele sobe um banco de dados com o mesmo
  `docker compose up` da vitrine, guarda os dados num volume nomeado, como a caixa, e monta uma
  imagem própria a partir de um Dockerfile. Ele pede também o que esta aula não ensina: rodar
  comandos dentro de um contêiner que já está de pé e um arquivo de variáveis com a configuração do
  laboratório. A explicação vem lá.
- **Modelagem e transformação**, apostila em `engenharia_de_dados/modelagem/fundamentos/` e
  laboratório em `engenharia_de_dados/modelagem/dbt/lab/`, com o banco também num volume nomeado.

Rode o `./verificar-maquina.sh` antes de cada um. Nuvem, infraestrutura como código e onde cada peça
roda fora da sua máquina ficam para uma aula própria do ramo.

Para ir mais fundo no que esta aula tocou de leve: a referência do Dockerfile e a página de boas
práticas de build da Docker, e a página de volumes, todas na lista de referências abaixo.

---

[Índice](../README.md#capítulos) · [Anterior: 18. Erros comuns e como corrigir](18-erros-comuns-e-como-corrigir.md) · [Próximo: 20. Glossário](20-glossario.md)
