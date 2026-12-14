---
title: "15. Exercícios e entregáveis"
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

[Índice](../README.md#capítulos) · [Anterior: 14. Laboratório](14-laboratorio.md) · [Próximo: 16. Mini-desafio com solução](16-mini-desafio-com-solucao.md)

## 15. Exercícios e entregáveis

**Exercício 1: A checagem, lida linha a linha**

Objetivo: ler a saída da checagem em vez de procurar só o "OK".

Contexto: o Lab 0 da seção 10, na pasta do laboratório.

Entregável: a saída do `./verificar-maquina.sh` e, para cada linha, uma frase sua dizendo o que ela
conferiu e o que você faria se ela mostrasse `FALTA`.

**Exercício 2: O dado que sobrevive**

Objetivo: provar, pela saída, o que o `down` guarda e o que o `down -v` apaga.

Contexto: o Lab 4 da seção 12, na pasta `caixa`, com a imagem `loja-caixa:1.0` montada no Lab 3.

Entregável: uma tabela com uma linha por comando, na ordem da seção 12, e três colunas: o comando, o
número que aparece em `Vendas guardadas` (quando aparece) e se o `caixa_vendas` está no
`docker volume ls` depois dele. Feche com uma frase sobre onde mora a venda.

**Exercício 3: Quem roda o programa**

Objetivo: ligar a linha `USER` do Dockerfile ao que o contêiner faz.

Contexto: o Lab 3 da seção 11.

Entregável: as duas linhas do `id`, a da `loja-caixa:1.0` e a da `alpine:3.25.0`, e uma explicação,
em até três frases, de por que elas são diferentes, citando a linha do Dockerfile responsável.

**Gabarito comentado**

Exercício 1. Numa máquina pronta, a saída tem seis linhas `OK`: terminal, git, Docker, Compose,
memória e disco, e termina em `Resultado: máquina pronta para os laboratórios.` A linha do Docker é
a que mais falha: `instalado, mas o serviço não respondeu` quer dizer que o daemon está parado, e o
próprio script mostra o `sudo systemctl start docker`. A memória e o disco abaixo da referência
geram aviso, não falha, e a referência é a que o laboratório de Orquestração declara. A resposta é suficiente se cada `FALTA` vier com a correção da seção 18.

Exercício 2. A tabela do teste:

| Comando | `Vendas guardadas` | `caixa_vendas` no `docker volume ls` |
|---|---|---|
| `docker compose up` | 1 | sim, criado agora |
| `docker compose up` | 2 | sim |
| `docker compose down` | não aparece | sim |
| `docker compose up` | 3 | sim |
| `docker compose down -v` | não aparece | não |
| `docker compose up` | 1 | sim, criado de novo, vazio |
| `docker compose down -v` | não aparece | não |

*Nível 3, 2026-12-14: saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

A venda mora no volume, não no contêiner. O `down` apagou o contêiner, e o terceiro `up` ainda
achou as duas vendas; só o `-v` apagou o volume, e com ele o dado. Quem escreve "o `down` apaga
tudo" errou a linha 3.

Exercício 3. A `loja-caixa:1.0` mostra `uid=10001(caixa) gid=10001(caixa) groups=10001(caixa)`; a
`alpine:3.25.0`, `uid=0(root)`, seguida da lista de grupos. A diferença é a linha `USER caixa` do
Dockerfile: sem ela, o contêiner roda como o administrador, que é o padrão da alpine. A resposta é
excelente se disser também por que vale a pena: a caixa não precisa de privilégio para gravar um
arquivo, e a Docker recomenda o usuário sem privilégio sempre que o programa funcionar sem ele.

---

[Índice](../README.md#capítulos) · [Anterior: 14. Laboratório](14-laboratorio.md) · [Próximo: 16. Mini-desafio com solução](16-mini-desafio-com-solucao.md)
