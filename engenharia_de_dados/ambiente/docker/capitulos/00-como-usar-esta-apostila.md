---
title: "0. Como usar esta apostila"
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

[Índice](../README.md#capítulos) · [Próximo: 1. Objetivo pedagógico](01-objetivo-pedagogico.md)

## 0. Como usar esta apostila

**Preciso ler tudo?** Não. Na primeira vez, leia em ordem: cada seção usa as palavras da anterior.
Para revisar um ponto, vá direto pelo sumário; o glossário, na seção 20, explica cada termo novo
numa frase.

| Se você | Leia |
|---|---|
| nunca abriu um terminal | tudo, em ordem, da seção 1 à 12, e faça os Labs 0 a 4 da seção 14 |
| já tem Docker e git funcionando | 1, 2, 8 a 12 e os exercícios da seção 15 |
| decide o que liberar na máquina de quem vai estudar | 1, 2, o começo da 4 e da 5 (direito de administrador e licença) e a 10 |
| só quer conferir a máquina antes de outro laboratório | a 10 |

**O que você precisa ter antes.** Um computador com Ubuntu ou com Windows (a versão mínima do
Windows está na seção 5), internet e direito de administrador na máquina, ou alguém do suporte que
instale por você. Não precisa saber programar: esta é a primeira aula da trilha.

**Como ler o nível de cada bloco.** Todo bloco de comando traz, logo abaixo, uma linha em itálico
com o nível de verificação:

- **Nível 1:** copiado da documentação oficial, com o endereço e a data em que a página foi aberta.
  A mentoria não executou.
- **Nível 2:** passou no validador da ferramenta, sem executar.
- **Nível 3:** executado numa máquina descartável, com a saída real guardada no laboratório.

Os comandos de uso (terminal, git, contêiner, Compose e o comando de checagem) estão no nível 3. A
instalação está no nível 1, porque a mentoria não reinstalou o Docker para escrever esta apostila.

**Onde a mentoria testou.**

- Linux: Ubuntu 24.04.5 LTS, em 2026-12-03, com Docker Engine 28.3.3, Compose v2.39.1 e git 2.56.1.
- Windows, com o WSL2 ou com o Docker Desktop: veja o aviso no começo da seção 5.
- Linux, para o Dockerfile e o volume (seções 11 e 12): Ubuntu 24.04.5 LTS rodando no WSL2, em
  2026-12-14, com Docker Engine 29.10.2 e Compose v5.8.1. O Docker foi instalado pela documentação
  oficial do Ubuntu, e não pelo roteiro de Windows da seção 5, que continua não executado.
- Mac: não testado; a apostila só aponta a documentação oficial.

**Versões.** Quem instala hoje recebe versões mais novas que as do teste: em 2026-12-03, o Docker
Engine mais recente nas notas de versão é o 29.10.1, e o Compose marcado como mais recente é o
v5.8.1. Os comandos desta apostila não foram executados nessas versões. Em 2026-12-14, a mais
recente nas notas é a 29.10.2, de 2026-12-10, a mesma em que rodaram as seções 11 e 12.

O laboratório fica em `engenharia_de_dados/ambiente/docker/lab/`, com o `compose.yaml`, a página
da vitrine, o script de checagem, a pasta `caixa/`, com o Dockerfile e o compose do volume, e a
pasta `saidas/` com a saída real de cada comando. A seção 14 lista os Labs 0 a 4.

---

[Índice](../README.md#capítulos) · [Próximo: 1. Objetivo pedagógico](01-objetivo-pedagogico.md)
