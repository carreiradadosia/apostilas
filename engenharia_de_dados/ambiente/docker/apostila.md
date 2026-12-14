---
title: "Ambiente local: terminal, git e Docker"
date: 2026-12-03
type: apostila
status: draft
project: zambotto-mentoria
tags:
  - engenharia-de-dados
  - ambiente
  - docker
  - apostila
  - mentoria
---

# Ambiente local: terminal, git e Docker

Esta apostila deixa a sua máquina pronta para os laboratórios da trilha de Engenharia de Dados. Ela
parte do zero: abrir o terminal, andar entre pastas, rodar um script, instalar o Docker com o
Compose, baixar um laboratório com o git e subir os primeiros contêineres. Sem Python. No Windows,
o Linux roda numa máquina virtual leve que o WSL2, um recurso do Windows, cria e cuida sozinho.

## Sumário

- [0. Como usar esta apostila](#0-como-usar-esta-apostila)
- [1. Objetivo pedagógico](#1-objetivo-pedagógico)
- [2. Contexto de negócio](#2-contexto-de-negócio)
- [3. O terminal e os comandos mínimos](#3-o-terminal-e-os-comandos-mínimos)
- [4. Instalar no Linux (Ubuntu)](#4-instalar-no-linux-ubuntu)
- [5. Instalar no Windows: WSL2](#5-instalar-no-windows-wsl2)
- [6. Mac: só a documentação oficial](#6-mac-só-a-documentação-oficial)
- [7. O mínimo de git](#7-o-mínimo-de-git)
- [8. O primeiro contêiner](#8-o-primeiro-contêiner)
- [9. Compose](#9-compose)
- [10. O comando de checagem](#10-o-comando-de-checagem)
- [11. Dockerfile mínimo: a sua própria imagem](#11-dockerfile-mínimo-a-sua-própria-imagem)
- [12. O volume que guarda o dado](#12-o-volume-que-guarda-o-dado)
- [13. Como desfazer](#13-como-desfazer)
- [14. Laboratório](#14-laboratório)
- [15. Exercícios e entregáveis](#15-exercícios-e-entregáveis)
- [16. Mini-desafio com solução](#16-mini-desafio-com-solução)
- [17. Rubrica de validação da aprendizagem](#17-rubrica-de-validação-da-aprendizagem)
- [18. Erros comuns e como corrigir](#18-erros-comuns-e-como-corrigir)
- [19. Plano de continuidade](#19-plano-de-continuidade)
- [20. Glossário](#20-glossário)
- [Referências](#referências)
- [Fontes verificadas (2026-12-03 e 2026-12-14)](#fontes-verificadas-2026-12-03-e-2026-12-14)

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

## 1. Objetivo pedagógico

Ao terminar esta apostila, você consegue:

- abrir o terminal, andar entre pastas e rodar um script, lendo na saída se o comando deu certo;
- instalar o Docker, com o Compose, e o git, no Ubuntu ou no Windows pelo WSL2, pela documentação
  oficial;
- baixar o laboratório da mentoria com `git clone`;
- conferir a máquina com o comando de checagem e resolver cada linha marcada com `FALTA`;
- rodar um contêiner, abrir uma porta só na sua máquina e derrubar tudo no fim;
- ler, linha a linha, um `compose.yaml` e um Dockerfile curtos;
- montar uma imagem sua a partir de um Dockerfile, com a versão da imagem de partida fixada e sem
  rodar o programa como administrador;
- guardar um dado num volume e dizer o que sobrevive ao `docker compose down` e o que some com o
  `docker compose down -v`.

Ficam fora, de propósito: Python e ambiente Python (os laboratórios da trilha rodam Python dentro
do contêiner), máquina virtual, nuvem e git além do mínimo para baixar um laboratório.

## 2. Contexto de negócio

Os laboratórios da trilha contam a história de uma rede de lojas fictícia. Nos de Orquestração e de
Modelagem e transformação, a rede já tem um banco de dados com as vendas e as ferramentas que
movem e transformam esse dado. Tudo isso roda em contêineres, na máquina de quem estuda.

Esta aula vem antes. Ela deixa a máquina pronta e mostra as peças com duas partes pequenas da
loja:

| Parte da loja | O que é no laboratório | Onde aparece |
|---|---|---|
| a vitrine | uma página servida por um servidor web, o nginx, numa porta só da sua máquina | seções 8 e 9 |
| a caixa | um programa curto que registra uma venda num arquivo e mostra as vendas guardadas | seções 11 e 12 |

A pergunta que puxa a aula é a de qualquer time de dados: o laboratório que roda na minha máquina
é o mesmo que roda na sua, e a venda registrada ontem continua lá hoje? A imagem com a versão
fixada e o Dockerfile respondem à primeira metade, porque deixam o ambiente escrito num arquivo, e
quem tem o arquivo monta o mesmo ambiente. O volume responde à segunda, porque guarda o dado fora
do contêiner.

## 3. O terminal e os comandos mínimos

O **terminal** é a janela onde você digita um comando em vez de clicar. Você escreve uma linha,
aperta Enter, e o computador responde logo abaixo. Os laboratórios da trilha são todos guiados por
comandos, então este é o primeiro passo.

**Como abrir.**

- **Ubuntu:** procure "Terminal" no menu de aplicativos ou use o atalho Ctrl-Alt-T, o mesmo na
  maioria dos Linux.
- **Windows:** o terminal dos laboratórios é o do Ubuntu que roda dentro do Windows, pelo WSL2
  (seção 5). Depois de instalado, abra pelo menu Iniciar, digitando "Ubuntu", ou pelo Windows
  Terminal, que cria um perfil para cada distribuição do WSL.
- **Mac:** veja a seção 6.

**Pasta e caminho.** Uma **pasta**, que o terminal chama de diretório, guarda arquivos e outras
pastas. O **caminho** é o endereço dela, com as pastas separadas por barra, como
`/home/<seu usuário>/ambiente-local`. O terminal sempre está dentro de uma pasta, a pasta atual.

| Comando | O que faz |
|---|---|
| `pwd` | mostra o caminho da pasta atual (de "print working directory") |
| `ls` | lista o que tem na pasta atual |
| `cd <pasta>` | entra numa pasta; `cd ..` volta uma pasta; `cd` sozinho volta à sua pasta pessoal |
| `mkdir <pasta>` | cria uma pasta (de "make directory") |
| `cat <arquivo>` | mostra o conteúdo de um arquivo |
| `echo "texto" > <arquivo>` | grava o texto num arquivo; o `>` manda a saída para o arquivo em vez da tela |

Experimente, um comando por vez:

```bash
pwd
mkdir ambiente-local
ls
cd ambiente-local
pwd
cd ..
```

*Nível 3, 2026-12-03: os comandos do bloco rodaram no bash 5.2.21, no Ubuntu 24.04.5; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

O que deve aparecer: o primeiro `pwd` mostra a sua pasta pessoal; o `ls` mostra `ambiente-local`
na lista; depois do `cd ambiente-local`, o `pwd` termina em `/ambiente-local`. O `mkdir` e o `cd`
não mostram nada quando dão certo. Se o terminal responder que a pasta não existe, confira o nome
com `ls` e digite igual ao que aparece na lista.

**Rodar um script.** Um **script** é um arquivo de texto com comandos, que o terminal executa em
sequência. Para rodar um script da pasta atual, escreva `./` antes do nome. O ponto representa a
pasta atual, e a barra separa a pasta do nome do arquivo: `./verificar-maquina.sh` quer dizer "o
`verificar-maquina.sh` desta pasta". Essa leitura junta duas informações das fontes do Ubuntu: o
ponto como pasta atual e o `./` no uso.

O arquivo só roda como programa se tiver a permissão de execução, o `x`. Sem ela, o terminal
responde `Permission denied` (ou "Permissão negada", com o sistema em português). O `chmod +x` dá
essa permissão:

```bash
chmod +x verificar-maquina.sh
./verificar-maquina.sh
```

*Nível 3, 2026-12-03: os comandos do bloco rodaram no bash 5.2.21, no Ubuntu 24.04.5, dentro da pasta do laboratório; a tentativa sem `chmod +x` deu `Permission denied` e código de saída 126; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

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

## 5. Instalar no Windows: WSL2

> **Aviso.** Os passos do Windows estão no nível 1 e ainda não foram executados nesta aula. Se um passo falhar, pare nele, copie a mensagem de erro e leve à mentoria ou ao suporte.

No Windows, os laboratórios rodam em Linux. Use o WSL2 com o Docker Engine dentro do Ubuntu; o
Docker Desktop, na seção 5.2, só se a TI da empresa exigir. O WSL2 se instala pelo PowerShell como
administrador; em máquina da empresa sem esse direito, depende do suporte. O Docker Engine sai sob a
licença Apache 2.0, e a Docker só cobra assinatura do Engine que vem dentro do Docker Desktop
(https://docs.docker.com/engine/).

### 5.1 WSL2 com Docker Engine dentro do Ubuntu

O **WSL2** é o recurso do Windows que roda um Linux, como o Ubuntu, dentro do Windows. O comando de instalação
da Microsoft pede Windows 10 versão 2004 (build 19041) ou mais nova, ou Windows 11: é o mínimo para
o `wsl --install`, o mesmo da apostila de Orquestração. O Docker Desktop, se a TI o exigir, pede
mais, o Windows 10 22H2 (seção 5.2). Para ver a versão, aperte a tecla do Windows com R, digite `winver` e clique
em OK; se aparecer um nome como 22H2, compare pelo número do build (OS Build), que a janela também
mostra: 19041 ou maior serve. O WSL2 existe nas edições Home do Windows 10 e do Windows 11, mas a mentoria não executou nada
nelas.

O WSL2 precisa da virtualização, que deixa o Windows rodar outro sistema, ligada. Muitos
computadores já vêm assim; confira no Gerenciador de Tarefas, aba Desempenho (Performance), em CPU:
a linha Virtualização deve indicar que está habilitada (no Windows em inglês,
`Virtualization: Enabled`). Se estiver desligada, ela se liga na BIOS ou UEFI, a configuração do computador que roda antes do
Windows, pelo passo a passo da Microsoft:
https://support.microsoft.com/en-us/windows/enable-virtualization-on-windows-c5578302-6e43-4b4b-a449-8ced115f58e1.

**Se o suporte já instalou para você**, confira. No PowerShell, aberto pelo menu Iniciar, `wsl -l -v`
deve listar o Ubuntu com `2` em `VERSION`. No Ubuntu, também pelo menu Iniciar, `git --version`
deve mostrar a versão, e `docker ps`, uma tabela, mesmo vazia, sem erro de permissão. Se tudo
passar, leia o passo 6 e siga para a seção 7. Se só o `docker ps` recusar por permissão, faça o
5.6; se faltar o Docker, comece no passo 4.

**Passo 1, instalar o WSL e o Ubuntu.** Abra o PowerShell, um terminal do próprio Windows, como
administrador: abra o menu Iniciar, digite `Windows PowerShell`, selecione Windows PowerShell e
escolha executar como administrador ("Run as administrator", no Windows em inglês). Rode:

```powershell
wsl --install
```

*Nível 1, 2026-12-03: copiado de https://learn.microsoft.com/en-us/windows/wsl/install; não executado nesta aula.*

O comando liga os recursos do WSL e da Virtual Machine Platform, baixa o kernel do Linux, define o
WSL 2 como padrão e instala o Ubuntu. Reinicie o Windows no fim. Se aparecer o texto de ajuda do
`wsl` em vez da instalação, o WSL já estava instalado: liste as distribuições com
`wsl --list --online` e instale com `wsl --install -d Ubuntu`. Se a instalação travar em 0,0%, use
`wsl --install --web-download -d Ubuntu`. Se falhar com o erro 0x80370102, a virtualização está
desligada na BIOS ou UEFI.

**Passo 2, primeiro uso.** Abra o Ubuntu pelo menu Iniciar. Ele pede um nome de usuário e uma
senha, que não têm relação com os do Windows. Ao digitar a senha, nada aparece na tela; é normal.
Essa conta pode usar `sudo`.

**Passo 3, conferir que é WSL 2.** No PowerShell:

```powershell
wsl -l -v
```

*Nível 1, 2026-12-03: copiado de https://learn.microsoft.com/en-us/windows/wsl/basic-commands; não executado nesta aula.*

A coluna `VERSION` do Ubuntu deve mostrar `2`. Se mostrar `1`, rode `wsl --set-version Ubuntu 2`.

**Passo 4, conferir o systemd.** O Docker Engine no Ubuntu é controlado pelo `systemctl`, que
depende do systemd, a parte do Linux que liga os serviços. Nas versões recentes do WSL, o Ubuntu já
sobe com o systemd. Sem ele, os comandos `systemctl` respondem
`System has not been booted with systemd as init system (PID 1). Can't operate.`

**4.1, no Ubuntu**, veja qual programa é o processo 1, o primeiro que o Linux liga:

```bash
ps -p 1 -o comm=
```

*Nível 3, 2026-12-03, no Ubuntu 24.04.5 fora do WSL2, onde mostrou `systemd` (`lab/saidas/nivel3-linux-2026-12-03-grupo-e-systemd.txt`); não executado no WSL2. A Microsoft sugere conferir com `systemctl list-unit-files --type=service` (https://learn.microsoft.com/en-us/windows/wsl/wsl-config), mas, pelo código do systemd, esse comando lista os serviços mesmo com o systemd desligado; por isso a apostila olha o processo 1.*

Se aparecer `systemd`, siga para o passo 5. Se aparecer outro nome, o systemd está desligado: faça
do 4.2 ao 4.5.

**4.2, no PowerShell**, rode `wsl --update`. O WSL pode ser a versão antiga, embutida no Windows.

**4.3, no Ubuntu**, rode o bloco abaixo, que acrescenta as linhas `[boot]` e `systemd=true` ao fim
do arquivo `/etc/wsl.conf`, sem apagar o resto:

```bash
sudo tee -a /etc/wsl.conf <<EOF
[boot]
systemd=true
EOF
```

*Nível 2, 2026-12-03: passou em `bash -n` (bash 5.2.21), sem executar. As duas linhas e o `wsl.exe --shutdown` vêm de https://learn.microsoft.com/en-us/windows/wsl/wsl-config (nível 1), que manda editar o arquivo com `sudo`; o `tee -a` acrescenta ao fim do arquivo, sem apagar o resto (https://www.gnu.org/software/coreutils/manual/html_node/tee-invocation.html).*

**4.4, no PowerShell**, rode `wsl --shutdown`. Ele fecha na hora o Ubuntu e tudo que roda nele:
salve antes o que estiver aberto lá.

**4.5, abra o Ubuntu de novo** e repita o 4.1: deve aparecer `systemd`.

**Passo 5, instalar o Docker dentro do Ubuntu.** Todos os blocos deste passo rodam no terminal do
Ubuntu, na ordem, com saída longa. Uma ressalva honesta: a página de instalação da Docker no Ubuntu
não menciona o WSL, e nenhuma página oficial da Docker lida em 2026-12-03 trata do Docker Engine
dentro do WSL2 sem o Docker Desktop. A mentoria usa os passos do Ubuntu porque, dentro do WSL2, é um
Ubuntu.

**5.1, remover pacotes não oficiais que conflitam.** O comando tira versões do Docker que não vêm da
Docker; se não houver nenhuma, o `apt` pode avisar que nenhum desses pacotes está instalado, e é o
esperado. Imagens, contêineres, volumes e redes em `/var/lib/docker/` não são apagados por ele.

```bash
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)
```

Se o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

**5.2, preparar o `apt`.** Atualiza a lista de pacotes e instala dois de que o 5.3 precisa.

```bash
sudo apt update
sudo apt install ca-certificates curl
```

Se o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

**5.3, cadastrar o endereço da Docker** de onde o `apt` baixa o Docker oficial.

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

**5.4, instalar o Docker Engine,** com a linha de comando e o plugin do Compose.

```bash
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Quando o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

**5.5, conferir o serviço.**

```bash
sudo systemctl status docker --no-pager
```

*Nível 1, 2026-12-03, para os blocos de 5.1 a 5.5: copiados de https://docs.docker.com/engine/install/ubuntu/, em blocos separados para que cada `apt install` feche o seu; o `--no-pager` vem de https://www.freedesktop.org/software/systemd/man/latest/systemctl.html; não executados nesta aula.*

A linha `Active` deve dizer `active (running)`. Se não disser, rode `sudo systemctl start docker`.

**5.6, usar o Docker sem `sudo`.** O seu usuário do Ubuntu entra no grupo `docker`, que equivale a
acesso de administrador na máquina; numa máquina da empresa, isso pede aprovação de quem responde
por segurança. Sem o grupo, cada comando do Docker precisa de `sudo` na frente.

```bash
sudo groupadd docker
sudo usermod -aG docker $USER
newgrp docker
```

*Nível 1, 2026-12-03: copiado de https://docs.docker.com/engine/install/linux-postinstall/; não executado nesta aula.*

O `groupadd` deve responder `groupadd: group 'docker' already exists`: é esperado, porque a
instalação pelo pacote já cria o grupo, como na máquina de teste
(`lab/saidas/nivel3-linux-2026-12-03-grupo-e-systemd.txt`). Siga.

Depois, salve o que estiver aberto no Ubuntu, feche-o, rode `wsl --shutdown` no PowerShell e abra o
Ubuntu de novo: a Docker pede renovar a sessão, e o `wsl --shutdown` desliga a máquina virtual do
WSL2, fechando na hora tudo que roda no Ubuntu. Depois, instale o git (seção 7) e rode o comando de
checagem (seção 10).

**Passo 6, trabalhar na pasta do Linux.** Guarde os laboratórios na sua pasta pessoal do Ubuntu,
como `/home/<seu usuário>/ambiente-local`, e não em `/mnt/c/...`, que é o disco C: do Windows
visto de dentro do Linux. A Microsoft e a Docker recomendam o sistema de arquivos do Linux, porque
cruzar os dois sistemas deixa tudo bem mais lento. Para abrir a pasta atual do Ubuntu no
Explorador de Arquivos do Windows, rode `explorer.exe .`, com o ponto no fim.

**Memória e disco no WSL2.** Por padrão, o WSL2 recebe metade da memória do Windows: numa máquina
de 8 GB, 4 GB. Isso cabe nesta aula, em que o contêiner da vitrine usou cerca de 15 MB, e bate sem
folga com a referência de 4 GB do laboratório de Orquestração; a mentoria não testou com 8 GB, então
confira a linha Memória da checagem. O limite muda
no aplicativo "WSL Settings", do menu Iniciar, ou no arquivo `.wslconfig` da sua pasta de usuário
do Windows, e só vale depois de `wsl --shutdown`. O disco do Ubuntu é um arquivo `ext4.vhdx` que
cresce com o uso; por isso o Linux enxerga 1 TB, o tamanho máximo, mesmo que o seu C: seja menor.
Confira o espaço livre do C: no próprio Windows. E não mexa nos arquivos do WSL dentro de `AppData`
com ferramentas do Windows: a Microsoft avisa que isso pode corromper a distribuição.

### 5.2 Docker Desktop, só se a TI exigir

O **Docker Desktop** é o aplicativo da Docker que roda os contêineres Linux numa pequena máquina
virtual que ele mesmo gerencia. A mentoria não executou este caminho. Instale pela documentação
oficial, https://docs.docker.com/desktop/setup/install/windows-install/, e ligue a integração com o
Ubuntu por https://docs.docker.com/desktop/features/wsl/. Ele também depende do WSL2, e a Docker
manda desinstalar o Docker Engine de dentro da distribuição do WSL antes de ligar a integração: não
use os dois juntos. Em empresa, o uso grátis vale só abaixo de 250 funcionários **e** de 10 milhões
de dólares de receita anual (https://docs.docker.com/subscription/desktop-license/). Com a
integração ligada, siga da seção 7 em diante no terminal do Ubuntu, guardando os laboratórios na
pasta do Linux, como no passo 6 da seção 5.1.

## 6. Mac: só a documentação oficial

A mentoria não tem roteiro próprio para Mac e não testou nada nele. Os links abaixo foram abertos
em 2026-12-03.

- Abrir o Terminal: https://support.apple.com/guide/terminal/open-or-quit-terminal-apd5265185d-f365-44cb-8b09-71a064a42125/mac
- Instalar o git: https://git-scm.com/install/mac
- Instalar o Docker Desktop, que traz o Compose: https://docs.docker.com/desktop/setup/install/mac-install/
  (Apple silicon e Intel, macOS na versão atual ou nas duas anteriores, pelo menos 4 GB de RAM)

A licença do Docker Desktop no Mac é a mesma da seção 5.

## 7. O mínimo de git

O **git** guarda versões de uma pasta de projeto. Um **repositório** é essa pasta com o histórico
dentro; cada versão gravada é um **commit**. Nos laboratórios, você usa o git para trazer uma cópia
do repositório da mentoria para a sua máquina, o `git clone`. Ramos, pull request e trabalho em
equipe ficam fora desta aula.

**Instalar.** No Ubuntu, inclusive no Ubuntu do WSL2:

```bash
sudo apt-get install git
```

*Nível 1, 2026-12-03: conferido em https://git-scm.com/install/linux; a página mostra o comando como administrador (prompt `#`), daí o `sudo`; não executado pela mentoria.*

Se o `apt-get` perguntar se quer continuar, responda `y` e aperte Enter.

No Windows, o git dos laboratórios é o de dentro do Ubuntu. O Git for Windows, da página oficial
para Windows, é outro programa, para o lado Windows, e a página dele não menciona o WSL.

**Configurar o seu nome, uma vez por máquina.** Todo commit grava quem o fez. Com `--global`, a
configuração vale para todos os repositórios do seu usuário.

```bash
git config --global user.name "Mentorado Exemplo"
git config --global user.email "mentorado@example.com"
```

*Nível 3, 2026-12-03: os comandos do bloco rodaram com git 2.56.1, no Ubuntu 24.04.5, gravando a configuração num arquivo temporário; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

Troque pelo seu nome e e-mail. Os comandos não mostram nada quando dão certo.

**Um repositório seu, do zero.** Para ver o ciclo inteiro: criar o repositório, criar um arquivo,
marcar o arquivo para o próximo commit (`add`), gravar (`commit`) e ver o histórico (`log`). O
`status` mostra em que pé está cada arquivo.

```bash
mkdir meu-primeiro-repo
cd meu-primeiro-repo
git init
echo "Minha máquina está ficando pronta." > notas.txt
git status
git add notas.txt
git status
git commit -m "Primeiro commit"
git log
cd ..
```

*Nível 3, 2026-12-03: os comandos do bloco rodaram com git 2.56.1, no Ubuntu 24.04.5; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

O que deve aparecer:

- `git init`: `Initialized empty Git repository in .../meu-primeiro-repo/.git/`. Antes dela pode vir
  um bloco de linhas começando com `hint:`, sobre o nome do ramo inicial. É só um aviso.
- primeiro `git status`: `notas.txt` em `Untracked files`, ainda fora do controle do git;
- segundo `git status`: `new file: notas.txt` em `Changes to be committed`, pronto para gravar;
- `git commit`: uma linha com `Primeiro commit` e `1 file changed`;
- `git log`: o commit, com o seu nome, a data e a mensagem.

Se o `commit` reclamar de nome ou e-mail, volte ao passo de configuração.

**Baixar o laboratório.** O `git clone` copia um repositório para uma pasta nova, com o nome do
repositório. No Windows, rode este bloco dentro do Ubuntu.

```bash
cd
mkdir -p ambiente-local
cd ambiente-local
git clone https://github.com/carreiradadosia/apostilas.git
cd apostilas
ls
```

*Nível 3, 2026-12-03, para `git clone`, `cd apostilas` e `ls`: rodaram com git 2.56.1, no Ubuntu 24.04.5, dentro da pasta `ambiente-local` da seção 3; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`. Os dois `cd` do começo estão no nível 1, conferidos em https://ubuntu.com/tutorials/command-line-for-beginners, e o `mkdir -p` também, conferido em https://www.gnu.org/software/coreutils/manual/html_node/mkdir-invocation.html.*

O `cd` sozinho volta à sua pasta pessoal. O `mkdir -p` cria a pasta `ambiente-local` e, se ela já
existir da seção 3, não reclama. O segundo `cd` entra nela. O `clone` mostra
`Cloning into 'apostilas'...`, e o `ls` mostra `README.md` e `engenharia_de_dados`.

**Sem git, pelo ZIP.** Na página do repositório no GitHub, o site que o hospeda, clique em "Code" e depois em
"Download ZIP". O ZIP é uma foto do repositório, sem o histórico. Serve para começar; para receber
as correções do laboratório depois, o clone é melhor.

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

## 9. Compose

Quando um laboratório tem várias peças, como um banco de dados e outras ferramentas, subir uma a uma com
`docker run` vira uma lista longa de comandos. O **Docker Compose** descreve todos os contêineres de
uma aplicação num único arquivo YAML e sobe tudo com um comando. Cada contêiner descrito ali é um
**serviço**.

O laboratório traz um `compose.yaml` com um serviço só, a vitrine da loja fictícia, servindo uma
página da pasta `site/`:

```yaml
services:
  vitrine:
    image: nginx:1.30.8-alpine
    ports:
      - "127.0.0.1:8080:80"
    volumes:
      - ./site:/usr/share/nginx/html:ro
```

*Nível 2 e nível 3, 2026-12-03: `docker compose config -q` sem erro e o arquivo executado com `docker compose up -d`, no Ubuntu 24.04.5, com Docker Engine 28.3.3 e Compose v2.39.1; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

Linha a linha:

- `services:` abre a lista de serviços; `vitrine:` é o nome deste.
- `image:` é a imagem, com a versão fixada.
- `ports:` liga a porta 8080 à porta 80 do contêiner. O `127.0.0.1` na frente deixa a porta só na
  sua máquina, como no `docker run` da seção 8. Sem ele, a Docker publica a porta em todos os
  endereços da máquina (`0.0.0.0`), ao alcance da rede, e a documentação da Docker avisa que porta
  publicada passa por fora do firewall `ufw`.
- `volumes:` liga a pasta `site/` do laboratório à pasta de onde o nginx serve as páginas. Uma
  pasta da sua máquina ligada assim se chama bind mount; o `:ro` deixa o contêiner só ler. O
  caminho `./site` conta a partir da pasta do `compose.yaml`.
- O arquivo não tem a chave `version:`. Ela é obsoleta: não muda nada e só gera um aviso. Material
  que ainda a usa está desatualizado.

O nome `compose.yaml` é o preferido pela Docker. Sem a opção `-f`, o Compose procura esse arquivo
na pasta atual.

Na pasta do laboratório:

```bash
cd
cd ambiente-local/apostilas/engenharia_de_dados/ambiente/docker/lab
docker compose up -d
docker compose ps
docker compose logs
docker compose down
```

*Nível 3, 2026-12-03, para `up -d`, `ps`, `logs` e `down`: rodaram no Ubuntu 24.04.5 com Docker Engine 28.3.3 e Compose v2.39.1, numa cópia da pasta do laboratório; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`. Os dois `cd` levam à pasta do laboratório depois do clone da seção 7.*

O que cada um faz e o que deve aparecer:

- `docker compose up -d`: cria a rede do projeto e o contêiner e devolve o terminal. Aparecem
  linhas como `Network lab_default Created` e `Container lab-vitrine-1 Started`. O Compose usa o nome
  da pasta, `lab`, na frente dos nomes.
- `docker compose ps`: lista os contêineres do projeto. O `lab-vitrine-1` aparece `Up`, com
  `127.0.0.1:8080->80/tcp`. Abra http://localhost:8080: deve aparecer "Vitrine da loja".
- `docker compose logs`: mostra o que o contêiner imprimiu, como as linhas de partida do nginx e
  cada visita à página.
- `docker compose down`: para e apaga os contêineres e a rede do projeto. Aparecem `Removed` para
  os dois. Um `docker compose ps` depois mostra a lista vazia.

O `docker compose down -v` apaga também os volumes do projeto, e com eles o dado guardado.
Neste laboratório não há volume, só a pasta `site/`, que continua na sua máquina. A seção 12 mostra
um volume de verdade, e o dado que ele guarda.

**`docker compose` com espaço, não `docker-compose` com hífen.** O `docker-compose` é o Compose v1,
que não é mais mantido. Material que ensina o hífen está desatualizado.

## 10. O comando de checagem

O laboratório traz um script que confere, item por item, se a máquina está pronta: terminal, git,
Docker respondendo, Compose na versão mínima, memória e disco. Os números de referência são os que o
laboratório de Orquestração declara: Compose 2.14.0 ou mais novo, 4 GB de memória e 10 GB de disco
livre. Memória e disco abaixo da referência geram aviso, não falha.

O script só lê o estado da máquina: pergunta as versões do git, do Docker e do Compose e lê a
memória e o disco livres, sem instalar nem mudar nada. Para ler o conteúdo antes de rodar, use
`cat verificar-maquina.sh`. Na pasta do laboratório:

```bash
chmod +x verificar-maquina.sh
./verificar-maquina.sh
```

*Nível 3, 2026-12-03: rodou no bash 5.2.21, no Ubuntu 24.04.5, com Docker Engine 28.3.3, Compose v2.39.1 e git 2.56.1; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`. As linhas próprias do WSL2 no script ainda não foram executadas.*

Saída na máquina de teste (memória e disco mudam de máquina para máquina):

```text
Checagem da máquina para os laboratórios de engenharia de dados

OK     Terminal: você está no bash 5.2.21.
OK     git: instalado (git version 2.56.1).
OK     Docker: instalado e respondendo (versão 28.3.3).
OK     Compose: versão 2.39.1 (o mínimo é 2.14.0).
OK     Memória: 30.8 GB visíveis para o Linux (referência: 4 GB).
OK     Disco: 168.7 GB livres nesta pasta (referência: 10 GB).

Resultado: máquina pronta para os laboratórios.
```

Cada linha marcada com `FALTA` vem com o que fazer logo abaixo. Com o Docker parado, por exemplo:

```text
FALTA  Docker: instalado, mas o serviço não respondeu.
       No Linux, inicie com: sudo systemctl start docker
       Depois rode este script outra vez.
```

*Nível 3, 2026-12-03: saída real, com o Docker simulado fora do ar por `DOCKER_HOST` apontando para um endereço que não existe; saída em `lab/saidas/nivel3-linux-2026-12-03.txt`.*

No WSL2, o script acrescenta duas notas: a memória mostrada é a parte do Windows entregue ao Linux,
e o disco mostrado é o tamanho máximo do disco virtual, não o espaço livre do C:.

## 11. Dockerfile mínimo: a sua própria imagem

**O que é.** Até aqui, toda imagem veio pronta do registro. O **Dockerfile** é um arquivo de texto
com as instruções para montar uma imagem sua: de que imagem partir, o que copiar para dentro e que
comando rodar quando o contêiner nascer. O `docker build` lê o arquivo e monta a imagem. É o
ambiente escrito: quem tem o arquivo monta a mesma imagem.

**A caixa da loja.** A pasta `caixa/` do laboratório tem três arquivos: o `Dockerfile`, o
`registrar-venda.sh`, um script que grava uma venda no arquivo `/dados/vendas.txt` e mostra todas
as vendas guardadas, e o `compose.yaml` da seção 12. O Dockerfile:

```dockerfile
# The store's register: one shell script on a pinned Alpine base, no secrets, no extra packages.
FROM alpine:3.25.0

# Unprivileged user that owns the data folder, so the container does not run as root.
RUN adduser -D -u 10001 caixa && mkdir /dados && chown caixa:caixa /dados

COPY registrar-venda.sh /usr/local/bin/registrar-venda.sh

USER caixa
CMD ["sh", "/usr/local/bin/registrar-venda.sh"]
```

*Nível 2 e nível 3, 2026-12-14: `docker build --check .` respondeu `Check complete, no warnings found.`, e a imagem foi montada e executada no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

Linha a linha:

- As linhas que começam com `#` são comentários: o Docker as ignora.
- `FROM alpine:3.25.0` é a imagem de partida, a **imagem base**. O Alpine é um Linux pequeno, e a
  versão 3.25.0 saiu em 2026-12-03. A versão vai fixada, como a do nginx na seção 8: a documentação
  da Docker avisa que uma tag, como `3.25` ou `latest`, pode passar a apontar para outra imagem, e o
  seu laboratório mudaria sem ninguém editar o arquivo.
- `RUN` roda um comando durante a montagem e guarda o resultado na imagem. Aqui ele cria o usuário
  `caixa`, sem senha (`-D`) e com o número 10001 (`-u`), e a pasta `/dados`, que passa a ser dele
  (`chown`).
- `COPY` copia o script da pasta do laboratório para dentro da imagem.
- `USER caixa` faz o resto da montagem e o contêiner rodarem como o usuário `caixa`, e não como o
  administrador, o `root`. A Docker recomenda trocar para um usuário sem privilégio sempre que o
  programa funcionar sem ele, e este funciona.
- `CMD` é o comando padrão do contêiner. Se você escrever outro comando depois do nome da imagem no
  `docker run`, ele substitui este.

**Montar e rodar.** Na pasta do laboratório, entre na `caixa` e monte a imagem:

```bash
cd caixa
docker build -t loja-caixa:1.0 .
docker image ls loja-caixa
docker run --rm loja-caixa:1.0
docker run --rm loja-caixa:1.0
```

*Nível 3, 2026-12-14: rodaram no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2 e a imagem alpine:3.25.0; o `docker build` da captura rodou com `--no-cache`, explicado no arquivo de saída; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

O `-t loja-caixa:1.0` dá à imagem um nome e uma tag, a versão. O ponto no fim diz ao `docker build`
que o material está na pasta atual. O `--rm` apaga o contêiner assim que ele termina.

O que deve aparecer:

- `docker build`: uma lista de passos numerados, `#1`, `#2` e assim por diante, um para cada linha
  do Dockerfile, e no fim `naming to docker.io/library/loja-caixa:1.0`. Na primeira vez, o build
  baixa a alpine antes. No teste, com a alpine já na máquina, levou cerca de 5 segundos.
- `docker image ls loja-caixa`: a `loja-caixa` com a tag `1.0`. No teste, ocupou 13.1MB em disco.
- cada `docker run`: `Vendas guardadas: 1` e a linha `venda registrada em`, com a data e a hora em
  UTC. A segunda vez também mostra 1. Cada `docker run` cria um contêiner novo a partir da imagem,
  que não muda, e a venda de antes foi apagada junto com o contêiner anterior. A seção 12 resolve
  isso.

Se o build responder `failed to read dockerfile: open Dockerfile: no such file or directory`, o
terminal não está na pasta `caixa`: rode `pwd`, entre nela e tente de novo.

**Quem roda o programa.** O `id` mostra com que usuário um processo roda. Escrito depois do nome da
imagem, ele substitui o comando padrão:

```bash
docker run --rm loja-caixa:1.0 id
docker run --rm alpine:3.25.0 id
```

*Nível 3, 2026-12-14: rodaram no Ubuntu 24.04.5, no WSL2, com Docker Engine 29.10.2; saída em `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`.*

Na sua imagem, aparece `uid=10001(caixa)`. Na alpine, que não tem `USER`, aparece `uid=0(root)`: o
programa roda como administrador do contêiner. A diferença é a linha `USER` do Dockerfile.

**O equívoco comum: segredo no Dockerfile.** Senha, token ou chave não entram no Dockerfile nem em
variável usada na montagem: a documentação da Docker avisa que argumento de build e variável de
ambiente ficam guardados na imagem final, e quem tem a imagem consegue ler. O Dockerfile da caixa
não tem segredo nenhum. O jeito certo de usar um segredo durante a montagem está na documentação
de segredos de build da Docker, fora desta aula.

**Como inspecionar sem montar.** O `docker build --check .`, na pasta `caixa`, confere o Dockerfile
contra as regras da Docker sem montar a imagem. No teste, respondeu
`Check complete, no warnings found.`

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

## 13. Como desfazer

Não rode agora: estes comandos são só para quando quiser tirar o Docker da máquina. O primeiro bloco
desinstala os pacotes; quando o `apt` perguntar se quer continuar, responda `y` e aperte Enter.

```bash
sudo apt purge docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin docker-ce-rootless-extras
```

O segundo apaga todas as imagens, contêineres e volumes, sem volta.

```bash
sudo rm -rf /var/lib/docker
sudo rm -rf /var/lib/containerd
```

*Nível 1, 2026-12-03, para os dois blocos: copiados de https://docs.docker.com/engine/install/ubuntu/; não executados pela mentoria.*

No Windows, o comando abaixo, no PowerShell, apaga o Ubuntu do WSL. A Microsoft avisa que os dados,
as configurações e os programas do Ubuntu se perdem para sempre.

```powershell
wsl --unregister Ubuntu
```

*Nível 1, 2026-12-03: copiado de https://learn.microsoft.com/en-us/windows/wsl/basic-commands; não executado pela mentoria.*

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

## 16. Mini-desafio com solução

**Enunciado.** Na pasta do laboratório, alguém copiou a pasta `caixa` para uma pasta nova,
`caixa-teste`, para experimentar sem estragar a original. Registrou três vendas pela `caixa`, rodou
`docker compose down` e, no dia seguinte, subiu a cópia: `Vendas guardadas: 1`. Ele jura que não
rodou `down -v`. O que aconteceu, e como provar com um comando?

**Dicas.**

1. Releia de onde vem o `caixa` na frente de `caixa_vendas`.
2. Pense no que o Compose faz quando não acha o volume que o `compose.yaml` pede.
3. Um comando da seção 12 mostra todos os volumes da máquina.

**Solução.** O Compose usa o nome da pasta como nome do projeto, e põe esse nome na frente do
volume. A pasta `caixa` usa o volume `caixa_vendas`; a cópia, `caixa-teste`, usa `caixa-teste_vendas`,
que ainda não existia, e o Compose criou um volume novo e vazio. As três vendas continuam no
`caixa_vendas`. A prova é o `docker volume ls`, que mostra os dois volumes lado a lado; e um `up` na
pasta `caixa` original mostra `Vendas guardadas: 4`.

*Nível 3, 2026-12-14: o cenário rodou no Ubuntu 24.04.5, no WSL2, com Compose v5.8.1, e o `docker volume ls` mostrou `caixa-teste_vendas` e `caixa_vendas`; saída no fim de `lab/saidas/nivel3-linux-2026-12-14-dockerfile-e-volume.txt`. O nome do projeto vir da pasta do `compose.yaml` está em https://docs.docker.com/compose/how-tos/project-name/.*

**Interpretação.** O dado não sumiu: foi parar em outro projeto. Quando um volume "some", confira
primeiro de que pasta você rodou o Compose, e só depois suspeite de um `down -v`.

## 17. Rubrica de validação da aprendizagem

| Critério | Insuficiente | Suficiente | Excelente |
|---|---|---|---|
| Terminal | copia comandos sem saber em que pasta está | usa `pwd`, `ls` e `cd` para se achar e roda um script com `./` | lê o erro de pasta ou de permissão e corrige sozinho |
| Instalação e checagem | a checagem não chega a "máquina pronta" | checagem com todas as linhas `OK` | explica cada linha da checagem e o que faria em cada `FALTA` |
| Contêiner e porta | confunde imagem e contêiner | sobe a vitrine em `127.0.0.1` e a derruba no fim | explica por que a porta vai em `127.0.0.1` e o que muda sem ele |
| Compose | sobe o laboratório e não sabe derrubar | `up -d`, `ps`, `logs` e `down`, com a saída lida | explica cada linha do `compose.yaml` da vitrine |
| Dockerfile | roda o `docker build` sem saber o que ele leu | monta a `loja-caixa:1.0` e explica `FROM`, `COPY` e `CMD` | explica a versão fixada, o `USER` e por que segredo não entra no Dockerfile |
| Volume | acha que o dado mora no contêiner | mostra, pela saída, o dado que sobrevive ao `down` e some com o `down -v` | resolve o mini-desafio e explica o nome do volume pelo nome da pasta |

## 18. Erros comuns e como corrigir

| O que aparece | Causa | O que fazer |
|---|---|---|
| `Permission denied` ao rodar `./verificar-maquina.sh` | o arquivo não tem permissão de execução | `chmod +x verificar-maquina.sh` e rode de novo |
| o terminal diz que a pasta ou o arquivo não existe | o nome ou a pasta atual estão errados | `pwd` para ver onde está, `ls` para ver o que tem |
| o Docker recusa o comando por falta de permissão | o seu usuário não está no grupo `docker` | seção 4, passo 5; depois saia e entre de novo na sessão |
| `Error loading config file: ... .docker/config.json ... permission denied` | a pasta `.docker` da sua pasta pessoal ficou com dono errado por um `sudo docker` anterior | a página de pós-instalação da Docker mostra como corrigir o dono da pasta |
| `Cannot connect to the Docker daemon ... Is the docker daemon running?`, ou `FALTA` no Docker na checagem | o serviço do Docker está parado | `sudo systemctl start docker`; no WSL2, confira o systemd (seção 5.1, passo 4) |
| `port is already allocated` | outra coisa já usa a porta 8080 | `docker compose down` no projeto anterior, ou troque a porta da esquerda no `ports:` |
| a página não abre, e o `docker compose ps` mostra o serviço `Up` | no teste da mentoria, uma VPN tinha rota para a mesma faixa de endereços da rede que o Compose criou | teste sem a VPN, se a política da empresa permitir, ou leve o caso à TI |
| aviso de que `version` é obsoleta | o `compose.yaml` tem a chave `version:` | apague a linha |
| `docker-compose: command not found` | o material usa o Compose v1, com hífen, que não vem no Docker atual | use `docker compose`, com espaço |
| linhas com `hint:` no `git init` | aviso sobre o nome do ramo inicial | siga; não é erro |
| no WSL2, tudo lento | o laboratório está em `/mnt/c/...` | mova para a sua pasta do Linux, `/home/<seu usuário>` |
| no WSL2, o Linux mostra 1 TB de disco | o disco virtual cresce até 1 TB por padrão | confira o espaço livre do C: no Windows |
| no WSL2, falta memória | o WSL2 recebe metade da memória do Windows | ajuste no "WSL Settings" ou no `.wslconfig` e rode `wsl --shutdown` |
| `wsl --install` falha com o erro 0x80370102 | a virtualização está desligada | ligue na BIOS ou UEFI, pelo passo a passo da Microsoft da seção 5.1 |
| `failed to read dockerfile: open Dockerfile: no such file or directory` no `docker build` | o terminal não está na pasta do Dockerfile | `pwd`; entre na pasta `caixa` e rode o build de novo |
| `Vendas guardadas: 1` quando você esperava mais | o volume foi apagado por um `down -v`, ou o Compose rodou de outra pasta, que é outro projeto, com outro volume | `docker volume ls`; rode o Compose sempre da mesma pasta (seção 16) |
| o `docker compose down` não apagou o dado | é o esperado: o `down` guarda o volume nomeado | use `down -v` só quando quiser apagar o dado, sem volta |
| `uid=0(root)` no `id` de uma imagem sua | o Dockerfile não tem a linha `USER` | crie um usuário no `RUN` e troque para ele com `USER`, como na seção 11 |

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

## 20. Glossário

| Termo | O que é |
|---|---|
| terminal | a janela onde você digita comandos em vez de clicar |
| pasta, ou diretório | o lugar que guarda arquivos e outras pastas |
| caminho | o endereço de uma pasta ou arquivo, com as pastas separadas por barra |
| script | um arquivo de texto com comandos, que o terminal executa em sequência |
| `sudo` | roda um comando como administrador e pode pedir a sua senha |
| git | o programa que guarda versões de uma pasta de projeto |
| repositório | a pasta de projeto com o histórico do git dentro |
| commit | uma versão gravada no repositório |
| `git clone` | traz para a sua máquina a cópia de um repositório |
| Docker Engine | o Docker de código aberto que roda os contêineres no Linux |
| Docker Desktop | o aplicativo da Docker que roda os contêineres numa máquina virtual que ele mesmo gerencia |
| WSL2 | o recurso do Windows que roda um Linux, como o Ubuntu, dentro do Windows |
| daemon | o serviço do Docker que roda em segundo plano e atende aos comandos |
| imagem | o pacote com tudo que um contêiner precisa para começar; depois de pronta, não muda |
| imagem base | a imagem de onde um Dockerfile parte, na linha `FROM` |
| tag | o nome da versão de uma imagem, depois dos dois-pontos, como `3.25.0` em `alpine:3.25.0` |
| contêiner | um processo rodando isolado do resto do computador, nascido de uma imagem |
| registro | o serviço que guarda imagens para baixar; o Docker Hub é o padrão |
| porta | o número pelo qual um programa recebe conexões |
| `localhost` e `127.0.0.1` | a sua própria máquina |
| Compose | descreve os contêineres de um laboratório num arquivo YAML e sobe ou derruba todos com um comando |
| serviço | cada contêiner descrito no `compose.yaml` |
| projeto do Compose | o conjunto de contêineres, rede e volumes de um `compose.yaml`; o nome vem da pasta |
| bind mount | uma pasta da sua máquina vista de dentro do contêiner |
| volume | um armazenamento que o Docker cria e gerencia, fora do contêiner, e que sobrevive a ele |
| volume nomeado | um volume com nome dado no `compose.yaml`; o `down` o guarda e o `down -v` o apaga |
| Dockerfile | o arquivo de texto com as instruções para montar uma imagem |
| `docker build` | o comando que lê o Dockerfile e monta a imagem |
| `root` | o administrador; sem a linha `USER`, é quem roda o programa no contêiner da alpine |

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
