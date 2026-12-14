---
title: "Referências e Fontes verificadas (2026-12-03 e 2026-12-14)"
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

[Índice](../README.md#capítulos) · [Anterior: 20. Glossário](20-glossario.md)

## Referências

Documentação oficial, consultada nas datas indicadas.

- Docker, conceitos: contêiner, imagem e registro (2026-12-03). https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-container/
- Docker, instalação do Docker Engine no Ubuntu (2026-12-03). https://docs.docker.com/engine/install/ubuntu/
- Docker, passos depois da instalação no Linux (2026-12-03). https://docs.docker.com/engine/install/linux-postinstall/
- Docker Compose, referência da linha de comando (2026-12-03). https://docs.docker.com/reference/cli/docker/compose/
- Docker, referência do Dockerfile (2026-12-14). https://docs.docker.com/reference/dockerfile/
- Docker, boas práticas de build (2026-12-14). https://docs.docker.com/build/building/best-practices/
- Docker, volumes (2026-12-14). https://docs.docker.com/engine/storage/volumes/
- Docker Compose, volumes no arquivo do Compose (2026-12-14). https://docs.docker.com/reference/compose-file/volumes/
- Microsoft, instalar o WSL (2026-12-03). https://learn.microsoft.com/en-us/windows/wsl/install
- Microsoft, configuração do WSL (2026-12-03). https://learn.microsoft.com/en-us/windows/wsl/wsl-config
- Ubuntu, linha de comando para iniciantes (2026-12-03). https://ubuntu.com/tutorials/command-line-for-beginners
- Git, o livro Pro Git, primeiros passos (2026-12-03). https://git-scm.com/book/en/v2/Getting-Started-First-Time-Git-Setup
- Alpine Linux, versões (2026-12-14). https://alpinelinux.org/releases/

## Fontes verificadas (2026-12-03 e 2026-12-14)

Abertas em 2026-12-14, para as seções 11 e 12 e o que mudou com elas:

- Dockerfile como documento de texto com as instruções para montar uma imagem; `FROM` abre a montagem a partir de uma imagem base; `RUN` executa e grava o resultado numa camada nova; `COPY` copia da pasta de montagem; `USER` vale para o resto da montagem e para o contêiner; `CMD` é o padrão do contêiner, e argumentos do `docker run` o substituem. https://docs.docker.com/reference/dockerfile/
- Tag que pode passar a apontar para outra imagem, versão fixada da imagem base e `USER` para um usuário sem privilégio quando o serviço funciona sem ele. https://docs.docker.com/build/building/best-practices/
- Argumento de build e variável de ambiente não servem para segredo, porque ficam na imagem final. https://docs.docker.com/build/building/secrets/
- `docker build` como apelido de `docker buildx build`, e `-t` com nome e tag. https://docs.docker.com/reference/cli/docker/image/build/
- `--check` confere o Dockerfile sem montar a imagem. https://docs.docker.com/reference/cli/docker/buildx/build/
- `docker image ls`. https://docs.docker.com/reference/cli/docker/image/ls/
- `docker run --rm` apaga o contêiner quando ele termina. https://docs.docker.com/reference/cli/docker/container/run/
- Dado gravado na camada do contêiner não sobrevive quando o contêiner deixa de existir. https://docs.docker.com/engine/storage/
- Volume fora do ciclo de vida do contêiner; volume vazio montado sobre pasta com conteúdo recebe uma cópia dela. https://docs.docker.com/engine/storage/volumes/
- Volumes nomeados na declaração `volumes` do arquivo do Compose. https://docs.docker.com/reference/compose-file/volumes/
- Com `build` e `image` e sem `pull_policy`, o Compose tenta baixar a imagem e monta a partir do código se não a achar. https://docs.docker.com/reference/compose-file/build/
- `docker compose down` remove contêineres e redes; `-v` remove também os volumes nomeados declarados. https://docs.docker.com/reference/cli/docker/compose/down/
- O nome do projeto vem da pasta onde está o `compose.yaml`. https://docs.docker.com/compose/how-tos/project-name/
- `docker volume ls`. https://docs.docker.com/reference/cli/docker/volume/ls/
- Docker Engine 29.10.2, de 2026-12-10, como versão mais recente nas notas. https://docs.docker.com/engine/release-notes/29/
- Alpine 3.25.0, lançada em 2026-12-03, e a tag `3.25.0` no Docker Hub, com o digest `sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc`. https://alpinelinux.org/posts/alpine-3.25.0-released/ e https://hub.docker.com/_/alpine
- `postgres-db-volume` como volume nomeado do banco nos laboratórios de Orquestração e de Modelagem; no de Orquestração, a imagem própria montada com `build: ./runner`. https://github.com/carreiradadosia/apostilas/blob/main/engenharia_de_dados/orquestracao/airflow/lab/docker-compose.yaml e https://github.com/carreiradadosia/apostilas/blob/main/engenharia_de_dados/modelagem/dbt/lab/docker-compose.yaml

Abertas em 2026-12-03, para o resto da apostila:

- Contêiner como processo isolado; uma tag pode passar a apontar para outra imagem; o `docker run` baixa a imagem que falta; no Windows e no Mac, o Docker Desktop roda os contêineres Linux numa pequena máquina virtual. https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-container/
- Imagem como pacote que não muda depois de pronta. https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-an-image/
- Registro e Docker Hub como registro padrão. https://docs.docker.com/get-started/docker-concepts/the-basics/what-is-a-registry/
- Volume como armazenamento persistente gerenciado pelo Docker. https://docs.docker.com/engine/storage/volumes/
- Compose como ferramenta de aplicações com vários contêineres num arquivo YAML. https://docs.docker.com/compose/
- Versões do Ubuntu suportadas, remoção de pacotes conflitantes, repositório `apt`, pacotes, `systemctl`, `hello-world`, aviso de firewall, ausência de menção ao WSL e desinstalação. https://docs.docker.com/engine/install/ubuntu/
- Mensagem do `systemctl` sem o systemd e `list-unit-files` que lê do disco sem ele, no código do systemd. https://github.com/systemd/systemd/blob/main/src/shared/bus-util.c e https://github.com/systemd/systemd/blob/main/src/systemctl/systemctl-util.c
- `ps -p` escolhe o processo pelo número, e `-o comm=` mostra só o nome, sem a linha de títulos. https://man7.org/linux/man-pages/man1/ps.1.html
- Grupo `docker`, o aviso de que ele dá privilégio de root, o grupo criado pelo pacote em algumas distribuições, `sudo` sem ele, sair e entrar de novo na sessão e, em máquina virtual, reiniciá-la, e o erro de permissão no `.docker/config.json` depois de um `sudo`. https://docs.docker.com/engine/install/linux-postinstall/
- Docker Engine sob a licença Apache 2.0; assinatura paga só para o Engine obtido pelo Docker Desktop em empresa acima dos limites. https://docs.docker.com/engine/
- `sudo` roda um comando como outro usuário, e a política pode pedir a senha. https://www.sudo.ws/docs/man/sudo.man/
- Por padrão, o `sudo` não mostra a senha digitada. https://www.sudo.ws/docs/man/sudoers.man/
- `--no-pager` e a linha `Active: active (running)`. https://www.freedesktop.org/software/systemd/man/latest/systemctl.html
- Colar com Ctrl-Shift-V ou com o botão direito no GNOME Terminal, onde o Ctrl-V não cola. https://help.gnome.org/users/gnome-terminal/stable/txt-copy-paste.html.en
- Colar com Ctrl-V ou Ctrl-Shift-V no Windows Terminal. https://learn.microsoft.com/en-us/windows/terminal/customize-settings/actions
- O `apt-get` pergunta antes de seguir. https://manpages.debian.org/bookworm/apt/apt-get.8.en.html
- Docker Engine 29.10.1 como versão mais recente nas notas, de 2026-11-24. https://docs.docker.com/engine/release-notes/29/
- Compose v5.8.1 marcado como Latest. https://github.com/docker/compose/releases/tag/v5.8.1
- `docker compose` (v2) e `docker-compose` (v1, sem manutenção). https://docs.docker.com/compose/migrate/
- Chave `version:` obsoleta. https://docs.docker.com/reference/compose-file/version-and-name/
- `compose.yaml` como nome preferido. https://docs.docker.com/compose/intro/compose-application-model/
- Busca do arquivo na pasta atual sem `-f`; `ps`, `logs` e `config`. https://docs.docker.com/reference/cli/docker/compose/
- `up` e `up -d`. https://docs.docker.com/reference/cli/docker/compose/up/
- `down` e `down --volumes`. https://docs.docker.com/reference/cli/docker/compose/down/
- Sintaxe curta de `volumes`, bind mount, `ro` e caminho relativo à pasta do arquivo. https://docs.docker.com/reference/compose-file/container-spec/
- Sintaxe de `ports`, inclusive com endereço `127.0.0.1`. https://docs.docker.com/reference/compose-file/workload-spec/
- `-p 8080:80` publica a porta 8080 em todos os endereços da máquina; `-p 127.0.0.1:8080:80` a deixa acessível só a partir da própria máquina. https://docs.docker.com/engine/network/port-publishing/
- `docker run -d` e `--name`. https://docs.docker.com/reference/cli/docker/container/run/
- `docker ps -a`. https://docs.docker.com/reference/cli/docker/container/ls/
- `docker stop`. https://docs.docker.com/reference/cli/docker/container/stop/
- `docker rm`. https://docs.docker.com/reference/cli/docker/container/rm/
- `docker image rm`. https://docs.docker.com/reference/cli/docker/image/rm/
- nginx como servidor web. https://nginx.org/en/
- Pasta `/usr/share/nginx/html` para conteúdo estático na imagem oficial; tags `1.30.8-alpine` e `stable-alpine` com o mesmo digest, lidos pela API do Docker Hub. https://hub.docker.com/_/nginx
- Instalação do Docker Desktop no Windows, que depende do WSL 2. https://docs.docker.com/desktop/setup/install/windows-install/
- Integração com o WSL e remoção do Docker Engine da distribuição antes do Docker Desktop. https://docs.docker.com/desktop/features/wsl/
- Projeto no sistema de arquivos do Linux, longe de `/mnt/c`. https://docs.docker.com/desktop/features/wsl/best-practices/
- Licença do Docker Desktop: grátis abaixo de 250 funcionários e de 10 milhões de dólares de receita anual, e para uso pessoal, educacional e código aberto não comercial. https://docs.docker.com/subscription/desktop-license/
- Docker Desktop no Mac e requisitos. https://docs.docker.com/desktop/setup/install/mac-install/
- `wsl --install`, PowerShell como administrador, requisito de Windows, reinício, `--list --online`, `-d` e `--web-download`. https://learn.microsoft.com/en-us/windows/wsl/install
- O que o `wsl --install` liga e instala; usuário e senha do Linux; senha que não aparece; `sudo`. https://learn.microsoft.com/en-us/windows/wsl/setup/environment
- `wsl -l -v`, `--set-version`, piso de versão do WSL 2, `wsl --update`, `wsl --shutdown`, que desliga a máquina virtual leve do WSL 2, e `wsl --unregister`, que apaga a distribuição para sempre. https://learn.microsoft.com/en-us/windows/wsl/basic-commands
- Abrir o Windows PowerShell como administrador pelo menu Iniciar. https://learn.microsoft.com/en-us/powershell/scripting/windows-powershell/starting-windows-powershell
- `winver` mostra a versão do Windows. https://learn.microsoft.com/en-us/windows/wsl/install-manual
- Virtualização, que muitos computadores já trazem ligada e que se liga na UEFI ou BIOS. https://support.microsoft.com/en-us/windows/enable-virtualization-on-windows-c5578302-6e43-4b4b-a449-8ced115f58e1
- Conferir a virtualização na aba Desempenho do Gerenciador de Tarefas, em CPU, pela linha `Virtualization: Enabled` da imagem da página. https://docs.docker.com/desktop/troubleshoot-and-support/troubleshoot/topics/
- Erro 0x80370102 com a virtualização desligada. https://learn.microsoft.com/en-us/windows/wsl/troubleshooting
- WSL 2 nas edições Home; Virtual Machine Platform. https://learn.microsoft.com/en-us/windows/wsl/faq
- `localhostForwarding`, ligado por padrão, que deixa as portas abertas em `localhost` no WSL 2 acessíveis pelo `localhost` do Windows; systemd, `/etc/wsl.conf` editado com `sudo`, WSL antigo que precisa de atualização, conferência sugerida com `systemctl list-unit-files`, `wsl.exe --shutdown`, metade da memória, `.wslconfig` e "WSL Settings". https://learn.microsoft.com/en-us/windows/wsl/wsl-config
- Arquivos no sistema do Linux, `/mnt/c` e `explorer.exe .`. https://learn.microsoft.com/en-us/windows/wsl/filesystems
- Disco virtual `ext4.vhdx`, 1 TB visível e aviso sobre `AppData`. https://learn.microsoft.com/en-us/windows/wsl/disk-space
- Ctrl-Alt-T, `pwd`, `ls`, `cd`, `mkdir`, `cat`, `echo` com `>` e o ponto como pasta atual. https://ubuntu.com/tutorials/command-line-for-beginners
- `mkdir -p` sem erro quando a pasta já existe. https://www.gnu.org/software/coreutils/manual/html_node/mkdir-invocation.html
- `tee -a` acrescenta ao fim do arquivo, sem sobrescrever. https://www.gnu.org/software/coreutils/manual/html_node/tee-invocation.html
- Permissão de execução, o `x`. https://ubuntu.com/server/docs/tutorial/welcome-to-the-terminal/
- `chmod +x` e `./script.sh`. https://wiki.ubuntu.com/Bash_scripting_for_beginners
- Instalar o git no Linux. https://git-scm.com/install/linux
- Git for Windows, sem menção ao WSL. https://git-scm.com/install/windows
- Instalar o git no Mac. https://git-scm.com/install/mac
- `git config --global user.name` e `user.email`, uma vez por máquina. https://git-scm.com/book/en/v2/Getting-Started-First-Time-Git-Setup
- `git init` e `git clone`. https://git-scm.com/book/en/v2/Git-Basics-Getting-a-Git-Repository
- `git status`, `git add` e `git commit -m`. https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository
- `git log`. https://git-scm.com/book/en/v2/Git-Basics-Viewing-the-Commit-History
- `git clone <repositório> [<pasta>]`. https://git-scm.com/docs/git-clone
- Download ZIP sem histórico. https://docs.github.com/en/repositories/working-with-files/using-files/downloading-source-code-archives
- Abrir o Terminal no Mac. https://support.apple.com/guide/terminal/open-or-quit-terminal-apd5265185d-f365-44cb-8b09-71a064a42125/mac
- Compose 2.14.0, 4 GB de memória e 10 GB de disco como requisitos do laboratório de Orquestração. https://github.com/carreiradadosia/apostilas/blob/main/engenharia_de_dados/orquestracao/airflow/lab/README.md

---

[Índice](../README.md#capítulos) · [Anterior: 20. Glossário](20-glossario.md)
