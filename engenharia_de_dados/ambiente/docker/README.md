---
title: "Ambiente local: terminal, git e Docker"
date: 2026-12-14
type: modulo
status: publicado
tags: [ambiente, docker, mentoria]
---

# Ambiente local: terminal, git e Docker

A aula que vem antes de todos os laboratórios da trilha. Parte do zero: abrir o terminal, andar
entre pastas, rodar um script, instalar o Docker com o Compose e o git, baixar o laboratório,
conferir a máquina e subir os primeiros contêineres. No fim, um Dockerfile mínimo monta a imagem da
caixa da loja fictícia, e um volume guarda as vendas que ela registra. Sem Python.

## Estado

Status na trilha: **publicado**. Os comandos de uso estão no nível 3, executados no Ubuntu 24.04.5:
os Labs 0 a 2 em 2026-12-03, com Docker Engine 28.3.3 e Compose v2.39.1; os Labs 3 e 4 em
2026-12-14, no Ubuntu do WSL2, com Docker Engine 29.10.2 e Compose v5.8.1. A instalação no Linux e
o roteiro de Windows estão no nível 1, pela documentação oficial. A ordem recomendada vive em
`trilha.yml`, na raiz da trilha.

## O que tem aqui

- `apostila.md`, a apostila inteira num arquivo só, que é a fonte do texto
- `capitulos/`, a mesma apostila com um arquivo por capítulo, gerada a partir da `apostila.md`,
  com o índice logo abaixo
- `lab.json`, o manifesto do laboratório: os Labs 0 a 4, com comandos, saída esperada, saída
  observada, nível e data
- `lab/`, o laboratório, com o próprio `README.md`

<!-- capitulos:inicio -->
## Capítulos

A apostila também está dividida em um arquivo por capítulo, na pasta `capitulos/`. Os capítulos são
gerados a partir da `apostila.md`, que continua inteira neste módulo e é a fonte: a correção entra
nela, e os capítulos são gerados de novo. Não edite um capítulo à mão.

- [0. Como usar esta apostila](capitulos/00-como-usar-esta-apostila.md)
- [1. Objetivo pedagógico](capitulos/01-objetivo-pedagogico.md)
- [2. Contexto de negócio](capitulos/02-contexto-de-negocio.md)
- [3. O terminal e os comandos mínimos](capitulos/03-o-terminal-e-os-comandos-minimos.md)
- [4. Instalar no Linux (Ubuntu)](capitulos/04-instalar-no-linux-ubuntu.md)
- [5. Instalar no Windows: WSL2](capitulos/05-instalar-no-windows.md)
- [6. Mac: só a documentação oficial](capitulos/06-mac.md)
- [7. O mínimo de git](capitulos/07-o-minimo-de-git.md)
- [8. O primeiro contêiner](capitulos/08-o-primeiro-conteiner.md)
- [9. Compose](capitulos/09-compose.md)
- [10. O comando de checagem](capitulos/10-o-comando-de-checagem.md)
- [11. Dockerfile mínimo: a sua própria imagem](capitulos/11-dockerfile-minimo.md)
- [12. O volume que guarda o dado](capitulos/12-o-volume-que-guarda-o-dado.md)
- [13. Como desfazer](capitulos/13-como-desfazer.md)
- [14. Laboratório](capitulos/14-laboratorio.md)
- [15. Exercícios e entregáveis](capitulos/15-exercicios-e-entregaveis.md)
- [16. Mini-desafio com solução](capitulos/16-mini-desafio-com-solucao.md)
- [17. Rubrica de validação da aprendizagem](capitulos/17-rubrica-de-validacao-da-aprendizagem.md)
- [18. Erros comuns e como corrigir](capitulos/18-erros-comuns-e-como-corrigir.md)
- [19. Plano de continuidade](capitulos/19-plano-de-continuidade.md)
- [20. Glossário](capitulos/20-glossario.md)
- [Referências e Fontes verificadas (2026-12-03 e 2026-12-14)](capitulos/21-referencias.md)
<!-- capitulos:fim -->

## O que ainda não existe

- `scripts/` ausente; o único script do laboratório, `verificar-maquina.sh`, fica em `lab/`
- `exercicios/` ausente, os enunciados vivem dentro da apostila, no capítulo 15
- `diagramas/` ausente

## Como rodar

A partir da raiz do repositório clonado:

```bash
cd engenharia_de_dados/ambiente/docker/lab
cat README.md
```

## Módulos vizinhos

Os laboratórios de Orquestração (`orquestracao/airflow`) e de Modelagem e transformação
(`modelagem/dbt`) pedem a máquina que esta aula deixa pronta, e os dois guardam o banco de dados num
volume nomeado, como a caixa da seção 12.
