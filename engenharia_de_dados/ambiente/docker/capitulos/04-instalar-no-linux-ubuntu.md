---
title: "4. Instalar no Linux (Ubuntu)"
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

[Índice](../README.md#capítulos) · [Anterior: 3. O terminal e os comandos mínimos](03-o-terminal-e-os-comandos-minimos.md) · [Próximo: 5. Instalar no Windows: WSL2](05-instalar-no-windows.md)

## 4. Instalar no Linux (Ubuntu)

A documentação da Docker suporta, em 2026-12-03, o Ubuntu 26.10, 26.04 LTS, 24.04 LTS e 22.04 LTS,
em 64 bits. Derivadas como o Linux Mint não são oficialmente suportadas. O método abaixo cadastra
no `apt`, o instalador de programas do Ubuntu, o endereço de onde a Docker distribui o Docker
oficial, e o Compose vem junto, como plugin.

**Antes do primeiro comando: direito de administrador.** Os comandos desta seção começam com
`sudo`, que roda o comando como administrador e pode pedir a sua senha. Em máquina da empresa sem
esse direito, a instalação depende do suporte.

**Se o suporte já instalou o Docker e o git**, rode `git --version` e `docker ps`: se o primeiro
mostrar a versão e o segundo uma tabela, mesmo vazia, sem erro de permissão, pule para a seção 7.

**Como colar.** Copie o bloco inteiro, clique no terminal, cole com Ctrl-Shift-V e aperte Enter. O
Ctrl-Shift-V cola no GNOME Terminal, um terminal do Linux, e no Windows Terminal, o aplicativo de
terminal do Windows; no GNOME Terminal, o Ctrl-V não cola, mas o botão direito tem a opção Colar.
Espere o terminal voltar a aceitar comandos antes do próximo bloco; a saída é longa, e é normal.
Quando o `sudo` pedir senha, digite a do seu usuário do Linux: por padrão, nada aparece enquanto
você digita.

**Passo 1, remover pacotes não oficiais que conflitam.** O comando tira versões do Docker que não
vêm da Docker e conflitam com a oficial; se não houver nenhuma, o `apt` pode avisar que nenhum
desses pacotes está instalado, e é o esperado. Imagens,
contêineres, volumes e redes em `/var/lib/docker/` não são apagados por ele.

```bash
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)
```

*Nível 1, 2026-12-03: copiado de https://docs.docker.com/engine/install/ubuntu/; não executado pela mentoria.*

Se o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

**Passo 2, cadastrar o endereço da Docker.** São dois blocos. O primeiro atualiza a lista de pacotes
e instala dois de que o segundo precisa.

```bash
sudo apt update
sudo apt install ca-certificates curl
```

Se o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

O segundo cadastra o endereço de onde o `apt` baixa o Docker oficial.

```bash
# Add Docker's official GPG key:
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
```

*Nível 1, 2026-12-03, para os dois blocos: copiados de https://docs.docker.com/engine/install/ubuntu/, separados para que o `apt install` feche o seu bloco; não executados pela mentoria.*

**Passo 3, instalar.** Este comando instala o Docker Engine, a linha de comando, o `containerd`, o
Buildx e o plugin do Compose, na versão mais recente que a Docker publica.

```bash
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

*Nível 1, 2026-12-03: copiado de https://docs.docker.com/engine/install/ubuntu/; não executado pela mentoria.*

Quando o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

**Passo 4, conferir o serviço e o primeiro teste.** O serviço é o programa que o Linux mantém
rodando em segundo plano. Se o `status` não mostrar o serviço rodando,
o `start` o inicia. O `hello-world` baixa uma imagem de teste, roda e imprime uma mensagem de
confirmação.

```bash
sudo systemctl status docker --no-pager
sudo systemctl start docker
sudo docker run hello-world
```

*Nível 1, 2026-12-03: copiado de https://docs.docker.com/engine/install/ubuntu/, com o `--no-pager`, que devolve o terminal em vez de abrir uma tela de rolagem, conferido em https://www.freedesktop.org/software/systemd/man/latest/systemctl.html; não executado pela mentoria com `sudo` (a seção 8 executa o `hello-world` sem `sudo`, no nível 3).*

No `status`, a linha `Active` deve dizer `active (running)`.

**Passo 5, usar o Docker sem `sudo`.** Os laboratórios rodam `docker` sem `sudo`. Para isso, o
seu usuário entra no grupo `docker`, a lista de usuários que podem usar o Docker. Depois, a
documentação manda sair e entrar de novo na sessão, o período entre entrar na sua conta e sair dela.

```bash
sudo groupadd docker
sudo usermod -aG docker $USER
newgrp docker
docker run hello-world
```

*Nível 1, 2026-12-03: copiado de https://docs.docker.com/engine/install/linux-postinstall/; não executado pela mentoria.*

O `groupadd` deve responder `groupadd: group 'docker' already exists`: é esperado, porque a
instalação pelo pacote já cria o grupo, como na máquina de teste
(`lab/saidas/nivel3-linux-2026-12-03-grupo-e-systemd.txt`). Siga.

Para sair e entrar de novo: no Ubuntu, saia da sua conta e entre outra vez, ou reinicie o
computador. No WSL2, que roda numa máquina virtual leve, feche o Ubuntu, rode `wsl --shutdown` no
PowerShell, que desliga essa máquina virtual e fecha na hora tudo que roda no Ubuntu (salve antes o
que estiver aberto lá), e abra o Ubuntu de novo. A Docker pede sair e entrar e, em máquina virtual,
reiniciá-la.

**Atenção.** Pertencer ao grupo `docker` equivale a ter acesso de administrador (root) na máquina.
Numa máquina da empresa, a entrada no grupo pede aprovação de quem responde por segurança, e não só
ciência. Sem o grupo, cada comando do Docker precisa de `sudo` na frente, porque, por padrão, só o
administrador fala com o Docker. E as portas que um contêiner publica passam por fora das regras do firewall `ufw`; os
comandos desta apostila publicam a porta só na sua máquina, em `127.0.0.1`.

Agora instale o git (seção 7) e rode o comando de checagem (seção 10).

---

[Índice](../README.md#capítulos) · [Anterior: 3. O terminal e os comandos mínimos](03-o-terminal-e-os-comandos-minimos.md) · [Próximo: 5. Instalar no Windows: WSL2](05-instalar-no-windows.md)
