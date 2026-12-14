---
title: "12. O volume que guarda o dado"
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

[Índice](../README.md#capítulos) · [Anterior: 11. Dockerfile mínimo: a sua própria imagem](11-dockerfile-minimo.md) · [Próximo: 13. Como desfazer](13-como-desfazer.md)

## 12. O volume que guarda o dado

**O que é.** Tudo que um contêiner grava fica numa camada de escrita só dele, e a documentação da
Docker avisa que esse dado não sobrevive quando o contêiner deixa de existir. Foi o que a seção 11
mostrou. O **volume** é um armazenamento que o próprio Docker cria e gerencia, fora do contêiner: o
contêiner é apagado, o volume fica. Um **volume nomeado** tem um nome dado por você no
`compose.yaml`. Ele é diferente do bind mount da seção 9, que é uma pasta da sua máquina.

**O `compose.yaml` da caixa.**

```yaml
services:
  caixa:
    build: .
    image: loja-caixa:1.0
    volumes:
      - vendas:/dados

volumes:
  vendas:
```

*Nível 2 e nível 3, 2026-12-14: `docker compose config -q` sem erro e o arquivo executado com Compose v5.8.1; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

Linha a linha:

- `image: loja-caixa:1.0` é a imagem que você montou na seção 11. Se ela não existir, o Compose
  tenta baixá-la do registro e, sem achar, monta a partir do Dockerfile da pasta, pelo `build: .`
  (nível 1: este caminho não foi executado).
- `volumes:`, dentro do serviço, liga o volume `vendas` à pasta `/dados` do contêiner, onde o script
  grava.
- `volumes:`, sem recuo, no fim, declara o volume nomeado `vendas`. O Compose põe o nome do projeto,
  que é o nome da pasta, na frente: o volume se chama `caixa_vendas`.
- Não há `ports:`. A caixa não recebe conexão nenhuma: grava, mostra e termina.

**Subir, derrubar e subir de novo.** Na pasta `caixa`:

```bash
docker compose up
docker compose up
docker compose down
docker volume ls
docker compose up
```

*Nível 3, 2026-12-14: rodaram no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2 e Compose v5.8.1; o `docker volume ls` rodou com `--filter name=caixa`, porque a máquina de teste tinha outros volumes; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

Aqui o `up` vai sem o `-d`: a caixa termina em menos de um segundo, e o Compose mostra a saída dela e
devolve o terminal. O que deve aparecer:

- primeiro `up`: `Volume caixa_vendas Created`, `Network caixa_default Created`, a linha
  `caixa-1  | Vendas guardadas: 1` e, no fim, `caixa-1 exited with code 0`, que quer dizer que
  terminou sem erro.
- segundo `up`: `Vendas guardadas: 2`. O mesmo contêiner rodou de novo, e as duas vendas estão no
  volume.
- `down`: `Removed` para o contêiner e para a rede. O volume não aparece: o `down` não apaga volume
  nomeado.
- `docker volume ls`: o `caixa_vendas` continua na lista, ao lado de volumes de outros projetos que
  existirem na máquina.
- terceiro `up`: `Vendas guardadas: 3`, com as duas vendas de antes. O contêiner é novo; o dado
  sobreviveu, porque morava no volume.

**Agora com o `-v`.**

```bash
docker compose down -v
docker volume ls
docker compose up
docker compose down -v
```

*Nível 3, 2026-12-14: mesmas versões e mesmo arquivo de saída do bloco anterior.*

- `down -v`: além do contêiner e da rede, `Volume caixa_vendas Removed`. No teste, ele não pediu
  confirmação.
- `docker volume ls`: o `caixa_vendas` saiu da lista.
- `up`: `Volume caixa_vendas Created` de novo e `Vendas guardadas: 1`. O volume é novo e vazio: as
  três vendas se perderam.
- o último `down -v` deixa a máquina sem nada da caixa, a não ser as imagens.

**Por que o usuário `caixa` consegue gravar.** A documentação da Docker diz que um volume vazio,
montado sobre uma pasta da imagem que já tem conteúdo, recebe uma cópia dessa pasta. No teste, o
usuário `caixa` gravou no volume novo sem nenhum ajuste de permissão.

**O equívoco comum.** Achar que o `docker compose down` apaga tudo, ou que o dado mora no
contêiner. O `down` apaga contêiner e rede e guarda o volume nomeado; o `down -v` apaga o volume
também, sem volta. O banco de dados dos laboratórios de Orquestração e de Modelagem guarda os dados
num volume nomeado do mesmo jeito, o `postgres-db-volume`: lá, um `down -v` apaga o banco inteiro.

**Memória e disco medidos.** A imagem `loja-caixa:1.0` ocupou 13.1MB em disco, e o volume com três
vendas, 132 B. Para medir a memória, um contêiner da imagem ficou parado num `sleep`, porque o
script termina antes de o `docker stats` conseguir medir: usou 588 KiB.

**Limpar as imagens.** Para apagar as duas imagens desta seção e liberar o disco,
`docker image rm loja-caixa:1.0 alpine:3.25.0` (nível 1, conferido em
https://docs.docker.com/reference/cli/docker/image/rm/; a regra de permissão do agente que rodou o
laboratório proíbe apagar imagem).

---

[Índice](../README.md#capítulos) · [Anterior: 11. Dockerfile mínimo: a sua própria imagem](11-dockerfile-minimo.md) · [Próximo: 13. Como desfazer](13-como-desfazer.md)
