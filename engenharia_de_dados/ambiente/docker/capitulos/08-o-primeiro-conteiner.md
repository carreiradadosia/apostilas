---
title: "8. O primeiro contêiner"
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

[Índice](../README.md#capítulos) · [Anterior: 7. O mínimo de git](07-o-minimo-de-git.md) · [Próximo: 9. Compose](09-compose.md)

## 8. O primeiro contêiner

Três palavras antes do primeiro comando:

- **Imagem:** o pacote com tudo que um contêiner precisa para começar, dos arquivos do sistema ao
  programa e à configuração. Depois de pronta, ela não muda.
- **Contêiner:** um processo comum do computador, rodando isolado do resto, com os próprios
  arquivos e a própria visão do sistema. Ele nasce de uma imagem.
- **Registro:** o serviço que guarda imagens para quem tem acesso baixar. O Docker Hub é o registro
  público da Docker e o padrão.

O `docker run` cria e inicia um contêiner. Se a imagem não está na máquina, ele a baixa do registro
antes. O `--name` dá um nome ao contêiner; sem ele, o Docker inventa um.

```bash
docker run --name primeiro-conteiner hello-world
docker ps -a
docker rm primeiro-conteiner
```

*Nível 3, 2026-12-03, para `docker run` e `docker ps -a`: rodaram no Ubuntu 24.04.5 com Docker Engine 28.3.3; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`. O `docker rm` está no nível 1, conferido em https://docs.docker.com/reference/cli/docker/container/rm/: a regra de permissão do agente que rodou o laboratório proíbe apagar contêiner.*

O que deve aparecer:

- `docker run`: primeiro `Unable to find image 'hello-world:latest' locally` e as linhas do
  download; depois `Hello from Docker!` e `This message shows that your installation appears to be
  working correctly.` O contêiner imprime isso e termina.
- `docker ps -a`: lista todos os contêineres, inclusive os parados. O `primeiro-conteiner` aparece
  com o status `Exited (0)`, que quer dizer que terminou sem erro.
- `docker rm`: apaga o contêiner. A imagem continua na máquina.

Se aparecer `Cannot connect to the Docker daemon ... Is the docker daemon running?`, o daemon, o
serviço do Docker que roda em segundo plano, não está de pé: `sudo systemctl start docker`. Se o
Docker recusar o comando por falta de permissão, o seu usuário ainda não entrou no grupo `docker`:
veja o passo 5 da seção 4, que mostra também como sair e entrar na sessão.

**Um contêiner que fica de pé.** O `hello-world` termina sozinho. Um servidor web, não: ele fica
esperando visitas. O nginx é um servidor web, e a imagem dele no Docker Hub mostra uma página de
boas-vindas. O `-d` roda o contêiner em segundo plano e devolve o terminal; o
`-p 127.0.0.1:8080:80` liga a porta 8080 da sua máquina à porta 80 do contêiner, e o `127.0.0.1` a
deixa só na sua máquina: sem ele, a Docker publica a porta em todos os endereços da máquina, ao
alcance de outras máquinas da rede. A versão vai fixada na imagem,
`nginx:1.30.8-alpine`, para o laboratório não mudar sozinho: uma tag pode passar a apontar para
outra imagem.

```bash
docker run -d --name vitrine-local -p 127.0.0.1:8080:80 nginx:1.30.8-alpine
docker ps
```

*Nível 3, 2026-12-03: rodaram no Ubuntu 24.04.5 com Docker Engine 28.3.3 e a imagem nginx:1.30.8-alpine; saída em `lab/saidas/nivel3-linux-2026-12-03-porta-local.txt`.*

O `docker ps` mostra o `vitrine-local` com o status `Up` e, na coluna `PORTS`,
`127.0.0.1:8080->80/tcp`. Abra o navegador em http://localhost:8080; `localhost` é o nome da sua
própria máquina. No Windows, use o navegador do próprio Windows: pela documentação do WSL, as portas abertas em
`localhost` no Ubuntu chegam ao `localhost` do Windows; a mentoria não testou. Deve aparecer a página "Welcome to nginx!". No teste da mentoria, a página
respondeu com esse título, e o contêiner ocupou cerca de 15 MB de memória; a consulta feita logo
depois do `docker run` veio vazia, então, se a página não abrir, espere alguns segundos e recarregue.
Pelo endereço da máquina na rede local, a conexão foi recusada, como esperado.

Se o `docker run` disser `port is already allocated`, outro programa ou contêiner já usa a porta
8080: pare o que está nela ou troque para `-p 127.0.0.1:8081:80` e abra http://localhost:8081.

**Parar e apagar.**

```bash
docker stop vitrine-local
docker rm vitrine-local
```

*Nível 3, 2026-12-03, para `docker stop`: rodou no Ubuntu 24.04.5 com Docker Engine 28.3.3, e o `vitrine-local` passou a `Exited (0)`; saída em `lab/saidas/nivel3-linux-2026-12-03-porta-local.txt`. O `docker rm` está no nível 1, conferido em https://docs.docker.com/reference/cli/docker/container/rm/, pelo mesmo motivo do bloco anterior.*

O `stop` para o contêiner; o `rm` apaga. Depois dos dois, `docker ps -a` não mostra mais o
`vitrine-local`. Para apagar também as imagens e liberar disco, `docker image rm hello-world
nginx:1.30.8-alpine` (nível 1, conferido em https://docs.docker.com/reference/cli/docker/image/rm/).

---

[Índice](../README.md#capítulos) · [Anterior: 7. O mínimo de git](07-o-minimo-de-git.md) · [Próximo: 9. Compose](09-compose.md)
