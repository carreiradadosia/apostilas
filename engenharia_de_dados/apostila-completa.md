---
title: "Apostila completa, Engenharia de Dados"
date: 2026-12-14
type: apostila
status: active
tags: [mentoria, apostila]
---

# Apostila completa, Engenharia de Dados

> Arquivo gerado a partir do `trilha.yml`. Não edite à mão: rode `gerar_trilha.py` novamente, senão a edição se perde e o documento diverge.

Cada capítulo abaixo é a apostila de um módulo, na ordem recomendada da
trilha. Para estudar um assunto isolado, vá direto ao módulo.

## Sumário

- [Capítulo 1, Ambiente local: terminal, git e Docker](#capítulo-1-ambiente-local-terminal-git-e-docker)
- [Capítulo 2, Fundamentos de modelagem e transformação](#capítulo-2-fundamentos-de-modelagem-e-transformação)
- [Capítulo 3, Fundamentos de orquestração](#capítulo-3-fundamentos-de-orquestração)

---

## Capítulo 1, Ambiente local: terminal, git e Docker

Fonte: `ambiente/docker/apostila.md`

### Ambiente local: terminal, git e Docker

Esta apostila deixa a sua máquina pronta para os laboratórios da trilha de Engenharia de Dados. Ela
parte do zero: abrir o terminal, andar entre pastas, rodar um script, instalar o Docker com o
Compose, baixar um laboratório com o git e subir os primeiros contêineres. Sem Python. No Windows,
o Linux roda numa máquina virtual leve que o WSL2, um recurso do Windows, cria e cuida sozinho.

#### Sumário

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

#### 0. Como usar esta apostila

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

#### 1. Objetivo pedagógico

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

#### 2. Contexto de negócio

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

#### 3. O terminal e os comandos mínimos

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

#### 4. Instalar no Linux (Ubuntu)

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

#### 5. Instalar no Windows: WSL2

> **Aviso.** Os passos do Windows estão no nível 1 e ainda não foram executados nesta aula. Se um passo falhar, pare nele, copie a mensagem de erro e leve à mentoria ou ao suporte.

No Windows, os laboratórios rodam em Linux. Use o WSL2 com o Docker Engine dentro do Ubuntu; o
Docker Desktop, na seção 5.2, só se a TI da empresa exigir. O WSL2 se instala pelo PowerShell como
administrador; em máquina da empresa sem esse direito, depende do suporte. O Docker Engine sai sob a
licença Apache 2.0, e a Docker só cobra assinatura do Engine que vem dentro do Docker Desktop
(https://docs.docker.com/engine/).

##### 5.1 WSL2 com Docker Engine dentro do Ubuntu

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

##### 5.2 Docker Desktop, só se a TI exigir

O **Docker Desktop** é o aplicativo da Docker que roda os contêineres Linux numa pequena máquina
virtual que ele mesmo gerencia. A mentoria não executou este caminho. Instale pela documentação
oficial, https://docs.docker.com/desktop/setup/install/windows-install/, e ligue a integração com o
Ubuntu por https://docs.docker.com/desktop/features/wsl/. Ele também depende do WSL2, e a Docker
manda desinstalar o Docker Engine de dentro da distribuição do WSL antes de ligar a integração: não
use os dois juntos. Em empresa, o uso grátis vale só abaixo de 250 funcionários **e** de 10 milhões
de dólares de receita anual (https://docs.docker.com/subscription/desktop-license/). Com a
integração ligada, siga da seção 7 em diante no terminal do Ubuntu, guardando os laboratórios na
pasta do Linux, como no passo 6 da seção 5.1.

#### 6. Mac: só a documentação oficial

A mentoria não tem roteiro próprio para Mac e não testou nada nele. Os links abaixo foram abertos
em 2026-12-03.

- Abrir o Terminal: https://support.apple.com/guide/terminal/open-or-quit-terminal-apd5265185d-f365-44cb-8b09-71a064a42125/mac
- Instalar o git: https://git-scm.com/install/mac
- Instalar o Docker Desktop, que traz o Compose: https://docs.docker.com/desktop/setup/install/mac-install/
  (Apple silicon e Intel, macOS na versão atual ou nas duas anteriores, pelo menos 4 GB de RAM)

A licença do Docker Desktop no Mac é a mesma da seção 5.

#### 7. O mínimo de git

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

#### 8. O primeiro contêiner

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

#### 9. Compose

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

#### 10. O comando de checagem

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

#### 11. Dockerfile mínimo: a sua própria imagem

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

#### 12. O volume que guarda o dado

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

#### 13. Como desfazer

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

#### 14. Laboratório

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

#### 15. Exercícios e entregáveis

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

#### 16. Mini-desafio com solução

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

#### 17. Rubrica de validação da aprendizagem

| Critério | Insuficiente | Suficiente | Excelente |
|---|---|---|---|
| Terminal | copia comandos sem saber em que pasta está | usa `pwd`, `ls` e `cd` para se achar e roda um script com `./` | lê o erro de pasta ou de permissão e corrige sozinho |
| Instalação e checagem | a checagem não chega a "máquina pronta" | checagem com todas as linhas `OK` | explica cada linha da checagem e o que faria em cada `FALTA` |
| Contêiner e porta | confunde imagem e contêiner | sobe a vitrine em `127.0.0.1` e a derruba no fim | explica por que a porta vai em `127.0.0.1` e o que muda sem ele |
| Compose | sobe o laboratório e não sabe derrubar | `up -d`, `ps`, `logs` e `down`, com a saída lida | explica cada linha do `compose.yaml` da vitrine |
| Dockerfile | roda o `docker build` sem saber o que ele leu | monta a `loja-caixa:1.0` e explica `FROM`, `COPY` e `CMD` | explica a versão fixada, o `USER` e por que segredo não entra no Dockerfile |
| Volume | acha que o dado mora no contêiner | mostra, pela saída, o dado que sobrevive ao `down` e some com o `down -v` | resolve o mini-desafio e explica o nome do volume pelo nome da pasta |

#### 18. Erros comuns e como corrigir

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

#### 19. Plano de continuidade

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

#### 20. Glossário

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

#### Referências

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

#### Fontes verificadas (2026-12-03 e 2026-12-14)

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

## Capítulo 2, Fundamentos de modelagem e transformação

Fonte: `modelagem/fundamentos/apostila.md`

### Apostila, Modelagem e transformação: fundamentos, do dado cru ao número da diretoria

> Trilha de Engenharia de Dados. Conduzida por Iuri Zambotto.

#### Sumário

- [0. Como usar esta apostila](#0-como-usar-esta-apostila)
- [1. Objetivo pedagógico](#1-objetivo-pedagógico)
- [2. Contexto de negócio](#2-contexto-de-negócio)
- [3. O que é modelar e transformar, e o que não é](#3-o-que-é-modelar-e-transformar-e-o-que-não-é)
- [4. Camadas: onde cada regra mora](#4-camadas-onde-cada-regra-mora)
- [5. Grão: o que uma linha significa](#5-grão-o-que-uma-linha-significa)
- [6. Silver: texto, coluna redundante e duplicata](#6-silver-texto-coluna-redundante-e-duplicata)
- [7. Silver: nulo com critério e CASE WHEN](#7-silver-nulo-com-critério-e-case-when)
- [8. Silver: datas e fuso horário](#8-silver-datas-e-fuso-horário)
- [9. Fato, dimensão e esquema estrela](#9-fato-dimensão-e-esquema-estrela)
- [10. Fan-out: quando o JOIN dobra o número](#10-fan-out-quando-o-join-dobra-o-número)
- [11. Histórico: o preço que o UPDATE apaga](#11-histórico-o-preço-que-o-update-apaga)
- [12. Chave substituta e a venda na versão certa](#12-chave-substituta-e-a-venda-na-versão-certa)
- [13. Testes de dado: consultas que precisam voltar vazias](#13-testes-de-dado-consultas-que-precisam-voltar-vazias)
- [14. Materialização, incremental e reprocesso](#14-materialização-incremental-e-reprocesso)
- [15. O mesmo SQL como projeto dbt](#15-o-mesmo-sql-como-projeto-dbt)
- [16. dbt hoje: geração, licença, adaptador e preço](#16-dbt-hoje-geração-licença-adaptador-e-preço)
- [17. SQL Server: a silver e a gold em T-SQL](#17-sql-server-a-silver-e-a-gold-em-t-sql)
- [18. De onde vem este número: definição e linhagem](#18-de-onde-vem-este-número-definição-e-linhagem)
- [19. Onde a regra mora: a decisão de quem gerencia](#19-onde-a-regra-mora-a-decisão-de-quem-gerencia)
- [20. Laboratório](#20-laboratório)
- [21. Exercícios, entregáveis e mini-desafio](#21-exercícios-entregáveis-e-mini-desafio)
- [22. Rubrica de validação da aprendizagem](#22-rubrica-de-validação-da-aprendizagem)
- [23. Erros comuns e como corrigir](#23-erros-comuns-e-como-corrigir)
- [24. Plano de continuidade](#24-plano-de-continuidade)
- [25. Glossário](#25-glossário)
- [Referências](#referências)
- [Fontes verificadas (2026-11-04)](#fontes-verificadas-2026-11-04)

#### 0. Como usar esta apostila

##### 0.1 Preciso ler tudo?

Não. Cada perfil de mentorado tem o seu caminho, e nem todo caminho passa pelo laboratório.

**Leitura linear ou revisão pontual**

Na primeira vez, leia em ordem: cada capítulo usa o vocabulário do anterior. Para revisar, vá direto
pelo sumário. Termo novo tem definição curta no glossário (25).

**Roteiro por perfil**

| Se você | Leia |
|---|---|
| quer só entender do que se trata | 3 e as aberturas do 4 e do 5 |
| gerencia e quer decidir | 2, 16, 18.1 e 19 |
| está começando na área | 1 a 15, em ordem, os Labs 0 a 6 do capítulo 20 e o exercício prático do 21 |
| já trabalha com dados e quer migrar para engenharia | 5 a 15, 17, 18, 20 e 21 |
| já é engenheiro e mira o próximo nível | 12, 14, 15, 16, 18 e 24 |

Some o que vale para o seu banco: se usa SQL Server, acrescente o 17 e o Lab 8 do capítulo 20.

Escreve SQL à mão hoje? É um bom ponto de partida, e esse é um critério da mentoria. O capítulo 19
mostra que sinal pede subir de degrau.

##### 0.2 O que preciso ter antes do laboratório?

**Para ler**

SQL básico: ler e escrever um `SELECT`. O resto a apostila constrói, a partir de uma frase: antes do
SQL, decida o que uma linha significa.

**Versão de referência**

O dbt, ferramenta de transformação, só entra como exemplo. Ele aparece em trechos ao longo dos
capítulos, e o capítulo 15 monta o fluxo inteiro como projeto dbt. O laboratório fixa estas
versões, conferidas em 2026-11-03:

- `dbt-core` 1.12.6, estável, de 2026-10-14, com licença Apache-2.0.
- `dbt-postgres` 1.11.0, de 2026-07-16, o adaptador que liga o dbt ao banco. Exige `dbt-core` da
  1.8 até antes da 2.0, então Postgres com dbt hoje quer dizer dbt v1.
- PostgreSQL 16.15, na imagem `postgres:16.15-alpine`, com suporte até 2028-11-09.

Achou tutorial antigo? Confira a versão antes de copiar.

**Máquina**

O laboratório fica em `engenharia_de_dados/modelagem/dbt/lab/` no repositório clonado; os caminhos
`lab/...` desta apostila partem do módulo `modelagem/dbt/`.

Você precisa de Docker com Compose, terminal com bash e internet na primeira vez: as imagens são
baixadas, e a do dbt é construída na sua máquina. Do Lab 0 ao Lab 6 você não instala Python: o
Lab 0 constrói a imagem do dbt, e os Labs 5 e 6 rodam o dbt em contêiner. Confira:

```bash
docker --version
docker compose version
```

> Verificação: nível 3, em 2026-11-04, em Linux x86_64. Versões na máquina de teste: Docker 28.3.3
> e Compose v2.39.1. A sua será outra. Essas versões rodaram o
> laboratório; não testamos um mínimo. Saída em `lab/saidas/cap00_docker_versoes.txt`.

Quanto pesa? Medimos num Linux de 14 CPUs e 31 GB, que não representa a sua máquina. Sem Airflow,
são menos de 1 GB de imagens e centenas de MiB de memória. O Lab 7 acrescenta a imagem do Airflow
com dbt, de 2,65 GB, e um contêiner com pico entre 370 e 435 MiB. Os Labs 8 e 9 têm exigências
próprias, fora desta medição: veja o capítulo 20.

Serve em máquina comum? Nossa estimativa é que sim, e isso é inferência. Não testamos em máquina de
8 GB nem em Windows: tudo rodou em Linux.

> Verificação: nível 3, em 2026-11-03, com `docker image ls`, `docker stats` e o log de recursos do
> dbt. Saídas: `lab/saidas/recursos_medidos.txt` e `lab/saidas/lab0_subir_do_zero.txt`. As faixas
> variam por rodada; a saída guarda uma rodada do Airflow.

Com o caminho escolhido, vamos ao que você consegue fazer ao terminar e à pergunta de negócio que
puxa tudo isso.

#### 1. Objetivo pedagógico

"Sei o que quero, mas travo na hora de escrever o tratamento em SQL."

Essa é, com outras palavras, a trava do gerente de TI que a apostila de Orquestração apresentou: tratar em SQL o dado sujo. Seu cenário pode ser outro. Se a trava é a mesma, este caminho serve para você.

A Orquestração deixou uma ponte: o orquestrador não é o código de limpeza, é quem roda o código. Esta apostila é a desse código, e vai além da limpeza: chega à gold, onde o dado é juntado e agregado. A frase guia dela é esta.

**Antes do SQL, decida o que uma linha significa.**

##### 1.1 O que você consegue fazer ao terminar

O que eu vou conseguir fazer sozinho? Oito coisas.

- **Declarar** o grão de uma tabela, o que uma linha significa, antes de escrever o SQL.
- **Escrever** a silver com critério: nulo, `CASE`, texto, data, fuso e duplicata.
- **Montar** uma estrela: fato de vendas ligada às dimensões de loja, produto e data.
- **Guardar** o histórico que a origem apaga, como o preço trocado de noite.
- **Testar** o grão e as chaves, com consultas que precisam voltar vazias.
- **Reproduzir** em dbt o fluxo que você já rodou à mão.
- **Descobrir** de onde vem um número que aparece num relatório.
- **Decidir** onde a regra mora e quando vale subir de degrau.

##### 1.2 O objetivo é aprender dbt?

Não. O dbt entra como exemplo, depois do conceito. O projeto dbt completo é montado no capítulo 15. A ferramenta muda de versão. A decisão sobre o que uma linha significa continua sendo sua.

**O equívoco comum**

Achar que a dor da modelagem é falta de ferramenta. Na pesquisa de comunidade de Joe Reis, publicada em fevereiro de 2026, com 1.101 respostas de múltipla escolha, 11% marcaram "None / modeling is going well" (nenhuma, a modelagem vai bem). As dores mais citadas foram pressão por velocidade (59%), falta de dono claro (51%) e manutenção difícil (39%). A ferramenta apareceu em 19%.

Leitura da mentoria: é sinal, não medida do mercado. As respostas vêm da própria comunidade, e o post agradece a um fornecedor de ferramenta de modelagem pela parceria.

#### 2. Contexto de negócio

"Por que o mesmo número aparece diferente em dois relatórios? E como eu guardo o preço de ontem?"

A apostila inteira responde a essas duas perguntas. Vamos responder na mesma rede de lojas fictícia da Orquestração, com dados sintéticos.

##### 2.1 O que a rede já tem e o que entra agora

Preciso recomeçar do zero? Não. A rede avança.

| Peça | O que a Orquestração deixou | O que esta apostila acrescenta |
|---|---|---|
| Réplica só leitura | Pedidos | Lojas, itens, produtos, fornecedores, preço e atendimentos em UTC |
| Bronze | Pedidos crus | A foto diária do preço, crua, que lá ficou fora do laboratório |
| Silver | Pedidos validados | Nulo, `CASE`, texto, data, fuso, duplicata e a vigência do preço |
| Gold | Receita por dia | Estrela com o grão escrito e uma one big table (uma tabela só, grande) por cima |
| Registro de carga | Linhas e receita de cada carga | Continua, com testes de dado ao lado |

Bronze, silver e gold formam a arquitetura medalhão: cru, validado e enriquecido. A Databricks a chama de prática recomendada, não de requisito. O capítulo 4 mostra onde cada regra mora.

**Como saber que o avanço não quebrou nada**

A estrela, com o grão escrito antes do SQL, devolve a receita que a Orquestração publicou: 430,90, 111,90 e 293,30 nos dias 20, 21 e 22. A one big table, view sobre a estrela, tem as mesmas 13 linhas e a mesma receita, 836,10. É camada de consumo, não segunda fonte de verdade.

> Verificação: nível 3. Comando `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/30_gold.sql`, em PostgreSQL 16.15, em 2026-11-03. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

##### 2.2 Posso criar a silver na réplica?

Não, e essa é a primeira decisão de arquitetura. Uma réplica Postgres em espera ativa (hot standby) não aceita escrita, nem tabela temporária. No teste da mentoria, a leitura funcionou, e `CREATE TABLE AS`, `CREATE TEMP TABLE` e `CREATE VIEW` falharam com `read-only transaction`. Logo, a silver mora num banco que aceita escrita.

O teste foi em Postgres. Não sabemos que tecnologia de réplica você tem. Pergunte ao time antes de desenhar a silver. O capítulo 4 volta a isso.

> Verificação: nível 3, em teste à parte, porque no laboratório a réplica é simulada por um papel só de leitura. Réplica criada com `pg_basebackup -D /tmp/standby -R -X stream`, em PostgreSQL 16.15, em 2026-11-03.

##### 2.3 Quatro números que erram sem dar erro

Se o SQL rodou sem erro, o número está certo? Não. Vamos ver quatro casos.

| Caso | O que aparece | O que é de verdade | Capítulo |
|---|---|---|---|
| Atendimento à meia-noite | 00h25, numa loja que fecha às 22h | 21h25 do dia anterior: a origem grava UTC em coluna sem fuso | 8 |
| Preço trocado de noite | Origem mostra 20,00 para um item vendido a 20,50 dois dias antes | O `UPDATE` noturno apagou o preço anterior | 11 |
| Receita que quase dobra | 850,90 no dia 20 | 430,90: um produto com dois fornecedores faz 6 linhas virarem 9 no JOIN | 10 |
| Regra em dois lugares | 130,00 num relatório, 170,00 no outro | `status = 'pago'` de um lado, `lower(trim(status)) = 'pago'` do outro | 6 e 19 |

Para o banco, nada disso é erro. O horário é válido. O `UPDATE` fez o que foi mandado. O JOIN devolveu uma linha para cada par que casa. As duas consultas são válidas.

No laboratório, 2 de 4 atendimentos mudam de dia com a conversão. As fotos diárias do preço guardam 15 linhas, e o histórico tipo 2 de dimensão de mudança lenta (SCD, slowly changing dimension) derivado delas guarda 7 versões. Na `dim_produto`, o membro desconhecido leva a 8 linhas (capítulo 12). O JOIN que multiplica linhas tem nome de uso corrente: fan-out.

O quarto caso é o do BI por planilha. A Microsoft recomenda tirar a preparação do Power Query de cada arquivo do Desktop e centralizá-la num dataflow (fluxo de dados), para chegar a uma fonte única da verdade. A página trata do Dataflow Gen1, legado, e indica o Gen2. Não achamos página do Microsoft Learn sobre regra duplicada entre Power Query e SQL. A divergência foi simulada em SQL, e nada aqui rodou no Power Query.

> Verificação: nível 3 nos três primeiros casos, com `docker compose exec -T postgres psql -U dw -d dw -f /sql/22_fuso.sql`, `/sql/40_preco_update_apaga.sql` e `/sql/31_fan_out.sql`, em PostgreSQL 16.15, em 2026-11-03. Saídas em `lab/saidas/lab2_fuso_e_datas.txt`, `lab/saidas/lab4_preco_update_e_scd2.txt` e `lab/saidas/lab3_gold_estrela_e_fan_out.txt`. O quarto é simulação em SQL, nível 3 na mesma versão e na mesma data, fora do laboratório.

**O equívoco comum**

Achar que sem erro é o mesmo que certo. Erro de sintaxe para a carga. Estes quatro chegam à diretoria no horário.

**Se você gerencia**

Critério da mentoria: o risco maior não é a carga que para, é a carga que termina com o número errado. Pergunte ao time: "Como saberíamos que este número dobrou?". Se a resposta for "o usuário reclama", já temos por onde começar.

##### 2.4 Preciso de ferramenta para começar?

Não. Começar com SQL à mão é caminho válido. É critério da mentoria, não norma de mercado.

À mão, você vê cada linha mudar e descobre de onde vem cada número. Uma ferramenta não decide o grão por você. Por isso o laboratório roda o fluxo primeiro em SQL, à mão, e depois como projeto dbt.

Os sinais para subir de degrau ficam no capítulo 19. Também são critério da mentoria: número divergente entre relatórios, regra copiada em vários lugares, uma segunda pessoa precisando rodar, entrega recorrente para a diretoria.

Antes de escrever a primeira linha, vamos separar o que é modelar e transformar do que não é. É o próximo capítulo.

#### 3. O que é modelar e transformar, e o que não é

"Trato o dado em Python ou em SQL?" A pergunta aparece cedo, na primeira arquitetura. O critério
da mentoria é este: em SQL, no banco. O Python só manda rodar.

Esta apostila trata desse SQL, o código que o orquestrador da apostila de Orquestração manda rodar,
do dado cru até a gold. Antes dele vem a frase guia: **antes do SQL, decida o que uma linha
significa.**

Vamos separar a decisão da escrita e ver o que fica de fora.

##### 3.1 Por que modelar: o banco do sistema foi desenhado para gravar

"O dado já está no banco do sistema. Por que não tiro o relatório direto dele?"

**O que é**

O sistema grava num banco transacional (OLTP, online transaction processing). Esse banco é muito
normalizado, para gravar transações com eficiência. O custo aparece na leitura. Análise e relatório
em cima dele pedem consultas complexas, cheias de junções (JOIN), pesadas em agregados e difíceis
para quem é do negócio.

A Microsoft diz que esse banco nem sempre é o ideal para análise ("aren't always ideal"), admite
exceção com esquema bem planejado e sugere levar o histórico para um data mart ou um armazém de
dados (data warehouse).

Critério da mentoria: é essa distância entre gravar e analisar que justifica modelar.

**Como funciona na prática**

Na rede de lojas, a receita paga por categoria passa por três tabelas. O status está no pedido. A
quantidade e o preço estão no item. A categoria está no produto. Sem modelagem, cada relatório
refaz esse caminho.

> Verificação: nível 3, em 2026-11-04, com `postgres:16.15-alpine`. Tabela e tipo de cada coluna em
> `lab/saidas/lab9_fatos_da_carga.txt`, com `lab/sql/78_fatos_da_carga.sql`.

**O equívoco comum**

"Tenho réplica de leitura, então está resolvido." Se a sua réplica copia o banco como ele é, ela
herda o mesmo desenho (inferência). A réplica muda onde você lê. Não muda o que uma linha significa.

##### 3.2 ELT: a transformação acontece no destino

"Por que não escrevo um script em Python que lê, trata e grava de volta?"

**O que é**

ELT é extrair, carregar e transformar (extract, load, transform). Ele difere do ETL só no lugar da
transformação: no ELT, ela acontece no destino, com o processamento dele.

No dbt, nossa ferramenta de exemplo, um modelo é principalmente um `select` salvo num arquivo
`.sql`. Rodar o modelo transforma o dado sem que ele saia do armazém. É o "T" do ELT.

**Como funciona na prática**

Este é o tratamento do pedido na silver, a camada do dado limpo e validado:

```sql
CREATE TABLE silver.pedidos AS
WITH ultima_carga AS (
    SELECT *, row_number() OVER (PARTITION BY id ORDER BY _carregado_em DESC) AS ordem
    FROM bronze.pedidos
)
SELECT id AS pedido_id,
       loja_id,
       COALESCE(NULLIF(initcap(trim(cliente)), ''), 'Não informado') AS cliente,
       valor,
       lower(trim(status)) AS status_origem,
       CASE lower(trim(status))
           WHEN 'pago' THEN 'pago'
           WHEN 'cancelado' THEN 'cancelado'
           WHEN 'pendente' THEN 'pendente'
           ELSE 'desconhecido'
       END AS status,
       to_date(emissao_texto, 'DD/MM/YYYY') AS dia_emissao,
       criado_em AT TIME ZONE 'America/Sao_Paulo' AS criado_em_utc,
       criado_em::date AS dia_local
FROM ultima_carga
WHERE ordem = 1;
```

> Verificação: nível 3. Executado em 2026-11-03, em Linux, com Postgres 16.15 (imagem
> `postgres:16.15-alpine`). Comando:
> `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql`.
> Trecho de `lab/sql/20_silver.sql`, sem edição; saída em `lab/saidas/lab1_silver_a_mao.txt`.

Nulo, texto, status, data: tudo em SQL, dentro do banco. Os capítulos 6 a 8 abrem cada tratamento,
e o 17 traz a versão em T-SQL.

O Python entra para mandar rodar. No Lab 7, a Dag, o grafo de tarefas do fluxo, tem uma tarefa só,
`dbt_build`, que chama o `dbt build`. Nenhuma linha dela trata dado.

> Verificação: nível 3. Executado em 2026-11-03, em Linux, com Airflow 3.3.2 (imagem
> `apache/airflow:3.3.2-python3.13`), `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0, contra Postgres
> 16.15. Comando: `docker compose --profile orquestrador run --rm airflow-teste bash -c "airflow db
> migrate > /tmp/migrate.log 2>&1 && airflow dags test dbt_rede_de_lojas 2026-10-22"`. Tarefa
> `dbt_build` em `success` na primeira execução da captura `lab/saidas/lab7_orquestrador_roda_dbt.txt`.
> Arquivo da Dag: `lab/orquestrador/dags/dbt_rede_de_lojas.py`.

E o SQL à mão vale o trabalho. A dbt Labs mostra que um `INSERT ... SELECT` vira modelo tirando o
`SELECT` da procedure, a rotina salva no banco, para o arquivo do modelo. Compare o trecho acima
com `lab/projeto_dbt/models/silver/stg_pedidos.sql`: o `SELECT` é o mesmo, com a origem escrita do
jeito do dbt. Leitura da mentoria: o SQL escrito à mão não se perde. O que muda é o modo de
pensar. A própria dbt Labs reconhece que migrar procedures é uma mudança grande de paradigma, do
procedural para o declarativo.

> Verificação: nível 3, em 2026-11-04. O `SELECT` foi conferido por `lab/checagens/comparar_select_pedidos.py`
> (74 elementos de cada lado, iguais, saída em `lab/saidas/lab9_fatos_da_carga.txt`) e pelo `EXCEPT` 0 e 0 do
> Lab 5, em `lab/saidas/lab5_projeto_dbt.txt`.

**A ressalva**

Tratar no banco é escolha de ELT, não lei. A Microsoft lista quando ETL ainda é a escolha. Um dos
casos é tirar transformação pesada de um destino com recurso limitado.

Python também não é proibido. O dbt tem modelo em Python, mas ele não roda na máquina do dbt: todo
o código é executado na plataforma de dados. Só plataformas específicas suportam. No dbt v2, são
Snowflake, BigQuery e Databricks; Postgres e SQL Server não aparecem nessa lista (leitura da
mentoria).

Critério da mentoria: comece em SQL, no banco. Saia dele quando puder apontar o motivo.

##### 3.3 Modelar é decidir, transformar é escrever

"Se o SQL já trata o dado, onde entra a modelagem?"

**O que é**

Critério da mentoria: modelar é decidir o que cada tabela representa. Transformar é escrever o SQL
que entrega essa decisão. Cuidado com a palavra: no dbt, "modelo" é o arquivo com o `SELECT`. Aqui,
modelar é o que vem antes do arquivo.

A decisão central tem nome: grão (grain), o que uma linha da tabela significa. O Kimball coloca a
declaração do grão no centro do desenho dimensional. Ela diz exatamente o que uma linha da fato
representa. E vem antes de escolher dimensões e fatos, porque todo candidato tem de ser coerente
com ela.

**Como funciona na prática**

Volte ao trecho da seção 3.2. `PARTITION BY id` com `WHERE ordem = 1` parece detalhe de SQL. É
consequência de uma decisão: na silver, uma linha por pedido. A bronze, camada do dado cru, guarda
11 linhas de pedido, porque o pedido 103 chegou em duas cargas. A silver fica com 10. Isso não
muda o que a linha significa: tira a cópia que a carga repetida trouxe, e devolve uma linha por
pedido. O capítulo 4 volta a esse ponto. Levar o grão até a silver é critério da mentoria, e o 5.4
explica por quê.

| Aspecto | Modelar | Transformar |
|---|---|---|
| Pergunta | O que uma linha significa? | Como chego nessa linha? |
| Resultado | Uma frase escrita | Um `SELECT` que roda |
| Na silver | Uma linha por pedido | `row_number()` e `WHERE ordem = 1` |
| Na fato de vendas | Uma linha por item de pedido, não por pedido | O SQL do capítulo 9 |

**O equívoco comum**

Escrever o SQL primeiro e descobrir o grão quando o número não bate. O SQL roda sem erro e o número
sai errado. O capítulo 10 mostra um JOIN que quase dobra a receita assim, e o 5 ensina a escrever
o grão antes.

##### 3.4 Os vizinhos que não são modelagem

"Apareceram Airflow, CDC, Power BI, camada semântica e teste de qualidade na mesma conversa. É tudo
a mesma coisa?"

**O que é**

Não. Cada vizinho cuida de outra parte. A divisão abaixo é critério da mentoria.

| Vizinho | Em uma frase |
|---|---|
| Orquestração | Roda o código na ordem certa e guarda o estado. |
| Ingestão e captura de mudanças (CDC, change data capture) | Trazem o dado da origem; a transformação começa depois que ele chegou. |
| BI e camada semântica | Servem a métrica a quem pergunta. |
| Qualidade e governança | Conceito próprio, para depois; aqui ficam só os testes de dado básicos do capítulo 13. |

**Como funciona na prática**

A fronteira mais difícil de ver é a da camada semântica. A terminologia do dbt ajuda. Mart é tabela
relativamente normalizada (relatively normalized), fonte da verdade de um conceito. O guia de marts
do dbt recomenda tabela larga e desnormalizada, e abre exceção quando há camada semântica: aí o mart
fica o mais normalizado possível. One big table
(uma tabela só, grande) é uso de mercado e, nessa terminologia, o sistema mais desnormalizado: todas
as colunas de interesse de um conceito numa tabela só, para o analista só precisar de um `select`. A
camada semântica aparece como motor de desnormalização (denormalization engine).

Critério da mentoria: a tabela que sai da gold é modelagem. A métrica servida por cima dela é
vizinha. E a definição do número, que o capítulo 18 ensina a registrar, não calcula nada: o registro
descreve, a camada semântica calcula.

**O equívoco comum**

Achar que adotar o dbt é modelar. O dbt roda o `SELECT` que você escreveu. Ele não decide o que uma
linha significa. Por isso, começar com SQL à mão é caminho válido: a decisão é a mesma, com ou sem
ferramenta (critério da mentoria).

##### 3.5 Dois modelos mentais para guardar

"Como eu lembro disso sem decorar termo?"

Os dois são critério da mentoria. Ajudam a lembrar, não definem nada.

**Medalhão como cozinha.** A arquitetura medalhão organiza o dado em camadas de qualidade crescente.
Bronze é o ingrediente como chegou do fornecedor. Silver é a bancada: lavado, cortado, conferido.
Gold é o prato, pronto para servir ao negócio. A analogia falha num ponto: a cozinha gasta o
ingrediente, e a bronze fica guardada, para você poder refazer o resto.

**Fato e dimensão como verbo e substantivo.** Em "a loja vendeu duas camisetas no dia 20", o verbo é o
fato: um evento de negócio, medido. O número é a medida. Os substantivos, loja, produto e data, são
as dimensões: o contexto que você usa para filtrar e agrupar.

Se a silver é a bancada e a gold é o prato, cada regra precisa de um lugar. O capítulo 4 decide onde
cada uma mora.

#### 4. Camadas: onde cada regra mora

"Sei escrever o `TRIM`. Mas ele vai na silver ou na gold? E o `CASE` de status?" Essa dúvida aparece na hora de abrir o editor.

A resposta curta cabe em duas linhas. Na silver mora o que conserta registro a registro sem mudar o grão, isto é, sem mudar o que uma linha significa. Na gold mora o que junta ou agrega. Isso é **critério da mentoria**, não regra de mercado.

Vamos ver de onde ele vem e aplicá-lo em seis regras da rede de lojas. No fim, voltamos à primeira decisão de arquitetura, que o capítulo 2 adiantou: a réplica não recebe a silver.

##### 4.1 Preciso mesmo de três camadas?

**O que é**

A arquitetura medalhão organiza o dado em camadas que indicam qualidade: bronze (cru), silver (validado) e gold (enriquecido). A documentação da Databricks a chama de "a recommended best practice but not a requirement". Ou seja, prática recomendada, não requisito.

Usamos as três porque a rede de lojas já chegou assim da Orquestração.

| Camada | O que a documentação da Databricks diz | Na rede de lojas |
|---|---|---|
| Bronze | Ingestão crua, com validação mínima | `bronze.pedidos`, `bronze.produtos_foto` |
| Silver | Limpa e valida (nulos, duplicatas, conversão de tipo, junções). Guarda ao menos uma representação validada e não agregada de cada registro | `silver.pedidos`, `silver.itens` |
| Gold | Modelagem dimensional e agregação | `gold.fct_vendas`, `gold.vendas_por_dia` |

**O equívoco comum**

"Na bronze não há validação nenhuma." O quadro da página da Databricks diz isso, mas a seção normativa fala em "Minimal data validation". Fique com a regra: validação mínima, não zero.

##### 4.2 Onde mora o `CASE WHEN` de negócio?

**O que as fontes dizem**

As fontes não concordam. Melhor saber disso antes de ouvir uma resposta categórica.

| Fonte | O que diz |
|---|---|
| Documentação da Databricks | A silver pode ter junções, e também agregados quando muitos consumidores dependem deles. É comum começar a modelar já nela. |
| Post da Databricks, de 2022 | A silver recebe transformações "just-enough" (só o suficiente). A maior parte das regras de negócio complexas entra na passagem da silver para a gold, que recebe, por exemplo, a estrela. |
| Guia de staging do dbt | A staging (camada de preparação) aceita lógica condicional de categorização e veta agregação, porque mudar o grão ali faz perder acesso ao dado de origem. Junção é "almost always a bad idea", com exceções e por outro motivo: computação duplicada e relações confusas. |

O guia do dbt nem usa a palavra medalhão. Ele descreve um arco, do dado moldado pela origem ("source-conformed") ao dado moldado pelo negócio ("business-conformed"), para aplicar cada transformação num lugar só. Nenhuma fonte oficial que consultamos diz que staging é silver.

**Critério da mentoria**

Na silver, a regra que conserta registro a registro sem mudar o grão: nulo, texto, data, fuso. Na gold, o que junta ou agrega.

Para decidir, faça duas perguntas sobre a regra:

1. Ela resume várias linhas num número de negócio, como a receita do dia?
2. Ela traz para a linha outro assunto do negócio, como loja ou produto?

Qualquer sim, gold. Dois nãos, silver. Assim, cada regra tem um lugar só, o mesmo objetivo do guia do dbt.

A ponte com o dbt também é critério da mentoria: no laboratório, os modelos `stg_` moram na silver, e os `fct_` e `dim_`, na gold.

##### 4.3 Como fica em regras de verdade?

**Como funciona na prática**

São seis regras que rodam no laboratório da rede de lojas. Nada aqui pede ferramenta: são scripts SQL rodados à mão.

| Regra | Trecho do laboratório | Camada | Motivo |
|---|---|---|---|
| `TRIM` no nome | `initcap(trim(nome))` | Silver | Conserta o texto na própria linha. As 3 lojas seguem 3 linhas. |
| De-para da categoria | `COALESCE(d.categoria, lower(unaccent(trim(u.categoria))))` | Silver | Troca `papelria` por `papelaria`. Conserta o valor na própria linha, sem criar nem perder produto: o `LEFT JOIN` não multiplica. |
| `CASE` de status | `CASE lower(trim(status)) ... ELSE 'desconhecido' END` | Silver | Troca um valor por outro na mesma linha. |
| Fuso | `AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo'` | Silver | Corrige a leitura da hora de cada atendimento. Os 4 seguem 4. |
| Receita por dia | `sum(valor_item) FILTER (WHERE status = 'pago')` com `GROUP BY data_id` | Gold | Agrega. O grão passa de item para dia: 13 itens viram 3 linhas. |
| Estrela | `gold.fct_vendas` com `dim_loja`, `dim_produto` e `dim_data` | Gold | Junta. O grão não muda, são 13 itens e 13 linhas, mas a linha ganha loja, produto e data. |

Esquema estrela é o modelo dimensional em banco relacional: fatos ligadas às dimensões por chave. O capítulo 9 o constrói. Você roda as quatro primeiras regras no Lab 1 e as duas últimas no Lab 3.

> Verificação: nível 3. Executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`. Comandos:
> `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql` e o
> mesmo com `/sql/30_gold.sql`. Trechos desses dois arquivos. Saídas em
> `lab/saidas/lab1_silver_a_mao.txt` e `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

**O equívoco comum**

"Tem `LEFT JOIN` no de-para, então o critério furou." Não furou. A tabela `silver.de_para_categoria` guarda só correções, com chave primária em `categoria_origem`. Cada categoria acha no máximo uma correção, e nenhum produto vira dois. Ela não traz assunto novo: conserta o valor da própria linha. `TRIM`, caixa e acento não corrigem erro de digitação; isso pede um de-para que alguém mantém.

**Onde o critério pede explicação**

Três regras da silver mudam a contagem de linhas que vem da bronze. Melhor dizer às claras.

- **Duplicata.** `bronze.pedidos` tem 11 linhas e `silver.pedidos`, 10, porque o pedido 103 veio em duas cargas. A silver não muda o que a linha significa: devolve "uma linha por pedido". O capítulo 6 mostra como.
- **Última foto.** Com as três fotos, `bronze.produtos_foto` tem 15 linhas e `silver.produtos`, 5, porque a silver lê a última foto de cada produto.
- **Vigência do preço.** A foto tem uma linha por produto e dia. `silver.produtos_vigencia` tem uma por produto e período de preço. Aqui o grão muda, sim, e a regra fica na silver mesmo assim. Critério da mentoria: ela fala de um assunto só, não soma número de negócio e entrega à gold o preço de cada período. O capítulo 11 mostra como.

##### 4.4 Por que guardar a foto crua na bronze?

"O sistema sobrescreve o preço toda noite. Se depois eu vou limpar, por que guardar a foto crua?"

**O que é**

Foto é a cópia agendada do estado de uma tabela num dia. Nenhuma fonte diz em que camada ela mora. Critério da mentoria: fica crua na bronze, e a silver monta a vigência.

```sql
-- Daily photo of the product table, raw. Run with: psql -v dia=2026-10-20 -f ...
DELETE FROM bronze.produtos_foto WHERE _dia_referencia = :'dia'::date;
INSERT INTO bronze.produtos_foto SELECT *, :'dia'::date FROM replica.produtos;
SELECT _dia_referencia, count(*) AS linhas FROM bronze.produtos_foto GROUP BY 1 ORDER BY 1;
```

> Verificação: nível 3. Executado em 2026-11-03, com `postgres:16.15-alpine`. Comando:
> `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -v dia=2026-10-20 -f /sql/11_bronze_foto_precos.sql`,
> com `DELETE 0` e `INSERT 0 5`. Saída em `lab/saidas/lab1_silver_a_mao.txt`.

**Por que crua**

O motivo é poder refazer. O histórico que o dbt monta, chamado snapshot (capítulo 11), não se reconstrói sozinho. A documentação avisa: "Snapshots ignore both the full_refresh config and the --full-refresh flag".

No laboratório, apagamos esse histórico e o refizemos dia a dia, a partir das fotos dos dias 20, 21 e 22. Voltaram as mesmas 7 linhas.

> Verificação: nível 3. Executado em 2026-11-03, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e
> `postgres:16.15-alpine`. Comando: `docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-20"}'`,
> repetido para os dias 21 e 22. Saída em `lab/saidas/lab5_projeto_dbt.txt`.

##### 4.5 Posso criar a silver na réplica?

"Já tenho uma réplica. Não dá para criar a silver nela e poupar outro banco?" É a primeira decisão de arquitetura, que o capítulo 2 adiantou. Aqui vai a prova.

**Como inspecionar, no Postgres**

Não dá. A documentação do Postgres diz que, em espera ativa (hot standby), "not even temporary tables may be written". Testamos numa réplica descartável. A leitura funcionou. A escrita falhou, inclusive a view.

```text
### SELECT pg_is_in_recovery()
t
### SELECT count(*) FROM produto
1
### CREATE TABLE silver_produto AS SELECT * FROM produto
ERROR:  cannot execute CREATE TABLE AS in a read-only transaction
### CREATE TEMP TABLE tmp_produto (id int)
ERROR:  cannot execute CREATE TABLE in a read-only transaction
### CREATE VIEW vw_produto AS SELECT * FROM produto
ERROR:  cannot execute CREATE VIEW in a read-only transaction
```

> Verificação: nível 3. Executado em 2026-11-03, em `postgres:16.15-alpine`, com a réplica criada por
> `pg_basebackup -R` e cada comando rodado por `psql`. Teste à parte do laboratório da rede de lojas;
> script e saída não publicados.

Há um segundo motivo. Consulta longa nessa réplica pode ser cancelada por conflito com a replicação, quando o primário (o banco original) atualiza muito. O parâmetro `hot_standby_feedback` evita o cancelamento por limpeza, mas pode inchar tabela no primário.

Então onde a silver mora? Em outro banco, que lê a réplica. No laboratório, o banco `erp` faz o papel de réplica e o banco `dw` guarda bronze, silver e gold. Ali a réplica é simulada por um papel só de leitura; por isso o teste acima usou uma de verdade.

> Verificação: nível 3, em 2026-11-04, com `postgres:16.15-alpine`. Saída em `lab/saidas/lab9_fatos_da_carga.txt`: o `SELECT` como `replica_leitura` devolve 10 pedidos e o `UPDATE` falha com `cannot execute UPDATE in a read-only transaction`, também pelo `postgres_fdw`.

**No SQL Server, depende**

Depende da tecnologia de réplica, e não sabemos qual é a sua. A documentação da Microsoft sobre grupos de disponibilidade Always On diz o seguinte:

- O banco secundário legível não aceita mudança de esquema nem de dado.
- Outros bancos de leitura e escrita da mesma instância aceitam escrita, inclusive `tempdb`.
- O grupo de disponibilidade básico, só da edição Standard, nem permite leitura no secundário.

Leitura da mentoria: por isso a silver não mora no secundário. Essas páginas tratam só do Always On, e nada disso foi executado aqui (nível 1, conferido na documentação). O T-SQL da silver e da gold está no capítulo 17.

Antes de desenhar, leve estas perguntas ao time: que tecnologia é a nossa réplica? Qual edição? Ela aceita leitura? Em que banco gravável a silver vai morar?

Você já sabe onde cada regra mora. Mas o critério inteiro depende de uma palavra que ainda não provamos: grão. É dela que trata o próximo capítulo.

#### 5. Grão: o que uma linha significa

Você já sabe qual relatório precisa. Por que não começar pelo `SELECT`? Porque falta uma resposta anterior a ele. A frase guia desta apostila diz qual: antes do SQL, decida o que uma linha significa.

##### 5.1 O que é o grão, e por que ele vem antes

O que é uma linha da fato de vendas? Responda antes de seguir. No laboratório, é um item de pedido, não um pedido.

**O que é**

Grão (grain) é o que uma linha da tabela significa. No Kimball, ele diz exatamente o que uma linha da tabela de fato representa. Fato é a medição de um evento de negócio, quase sempre numérica. Dimensão é o contexto do evento, com os atributos usados para filtrar e agrupar.

Modelo mental: a nota fiscal. A nota inteira é o pedido. Cada linha dela traz um produto, uma quantidade e um valor. Essa linha é o item. A fato de vendas guarda linhas da nota, não notas.

**Como funciona na prática**

O desenho dimensional do Kimball tem quatro decisões, nesta ordem. Aplicadas à rede de lojas:

| Passo | Decisão | Na rede de lojas |
|---|---|---|
| 1 | Escolher o processo de negócio | A venda |
| 2 | Declarar o grão | Uma linha por item de pedido |
| 3 | Identificar as dimensões | Produto, loja e data |
| 4 | Identificar os fatos | `quantidade` e `valor_item` |

O passo 2 é o central. Toda dimensão ou fato candidato tem de ser coerente com o grão. Por isso ele vem antes dos passos 3 e 4.

Vamos testar com o pedido 104. Ele tem dois itens, de dois produtos. Sempre que possível, a dimensão deve ter um único valor para cada linha da fato. Com uma linha por pedido, qual produto entraria na linha do 104? Nenhum serve. Com uma linha por item, cada linha tem o seu.

O mesmo vale para a medida, a coluna numérica que se resume. A fato só aceita medida coerente com o grão. O total do pedido 104 não cabe na linha de item: copiado nas duas linhas, ele seria somado duas vezes.

**O equívoco comum**

Modelar pelo relatório. A diretoria pede receita por dia, e a tentação é criar só uma tabela com uma linha por dia. Só que a fato corresponde a um evento físico observável, não às exigências de um relatório. A venda aconteceu item a item.

O laboratório tem a tabela por dia, `gold.vendas_por_dia`, e ela é lida da fato. O item é o nível mais detalhado que o laboratório registra desta venda. O Kimball diz que o grão atômico resiste a pergunta imprevista, e aqui dá para ver isso. Quando alguém perguntar qual produto vendeu mais no dia 20, `vendas_por_dia` não responde: as colunas dela são dia, pedidos, pedidos pagos e receita. A `fct_vendas` responde.

##### 5.2 Onde escrever o grão

Decidi o grão. Onde isso fica, para não morar só na minha cabeça?

**Como funciona na prática**

Critério da mentoria: escreva o grão como comentário no topo do SQL, com a forma "uma linha por". É assim que `lab/sql/30_gold.sql` começa:

```sql
-- Gold star. Grain written before the SQL:
--   fct_vendas: one row per order item.
--   dim_produto: one row per product and price period (type 2), plus one row for the unknown member.
--   dim_loja: one row per store. dim_data: one row per calendar day.
```

> Verificação: nível 3. Cabeçalho do arquivo executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/30_gold.sql`. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`. O comentário em si não executa: a prova dele está na seção 5.5.

Em português, com a chave que cada frase promete:

| Tabela | Uma linha significa | Chave que não pode repetir |
|---|---|---|
| `fct_vendas` | Um item de pedido | `pedido_id` e `item_seq` |
| `dim_produto` | Um produto num período de preço, mais uma linha para o membro desconhecido (unknown member) | `produto_id` e `valido_de` |
| `dim_loja` | Uma loja | `loja_id` |
| `dim_data` | Um dia do calendário | `data_id` |

Repare em `dim_produto`. O grão não é "um produto". Por isso o `JOIN` da fato com essa dimensão usa o produto e o intervalo de datas. Os capítulos 11 e 12 detalham esse encontro.

**O equívoco comum**

Escrever "dados de vendas" e achar que declarou o grão. Essa frase não diz o que conta como uma linha. Critério da mentoria: se a frase não aponta para uma chave que você consegue testar, ela ainda não é um grão.

##### 5.3 Grãos não se misturam

A meta do mês e o pagamento não podem ficar na mesma tabela da venda? Fica tudo num lugar só.

**O que é**

Não podem. Grãos diferentes não se misturam na mesma fato. A documentação do Power BI pede o mesmo: a fato carrega sempre num grão consistente ("always load data at a consistent grain"). Ela também recomenda classificar cada tabela como dimensão ou fato, sem misturar os dois tipos.

No laboratório, o pedido 104 aparece em três grãos. São uma linha em `pedidos`, duas em `itens_pedido` e duas em `pagamentos`, que tem uma linha por parcela. Três significados, três tabelas. O capítulo 10 mostra o que acontece quando dois lados desses se juntam sem cuidado.

**O equívoco comum**

"Tem coluna de data, então o grão é dia." Não é. Os valores das chaves, não só as colunas, determinam o grão. Uma meta guardada no primeiro dia do mês tem grão mês, mesmo com coluna de data.

**Como inspecionar**

Olhe os valores, não o nome da coluna. Critério da mentoria: se toda data da tabela cai no dia 1, é sinal de grão mês; confirme com quem carrega a tabela.

##### 5.4 O grão vale fora da gold?

Isso é só para a fato, ou serve para a silver também?

O Kimball fala da tabela de fato. Ampliar a pergunta para a silver é critério da mentoria, não dele. Ampliamos porque a limpeza depende dela. A `silver.pedidos` promete uma linha por pedido, e a `silver.itens`, uma linha por item de pedido.

No Lab 3, a bronze tem 11 linhas de pedido e a silver tem 10. Sem a frase "uma linha por pedido", nada diz que essa linha a mais é um problema.

##### 5.5 Como provar que o grão vale

Escrevi o comentário. Como sei que ele é verdade? Ainda não sabe. Comentário não impede duplicata. A prova é uma consulta.

**Com consulta, à mão**

Agrupe pela chave do grão e peça as chaves com mais de uma linha: `GROUP BY chave HAVING count(*) > 1`. Zero chaves repetidas, o grão vale nesta carga. Esta é a prova do Lab 3:

```sql
SELECT 'fct_vendas' AS tabela, count(*) AS chaves_repetidas FROM (
    SELECT pedido_id, item_seq FROM gold.fct_vendas GROUP BY 1, 2 HAVING count(*) > 1) x
UNION ALL
SELECT 'itens com fornecedor', count(*) FROM (
    SELECT i.pedido_id, i.item_seq FROM silver.itens i
    JOIN bronze.produto_fornecedor pf USING (produto_id) GROUP BY 1, 2 HAVING count(*) > 1) x;
```

```text
        tabela        | chaves_repetidas 
----------------------+------------------
 fct_vendas           |                0
 itens com fornecedor |                5
(2 rows)
```

> Verificação: nível 3. Trecho de `lab/sql/31_fan_out.sql`, executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -f /sql/31_fan_out.sql`. Saída copiada de `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

A fato passou. A segunda linha mostra o oposto: juntar os itens com uma tabela em que um produto tem dois fornecedores repete cinco chaves. Esse `JOIN` não dá erro nenhum. No dia 20, 6 linhas viram 9, e a receita vai de 430,90 para 850,90. É o fan-out, o `JOIN` que multiplica linhas, tema do capítulo 10.

**Com teste, no dbt**

O grão também é testável sem pacote, com `unique` sobre a expressão. No projeto do laboratório, a frase de grão vira descrição, e o teste fica ao lado dela:

```yaml
  - name: stg_itens
    description: One row per order item.
    data_tests:
      - unique:
          arguments:
            column_name: "(pedido_id || '-' || item_seq)"
```

Agora vamos quebrar o grão de propósito. O Lab 6 carrega os itens do pedido 104 duas vezes e roda os dois fluxos. O `dbt build` acusa, em três linhas da saída:

```text
20:39:03  15 of 46 FAIL 2 unique_stg_itens__pedido_id_item_seq_ .......................... [FAIL 2 in 0.19s]
20:39:03  17 of 46 FAIL 1 assert_itens_batem_com_pedido .................................. [FAIL 1 in 0.03s]
20:39:04  Done. PASS=27 WARN=2 ERROR=2 SKIP=15 NO-OP=0 REUSED=0 TOTAL=46
```

Depois, a comparação das duas golds:

```text
    dia     | gold_a_mao | gold_dbt 
------------+------------+----------
 2026-10-20 |     741.80 |   430.90
 2026-10-21 |     111.90 |   111.90
 2026-10-22 |     293.30 |   293.30
(3 rows)
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse`, em 2026-11-03, em Linux, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`. Trecho de `lab/projeto_dbt/models/silver/_silver.yml`. Carga dupla: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/12_bronze_itens_carga_dupla.sql`. À mão: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/20_silver.sql -f /sql/30_gold.sql`. No dbt: `docker compose --profile dbt run --rm dbt dbt build`. Comparação: `docker compose exec -T postgres psql -U dw -d dw -c "select g.dia, g.receita_paga as gold_a_mao, d.receita_paga as gold_dbt from gold.vendas_por_dia g join dbt_gold.vendas_por_dia d using (dia) order by dia"`. Saídas copiadas de `lab/saidas/lab6_testes_que_param.txt`; `dbt parse` em `lab/saidas/lab5_projeto_dbt.txt`.

Mesmo erro de carga, dois resultados. O `FAIL 2` são as duas chaves repetidas. O `FAIL 1` é um segundo teste, que compara os itens com o valor do pedido. O `dbt build` sai com código 1: falha de teste faz os dependentes serem pulados, e a gold do dbt mantém 430,90. O SQL à mão sai com código 0 e publica 741,80, sem erro nenhum.

Isso não é motivo para fugir do SQL à mão. Critério da mentoria: começar assim é caminho válido, desde que você rode a consulta de prova antes de publicar e pare a carga se ela devolver chave repetida. O dbt automatiza a parada. O raciocínio é o mesmo. O capítulo 13 volta aos testes e mostra o que cada um não pega.

Com o grão escrito, a limpeza ganha critério. No próximo capítulo, vamos tratar a silver sabendo o que uma linha de pedido significa, e isso inclui aquela linha a mais.

#### 6. Silver: texto, coluna redundante e duplicata

"Tenho o dado na bronze. Por onde começo a limpar sem estragar nada?" É o medo de quem escreve a primeira silver em SQL, e o do gerente de TI do nosso caso.

O caminho é curto: um tratamento por vez, com o antes e o depois lado a lado. Aqui vamos tratar texto, coluna redundante e duplicata. Nulo e `CASE WHEN` ficam para o capítulo 7. Datas e fuso, para o 8.

##### 6.1 O que entra na silver?

**O que é**

Na documentação da Databricks, a bronze recebe o dado cru, com validação mínima. A silver limpa e valida: nulos, duplicatas, conversão de tipo, junções. E guarda ao menos uma representação validada e não agregada de cada registro.

**Critério da mentoria**, o mesmo do capítulo 4: na silver, a regra que conserta registro a registro sem mudar o grão.

**Como funciona na prática**

Acompanhe pelo Lab 1 do capítulo 20, com dois arquivos. `20_silver.sql` guarda as regras. `21_silver_antes_depois.sql` guarda a prova. É SQL à mão. O capítulo 15 monta o mesmo fluxo como projeto dbt.

Repita o mesmo ritual em cada tratamento: mostre o antes, escreva a regra, mostre o depois, conte as linhas.

##### 6.2 Texto: `TRIM`, caixa e acento

"Se eu passar `TRIM` e `LOWER` em tudo, o texto fica certo?" Fica limpo. Certo é outra coisa.

**Como funciona na prática**

Os colchetes abaixo existem para você enxergar o espaço sobrando.

```sql
SELECT '[' || categoria || ']' AS antes,
       '[' || lower(unaccent(trim(categoria))) || ']' AS so_limpeza
FROM bronze.produtos_foto
WHERE _dia_referencia = (SELECT min(_dia_referencia) FROM bronze.produtos_foto) ORDER BY id;
```

```text
    antes     |  so_limpeza  
--------------+--------------
 [Vestuário]  | [vestuario]
 [mercearia]  | [mercearia]
 [UTILIDADES] | [utilidades]
 [Papelaria]  | [papelaria]
 [Papelria ]  | [papelria]
(5 rows)
```

`trim` tirou o espaço das pontas, `lower` uniformizou a caixa e `unaccent` tirou o acento. `unaccent` é extensão do Postgres, marcada como "trusted" (confiável): instala quem tem `CREATE` no banco. O laboratório já a cria.

> Verificação: nível 3. Trechos de `lab/sql/21_silver_antes_depois.sql`, executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -f /sql/21_silver_antes_depois.sql`. Saídas copiadas de `lab/saidas/lab1_silver_a_mao.txt`. Vale para os blocos de antes e depois deste capítulo.

**O equívoco comum**

Achar que limpar corrige. Olhe a última linha: `'Papelria '` virou `'papelria'`. Limpo e ainda errado. `TRIM`, caixa e `unaccent` não corrigem erro de digitação.

Limpar também tem custo. A cidade passa por `initcap(unaccent(trim(cidade)))`:

```text
 id |     antes     |   depois    
----+---------------+-------------
  1 | [São Paulo]   | Sao Paulo
  2 | [SAO PAULO ]  | Sao Paulo
  3 | [Santo André] | Santo Andre
(3 rows)
```

As duas grafias de São Paulo viraram uma, ao custo do acento. `Santo André` virou `Santo Andre`. Decida se o relatório aceita isso. O que não pode é acontecer sem ninguém ver.

##### 6.3 De-para: a correção que tem dono

"Então quem corrige `papelria`?" Uma tabela de de-para: cada valor de origem aponta para o valor certo. Só ela leva a `papelaria`.

**Como funciona na prática**

```sql
-- TRIM, case and accent do not fix a typo: that takes a mapping someone owns.
CREATE TABLE silver.de_para_categoria (categoria_origem text PRIMARY KEY, categoria text NOT NULL);
INSERT INTO silver.de_para_categoria VALUES ('papelria', 'papelaria');

-- Latest photo of each product, not the latest global one: a product that leaves
-- the last photo keeps its name and category, so its versions stay in the dimension.
CREATE TABLE silver.produtos AS
WITH ultima_foto AS (
    SELECT DISTINCT ON (id) *
    FROM bronze.produtos_foto
    ORDER BY id, _dia_referencia DESC
)
SELECT u.id AS produto_id,
       initcap(trim(u.nome)) AS nome,
       COALESCE(d.categoria, lower(unaccent(trim(u.categoria)))) AS categoria,
       u.preco,
       u.custo  -- stays null on purpose: unknown cost is not zero cost
FROM ultima_foto u
LEFT JOIN silver.de_para_categoria d
       ON d.categoria_origem = lower(unaccent(trim(u.categoria)));
```

```text
 produto_id |        nome        | categoria  
------------+--------------------+------------
         10 | Camiseta Básica    | vestuario
         20 | Café Torrado 500g  | mercearia
         30 | Caneca De Cerâmica | utilidades
         40 | Caderno            | papelaria
         50 | Lápis              | papelaria
(5 rows)
```

> Verificação: nível 3. Trecho de `lab/sql/20_silver.sql`, executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql`. Saída em `lab/saidas/lab1_silver_a_mao.txt`.

Vamos ler o bloco na ordem:

1. `ultima_foto` pega a foto mais recente de cada produto.
2. O `LEFT JOIN` procura no de-para o texto já limpo.
3. O `COALESCE` usa a categoria do de-para, se achou. Se não achou, fica o texto limpo.

`Lápis` chega como `papelaria`. Os cinco produtos continuam cinco. O `LEFT JOIN` não descarta produto, e a chave primária do de-para impede que uma linha se multiplique. Por isso este `JOIN` pode morar na silver: conserta um registro, sem mudar o grão.

Repare num custo pequeno: `initcap` escreveu `Caneca De Cerâmica`, com o "De" maiúsculo.

**O equívoco comum**

Achar que o de-para fica pronto. Suponha um erro novo, como `papelarai`. Ele não acha linha no de-para e passa como categoria nova, sem aviso.

**Critério da mentoria:** todo de-para tem dono. Escreva quem responde por ele e quem decide o nome certo. Quase sempre é o negócio, não quem escreve o SQL.

##### 6.4 Coluna redundante: qual delas fica?

"A tabela traz `valor` e o texto `'45,00'`. Posso apagar uma?" Pode, depois de provar que as duas dizem a mesma coisa.

**Como inspecionar**

```sql
SELECT count(*) AS linhas,
       count(*) FILTER (WHERE replace(valor_texto, ',', '.')::numeric <> valor) AS divergentes
FROM bronze.pedidos;
```

```text
 linhas | divergentes 
--------+-------------
     11 |           0
(1 row)
```

Zero divergentes em 11 linhas. Só agora `valor_texto` pode ficar fora da silver. Nada se perde: a bronze continua com ela.

**Como decidir**

Critério da mentoria:

| Situação | O que fazer |
|---|---|
| As duas concordam, e uma tem o tipo certo | Mantenha a de tipo certo: `valor`, numérico |
| O fato só existe em texto | Converta e mantenha a convertida: `emissao_texto` vira `dia_emissao` (capítulo 8) |
| As duas divergem | Não escolha sozinho. Divergência é achado: leve a quem conhece a origem |

**O equívoco comum**

Decidir pelo nome, ou pela coincidência. `dia_emissao` e `dia_local` ficam as duas na silver. Emissão e criação podem ser fatos diferentes, mesmo quando caem no mesmo dia (inferência pelo nome das colunas, confirme com quem conhece a origem). Antes de apagar, pergunte o que cada coluna significa.

##### 6.5 Duplicata: por que o `DISTINCT` não resolve?

"Tem linha repetida. Não é só pôr `DISTINCT`?" Primeiro, o que uma linha significa. Na silver de pedidos, pelo critério da mentoria do capítulo 5, uma linha é um pedido. A bronze não cumpre isso: ela guarda uma linha por carga. Deduplicar faz a tabela cumprir o grão combinado. Por isso é o único tratamento deste capítulo que muda a contagem.

**Como funciona na prática**

O pedido 103 entrou na bronze às 18h30, como `pendente`. Depois foi cancelado, e a carga seguinte trouxe a versão nova. As duas linhas ficam lá. Vamos ver o que cada caminho faz com elas.

```sql
SELECT count(*) AS bronze, (SELECT count(*) FROM (SELECT DISTINCT * FROM bronze.pedidos) d) AS com_distinct,
       (SELECT count(*) FROM (SELECT DISTINCT id FROM bronze.pedidos) d) AS ids_distintos,
       (SELECT count(*) FROM silver.pedidos) AS silver_row_number
FROM bronze.pedidos;
SELECT id, status, atualizado_em, to_char(_carregado_em AT TIME ZONE 'UTC', 'YYYY-MM-DD') AS carregado_utc
FROM bronze.pedidos WHERE id = 103 ORDER BY _carregado_em;
SELECT pedido_id, status FROM silver.pedidos WHERE pedido_id = 103;
```

```text
 bronze | com_distinct | ids_distintos | silver_row_number 
--------+--------------+---------------+-------------------
     11 |           11 |            10 |                10
(1 row)

 id  |  status   |    atualizado_em    | carregado_utc 
-----+-----------+---------------------+---------------
 103 | pendente  | 2026-10-20 18:05:00 | 2026-10-20
 103 | cancelado | 2026-10-20 19:00:00 | 2026-11-03
(2 rows)

 pedido_id |  status   
-----------+-----------
       103 | cancelado
(1 row)
```

A data da segunda linha muda na sua execução, porque a carga usa `now()`.

`SELECT DISTINCT` só remove linhas idênticas. As versões do 103 diferem no status e nas datas, então 11 continuam 11. O `DISTINCT` guarda as duas, e um relatório por status contaria o mesmo pedido duas vezes. `DISTINCT id` acerta a conta, mas não diz qual versão vale.

A silver escolhe pela chave, e a carga mais recente fica. No bloco abaixo, olhe por enquanto só a CTE (expressão de tabela comum) `ultima_carga` e o `WHERE`:

```sql
CREATE TABLE silver.pedidos AS
WITH ultima_carga AS (
    SELECT *, row_number() OVER (PARTITION BY id ORDER BY _carregado_em DESC) AS ordem
    FROM bronze.pedidos
)
SELECT id AS pedido_id,
       loja_id,
       COALESCE(NULLIF(initcap(trim(cliente)), ''), 'Não informado') AS cliente,
       valor,
       lower(trim(status)) AS status_origem,
       CASE lower(trim(status))
           WHEN 'pago' THEN 'pago'
           WHEN 'cancelado' THEN 'cancelado'
           WHEN 'pendente' THEN 'pendente'
           ELSE 'desconhecido'
       END AS status,
       to_date(emissao_texto, 'DD/MM/YYYY') AS dia_emissao,
       criado_em AT TIME ZONE 'America/Sao_Paulo' AS criado_em_utc,
       criado_em::date AS dia_local
FROM ultima_carga
WHERE ordem = 1;
```

> Verificação: nível 3. Trecho de `lab/sql/20_silver.sql`, com a versão, o comando e o arquivo de saída da seção 6.3.

1. `PARTITION BY id` separa as linhas por pedido.
2. `ORDER BY _carregado_em DESC` põe a carga mais recente primeiro. Esse é o desempate, escrito no código.
3. `row_number()` numera as linhas dentro de cada pedido.
4. `WHERE ordem = 1` guarda a primeira. O 103 fica um só, `cancelado`.

**O equívoco comum**

Achar que `DISTINCT`, no máximo, não ajuda. Ele pode apagar venda. Numa prova curta, com dados sintéticos, `DISTINCT produto_id, valor` juntou 3 itens reais numa linha. Na mesma prova, um pedido carregado como `pendente` e depois como `pago` continuou duas vezes. Nenhum dos dois casos deu erro.

> Verificação: nível 3, `postgres:16.15-alpine`, em 2026-11-04: `docker compose exec -T postgres psql -U dw -d dw -X -v ON_ERROR_STOP=1 -q -f /sql/77_provas_curtas_do_join.sql`. Saída em `lab/saidas/lab9_provas_curtas_do_join.txt`.

**Como decidir**

A coluna "Use" é critério da mentoria:

| Forma | O que faz | Use |
|---|---|---|
| `SELECT DISTINCT *` | Remove só linha idêntica | Não use para deduplicar por chave |
| `SELECT DISTINCT id` | Lista as chaves, sem as outras colunas | Só para contar chaves |
| `DISTINCT ON (id)` sem `ORDER BY` | Uma linha por chave; qual delas, a documentação diz que é imprevisível | Não use |
| `DISTINCT ON (id)` com `ORDER BY` | Uma linha por chave, com desempate, como em `ultima_foto` | No Postgres |
| `row_number()` com `ordem = 1` | Uma linha por chave, com desempate | No Postgres e no SQL Server |

**Como inspecionar**

Confira se o desempate desempata. Milissegundos não evitam empate dentro de uma carga: na bronze do laboratório, as 13 linhas de `itens_pedido`, gravadas num só `INSERT`, têm um só `_carregado_em`, porque `now()` devolve o início da transação (`lab/saidas/lab9_fatos_da_carga.txt`, 2026-11-04). Chave repetida dentro do mesmo lote empataria, e a carga mais recente não decidiria nada. A carga dupla do laboratório tem dois instantes distintos, como mostra a coluna `carregado_utc` da saída acima, então esse empate não foi exercitado.

Se o seu dado pode repetir chave no mesmo lote, acrescente uma segunda coluna ao `ORDER BY`, como `atualizado_em` (critério da mentoria).

No SQL Server, `DISTINCT ON` dá erro, e a documentação avisa que `ROW_NUMBER` é não determinístico quando o `ORDER BY` empata: o capítulo 17 mostra a versão em T-SQL.

##### 6.6 Posso deixar a regra no Power Query e repetir no SQL?

Pode, e os números vão divergir sem erro nenhum.

**Como funciona na prática**

Numa simulação em SQL, a mesma regra de "pago" foi escrita de dois jeitos, sobre os mesmos dados:

| Regra | Soma |
|---|---|
| `status = 'pago'` | 130,00 |
| `lower(trim(status)) = 'pago'` | 170,00 |

A primeira não enxerga grafias como `PAGO` e ` Pago `, que a bronze da nossa rede também tem.

> Verificação: nível 3 como simulação, `postgres:16.15-alpine`, em 2026-11-03, fora dos scripts do laboratório. As duas regras estão em SQL. Não executamos Power Query.

**O equívoco comum**

Esperar uma regra pronta do fabricante. Não achamos página do Microsoft Learn sobre regra duplicada entre Power Query e SQL. O que ele recomenda, em outro cenário, segue o mesmo princípio: tirar a preparação do Power Query de cada arquivo do Desktop e centralizá-la num dataflow (fluxo de dados), em Power Query Online, para chegar a uma fonte única da verdade. Essa página trata do Dataflow Gen1, em estado legado, e indica o Gen2.

**Critério da mentoria:** cada regra mora num lugar só. Aqui, em SQL no banco, na silver. O relatório lê a silver pronta. O capítulo 19 ajuda a decidir isso no seu contexto.

A silver já tem texto limpo, uma coluna por fato e uma linha por pedido. Falta o que veio vazio: no próximo capítulo, vamos decidir o que fazer com cada nulo.

#### 7. Silver: nulo com critério e CASE WHEN

"Coloco `COALESCE` em tudo, para não sobrar nulo?" É a dúvida de quem abre a silver pela primeira vez. A nossa resposta é não. Nulo que deve alertar não vira zero.

`COALESCE` devolve o primeiro argumento que não é nulo. Ele é útil, e também é a forma mais rápida de apagar um problema. A frase guia desta apostila vale aqui, uma escala abaixo: antes do `COALESCE`, decida o que o vazio significa.

##### 7.1 O que fazer com cada nulo?

"Existe uma regra, ou decido coluna por coluna?" Existe um critério, e ele olha para o lugar em que o nulo está.

**O que é**

O critério é do Kimball, e tem três casos.

| Onde o nulo está | O que fazer | Motivo |
|---|---|---|
| Medida, a coluna numérica da fato que se resume | Fica nulo | `SUM`, `COUNT`, `MIN`, `MAX` e `AVG` tratam o nulo corretamente |
| Chave estrangeira na fato, a coluna que aponta para a dimensão | Vira uma linha padrão na dimensão, de desconhecido ou não aplicável, com chave substituta própria | Chave estrangeira nula na fato deve ser evitada |
| Atributo descritivo na dimensão | Vira texto, como "Unknown" ou "Not Applicable" | Bancos diferentes agrupam e filtram nulo de forma inconsistente |

A chave estrangeira volta no capítulo 12, com o membro desconhecido. Aqui ficamos com os outros dois casos.

**O equívoco comum**

O `COALESCE(valor, 0)` parece inofensivo, porque a soma não muda. Vamos ver numa conta de 6 itens, 1 deles sem valor.

| Conta | Valor nulo | Trocado por zero |
|---|---|---|
| Soma | 220,00 | 220,00 |
| Média | 44,00 | 36,67 |

A soma igual é o que engana. O número parece completo, e o item sem valor some do radar. Sem a troca, `count(valor)` dá 5 e `count(*)` dá 6. Essa diferença é o sinal da falha, e o zero apaga o sinal.

> Verificação: nível 3, `postgres:16.15-alpine`, em 2026-11-03. Conta avulsa, fora dos scripts do laboratório: não há arquivo em `lab/saidas/` para ela. Para refazer: uma tabela de 6 itens com 1 valor nulo, e `sum`, `avg` e `count` com e sem `COALESCE`.

Outro detalhe: soma de zero linhas é nulo, não zero. Critério da mentoria: nesse caso, o nulo diz que não houve linha, não que faltou dado. Mostrar zero no relatório final pode fazer sentido. Trocar o valor do item, na silver, não faz.

##### 7.2 Como decido na tabela de verdade?

"Entendi os casos, mas e na minha tabela?" Vamos aos três nulos da rede de lojas. Escreva a regra e o motivo antes do SQL.

| Coluna | Regra | Motivo |
|---|---|---|
| `custo` do produto | Fica nulo e avisa | Custo desconhecido não é custo zero |
| `status` do pedido | Vira `'desconhecido'` e é contado | Pedido fora de `pago` sai da receita, e alguém precisa ver |
| `cliente` do pedido | Vira `'Não informado'` | Critério da mentoria: nenhuma conta depende dele, e nulo e vazio viram um rótulo só |

O Kimball fala de medida na fato e de atributo na dimensão. Aqui, as três colunas estão na silver. Levar o critério para lá, e tratar `custo` como medida porque ele entra em conta, é critério da mentoria.

**Como funciona na prática**

No produto, o custo passa sem tratamento nenhum, de propósito.

```sql
       u.preco,
       u.custo  -- stays null on purpose: unknown cost is not zero cost
```

No pedido, o cliente e o status ganham regra.

```sql
       COALESCE(NULLIF(initcap(trim(cliente)), ''), 'Não informado') AS cliente,
       valor,
       lower(trim(status)) AS status_origem,
       CASE lower(trim(status))
           WHEN 'pago' THEN 'pago'
           WHEN 'cancelado' THEN 'cancelado'
           WHEN 'pendente' THEN 'pendente'
           ELSE 'desconhecido'
       END AS status,
```

> Verificação: nível 3. Trechos de `lab/sql/20_silver.sql`, executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql`. Saída em `lab/saidas/lab1_silver_a_mao.txt`.

**O custo: fica nulo e avisa**

O lápis, produto 50, veio sem custo, e vendemos 12,00 dele. Compare as duas colunas da direita.

```text
 produto_id | custo_silver | venda  | margem_com_nulo | margem_com_zero 
------------+--------------+--------+-----------------+-----------------
         10 |        30.00 | 600.00 |          300.00 |          300.00
         20 |        20.00 | 133.20 |           53.20 |           53.20
         30 |         7.00 |  10.90 |            3.90 |            3.90
         40 |        10.00 |  80.00 |           40.00 |           40.00
         50 |              |  12.00 |                 |           12.00
(5 rows)

 margem_soma_ignora_nulo | margem_com_zero | itens_sem_custo 
-------------------------+-----------------+-----------------
                  397.10 |          409.10 |               1
(1 row)
```

Com zero, o lápis teria 100% de margem, a maior da rede. O total iria para 409,10, como se ele saísse de graça. E 397,10 também não é a margem completa: é a margem dos itens com custo, porque a soma ignora o nulo. A margem completa depende de um custo que a origem não mandou. Por isso o nulo vem com aviso, e `itens_sem_custo` fica ao lado do total.

**O cliente: vira rótulo**

Dois pedidos vieram sem cliente. O 105 veio nulo, e aparece em branco na coluna `antes`. O 110 veio com texto vazio, e aparece como `[]`.

```text
 id  |     antes      |    depois     
-----+----------------+---------------
 101 | [  Cliente A ] | Cliente A
 103 | [cliente c]    | Cliente C
 105 |                | Não informado
 107 | [cliente f ]   | Cliente F
 110 | []             | Não informado
(5 rows)
```

Para quem lê o relatório, os dois são a mesma coisa. O `NULLIF` devolve nulo quando o texto é igual a vazio, e o `COALESCE` troca o nulo pelo rótulo.

Aqui não contamos, e isso também é uma decisão. Critério da mentoria: nenhuma conta depende do nome do cliente. Se a área cobrar cadastro completo, conte também.

> Verificação: nível 3. Saídas do `lab/sql/21_silver_antes_depois.sql`, em 2026-11-03, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -f /sql/21_silver_antes_depois.sql`. Arquivo `lab/saidas/lab1_silver_a_mao.txt`, o mesmo do Lab 1.

##### 7.3 E quando a origem manda um status novo?

"O sistema criou `estornado` e ninguém me avisou. O que a silver faz?" Depende de uma palavra.

**O que é**

A documentação do Postgres é direta: "If the ELSE clause is omitted and no condition is true, the result is null." Sem `ELSE`, se nenhuma condição casa, o resultado é nulo.

**Como funciona na prática**

```sql
SELECT status_novo,
       CASE status_novo WHEN 'pago' THEN 'pago' WHEN 'cancelado' THEN 'cancelado' END AS sem_else,
       CASE status_novo WHEN 'pago' THEN 'pago' WHEN 'cancelado' THEN 'cancelado' ELSE 'desconhecido' END AS com_else
FROM (VALUES ('pago'), ('estornado')) AS t(status_novo);
```

```text
 status_novo | sem_else |   com_else   
-------------+----------+--------------
 pago        | pago     | pago
 estornado   |          | desconhecido
(2 rows)
```

> Verificação: nível 3. Saída do `lab/sql/21_silver_antes_depois.sql`, em 2026-11-03, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -f /sql/21_silver_antes_depois.sql`. Arquivo `lab/saidas/lab1_silver_a_mao.txt`.

Sem `ELSE`, o estorno vira nulo em silêncio. A consulta roda, e nada reclama. Com `ELSE` nomeado, o valor continua visível. O nome é escolha sua: `'desconhecido'` ou `'nao_mapeado'`, por exemplo.

No `CASE` da silver, status nulo e status novo caem no mesmo `ELSE`. Critério da mentoria: a silver guarda também o `status_origem`. O `status` diz que não reconhecemos. O `status_origem` diz o que chegou.

**O equívoco comum**

Achar que a lista de `WHEN` está completa. Ela descreve o que a origem mandava no dia em que você escreveu. O `ELSE` é para o dia seguinte.

##### 7.4 `'desconhecido'` na tabela resolve?

"Agora não tem mais nulo. Terminei?" Ainda não. Inferência: rótulo que ninguém conta é o nulo com outro nome.

A apostila de Orquestração trocou o status nulo por `'desconhecido'` com `COALESCE`. Continua certo, porque atributo descritivo vira texto. O `CASE` com `ELSE` faz o mesmo e cobre também o valor novo. O que faltava é contar.

**Como inspecionar**

Comece à mão. Rode esta consulta depois de cada carga e olhe a linha `desconhecido`.

```sql
SELECT status, count(*) AS pedidos, sum(valor) AS valor FROM silver.pedidos GROUP BY 1 ORDER BY 1;
```

```text
    status    | pedidos | valor  
--------------+---------+--------
 cancelado    |       1 |  45.00
 desconhecido |       1 |  80.50
 pago         |       7 | 836.10
 pendente     |       1 |  15.00
(4 rows)
```

> Verificação: nível 3. Consulta e saída do `lab/sql/21_silver_antes_depois.sql`, em 2026-11-03, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -f /sql/21_silver_antes_depois.sql`. Arquivo `lab/saidas/lab1_silver_a_mao.txt`.

É o pedido 102, que veio com status nulo. Os 80,50 dele ficam fora dos 836,10 da receita paga. Se ele foi pago, ninguém sabe olhando só para o total.

A mesma pergunta vira teste de dado quando o fluxo vira projeto dbt, no capítulo 15. Teste de dado é a consulta que busca as linhas que desmentem a regra: zero linhas, passou. Por ora, leia só o `SELECT`.

```sql
{{ config(severity='warn') }}

-- Warns when the source sends a status nobody mapped, so the else branch does not hide it.
select pedido_id, status_origem
from {{ ref('stg_pedidos') }}
where status = 'desconhecido'
```

```text
20:38:12  18 of 46 WARN 1 assert_status_desconhecido ..................................... [WARN 1 in 0.04s]
20:38:12  24 of 46 WARN 1 not_null_stg_produtos_custo .................................... [WARN 1 in 0.07s]
20:38:13  Done. PASS=44 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=46
```

> Verificação: nível 3 pela execução, com `docker compose --profile dbt run --rm dbt dbt build`, e nível 2 por `dbt parse` e SQL compilado, em 2026-11-03, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`. Código em `lab/projeto_dbt/tests/assert_status_desconhecido.sql`, saída em `lab/saidas/lab5_projeto_dbt.txt`, o arquivo do Lab 5.

`WARN 1` é aviso com uma linha encontrada: o pedido 102. Com `severity='warn'` (severidade de aviso), o aviso aparece e a contagem fica registrada na saída. O outro `WARN 1` é o custo do lápis, num teste `not_null` (não nulo) também em aviso. Os dois estão ali de propósito. Um `WARN 2` amanhã diz que mais um pedido ficou sem status reconhecido.

Um `accepted_values` (valores aceitos) também pega o `ELSE` nomeado, se a lista deixar esse nome de fora. No laboratório, a lista inclui `desconhecido`, então esse teste passa. Quem conta é o teste acima. O que para a carga e o que só avisa é outra decisão, no capítulo 13.

Tudo aqui rodou em Postgres, em Linux. O critério não muda de banco, e a sintaxe muda. No SQL Server, `ISNULL` usa o tipo do primeiro argumento e pode truncar o rótulo: veja o capítulo 17.

Nulo decidido, rótulo contado. Falta a coluna que vem preenchida e mesmo assim engana: a data gravada em UTC e lida como horário local. É o próximo capítulo.

#### 8. Silver: datas e fuso horário

"O atendimento foi à meia-noite, e a loja fecha às 22h. O sistema está errado?"

Não. O sistema grava em UTC, o tempo universal coordenado, numa coluna sem fuso. Quem lê esse valor como horário local erra a hora e, perto da virada do dia, erra o dia. A frase guia vale também para uma coluna: antes do SQL, decida o que aquela hora significa, e em que fuso.

A apostila de Orquestração já tratou da agenda e da partição: a que horas a carga roda e onde ela grava. Aqui o assunto é o código de limpeza. Vamos ver a conversão certa, o lugar dela e o texto que nem data é.

##### 8.1 O dia que muda sem erro nenhum

"Quantos atendimentos a rede fez no dia 20?"

**Como funciona na prática**

A rede de lojas ganhou um sistema de atendimento que grava UTC. Rode o Lab 2 e compare as duas últimas colunas.

```sql
SELECT b.id, l.nome AS loja, l.fecha_as,
       b.criado_em_utc AS lido_como_esta,
       b.criado_em_utc AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo' AS certo
FROM bronze.atendimentos b JOIN silver.lojas l ON l.loja_id = b.loja_id ORDER BY b.id;
```

```text
 id |     loja      | fecha_as |   lido_como_esta    |        certo        
----+---------------+----------+---------------------+---------------------
  1 | Loja Centro   | 22:00:00 | 2026-10-20 13:15:00 | 2026-10-20 10:15:00
  2 | Loja Centro   | 22:00:00 | 2026-10-21 00:25:00 | 2026-10-20 21:25:00
  3 | Loja Norte    | 22:00:00 | 2026-10-21 00:50:00 | 2026-10-20 21:50:00
  4 | Loja São João | 20:00:00 | 2026-10-21 12:00:00 | 2026-10-21 09:00:00
(4 rows)
```

> Verificação: nível 3. Executado em 2026-11-03, em Linux, com a imagem `postgres:16.15-alpine`:
> `docker compose exec -T postgres psql -U dw -d dw -f /sql/22_fuso.sql`. Saída em
> `lab/saidas/lab2_fuso_e_datas.txt`.

Olhe o id 2. Gravado às 00h25 (UTC), parece ter acontecido depois do fechamento. Convertido, é 21h25 do dia anterior, com a loja aberta. Os ids 1 e 4 mudam só de hora. Os ids 2 e 3 mudam de dia, e o relatório troca de forma:

| Dia | Lido como está | Convertido |
|---|---|---|
| 2026-10-20 | 1 | 3 |
| 2026-10-21 | 3 | 1 |

**O equívoco comum**

Achar que, se o total bate, a conversão está certa. O total segue 4 nos dois casos. Nenhuma linha some e nenhum erro aparece. Inferência: um teste que só confere o total não pega esse problema.

**Como inspecionar**

Critério da mentoria, em dois passos. Escolha uma linha cujo horário você conhece e confira o dia dela na silver. Depois, conte os atendimentos por hora do dia: hora com a loja fechada pede uma olhada no fuso.

##### 8.2 A regra que decide o resultado

"Escrevi `AT TIME ZONE 'America/Sao_Paulo'`. Não era isso?"

**O que é**

No Postgres, um `timestamp` (data e hora) sem fuso seguido de `AT TIME ZONE z` é lido como se já estivesse em `z`. A documentação diz "assuming the given value is in the named time zone", supondo que o valor dado está no fuso nomeado. A expressão não converte para `z`. Ela supõe `z`.

Por isso, UTC gravado em coluna sem fuso pede dois passos: `x AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo'`. O primeiro declara que o valor está em UTC. O segundo lê esse instante no relógio de São Paulo.

**Como funciona na prática**

Vamos escrever de três jeitos, com a mesma origem:

```sql
SET TIME ZONE 'UTC';
SELECT x AS origem_utc,
       x AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo' AS certo,
       x AT TIME ZONE 'America/Sao_Paulo' AS direcao_errada_em_timestamptz,
       (x AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo') AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo' AS convertido_duas_vezes
FROM (VALUES (TIMESTAMP '2026-10-21 00:30')) AS t(x);
```

| Escrita | Resultado | Contra o certo |
|---|---|---|
| Dois passos | `2026-10-20 21:30` | certo |
| Só `AT TIME ZONE 'America/Sao_Paulo'` | `2026-10-21 03:30` UTC | 3 horas depois |
| Convertido duas vezes | `2026-10-20 18:30` | 3 horas antes |

> Verificação: nível 3, 2026-11-03, Postgres 16.15, mesmo comando e mesma captura da seção 8.1.

A direção errada ainda engana pela tela. Numa sessão em UTC, ela mostra 03:30. Numa sessão em `America/Sao_Paulo`, o mesmo instante aparece como `2026-10-21 00:30:00-03`, com o relógio do valor gravado. Parece que nada mudou, e são 3 horas depois do certo.

> Verificação: nível 3, 2026-11-04, Postgres 16.15: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/70_fuso_por_sessao.sql`, saída em `lab/saidas/lab9_fuso_por_sessao.txt`.

**O equívoco comum**

Decorar os dois passos e aplicar em toda coluna. A regra é uma, e a origem decide. Na mesma silver, o ERP grava horário local, e o pedido usa `criado_em AT TIME ZONE 'America/Sao_Paulo'`, um passo só. Está certo, porque o valor já está em São Paulo. A apostila de Orquestração mostrou esse caso.

Antes de converter, pergunte ao dono da origem em que fuso ela grava. Depois confirme com uma linha conhecida.

##### 8.3 O lugar certo, uma vez só

"Converto na silver, na gold ou no Power BI?"

**Critério da mentoria**

Na silver. A conversão conserta registro a registro e não muda o grão: um atendimento continua sendo uma linha. A bronze guarda o valor cru. A gold e o BI só leem o resultado.

```sql
-- The source stores UTC in a column without zone: declare it as UTC, then read it in local time.
CREATE TABLE silver.atendimentos AS
SELECT id AS atendimento_id,
       loja_id,
       COALESCE(atendido_em_utc, criado_em_utc) AT TIME ZONE 'UTC' AS inicio_utc,
       COALESCE(atendido_em_utc, criado_em_utc) AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo' AS inicio_local,
       (COALESCE(atendido_em_utc, criado_em_utc) AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo')::date AS dia_local,
       atendido_em_utc IS NULL AS sem_atendido_em
FROM bronze.atendimentos;
```

> Verificação: nível 3. Trecho de `lab/sql/20_silver.sql`, executado em 2026-11-03 no Postgres 16.15, no Lab 1:
> `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql`. Saída em
> `lab/saidas/lab1_silver_a_mao.txt`.

Repare em três escolhas. A tabela guarda o instante, o horário local e o dia local, cada um com o nome dizendo o que é. O relatório agrupa por `dia_local`. E a linha sem `atendido_em_utc` usa `criado_em_utc` e fica marcada em `sem_atendido_em`, então a troca aparece.

Sempre que possível, ponha o fuso no nome da coluna. Inferência: a conversão dupla nasce de quem pega uma coluna já local e converte de novo, sem saber. Com `_utc` e `_local` no nome, quem lê vê o que a coluna é.

**O equívoco comum**

Converter no BI "só para ver". No Power Query, `DateTime.LocalNow` devolve a hora da máquina no Desktop e UTC no Power Query Online, porque as máquinas da nuvem estão em UTC. Conversão de fuso feita no BI pode dar um resultado no Desktop e outro no serviço. Isso vem da documentação, nível 1: não rodamos nada em Power Query nesta mentoria. E, se a silver também converte, é a regra escrita duas vezes, que o capítulo 6 já mostrou divergindo.

##### 8.4 Nome do fuso, não deslocamento

"Brasília está em -3 o ano inteiro. Por que não desconto 3 horas?"

**Como funciona na prática**

Porque o dado tem passado. Compare as duas escritas em três anos:

```sql
SELECT x AS utc,
       x AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo' AS por_nome,
       x - interval '3 hours' AS menos_3_fixo
FROM (VALUES (TIMESTAMP '2018-12-01 12:00'), (TIMESTAMP '2019-12-01 12:00'), (TIMESTAMP '2026-12-01 12:00')) AS t(x);
```

```text
         utc         |      por_nome       |    menos_3_fixo     
---------------------+---------------------+---------------------
 2018-12-01 12:00:00 | 2018-12-01 10:00:00 | 2018-12-01 09:00:00
 2019-12-01 12:00:00 | 2019-12-01 09:00:00 | 2019-12-01 09:00:00
 2026-12-01 12:00:00 | 2026-12-01 09:00:00 | 2026-12-01 09:00:00
(3 rows)
```

> Verificação: nível 3, 2026-11-03, Postgres 16.15, mesmo comando e mesma captura da seção 8.1.

Em dezembro de 2018, São Paulo estava em UTC-2, no horário de verão. O nome do fuso sabe disso, e o desconto fixo erra 1 hora. Em 2019 e em 2026, os dois coincidem.

**O equívoco comum**

Trocar o nome por `'-03'`. Em `AT TIME ZONE`, esse texto é lido como especificação POSIX, positivo a oeste. A documentação avisa que é o oposto da convenção ISO-8601.

```sql
SELECT TIMESTAMP '2026-10-21 00:30' AT TIME ZONE 'UTC' AT TIME ZONE '-03' AS texto_menos_3,
       TIMESTAMP '2026-10-21 00:30' AT TIME ZONE 'UTC' AT TIME ZONE '+03' AS texto_mais_3,
       TIMESTAMP '2026-10-21 00:30' AT TIME ZONE 'UTC' AT TIME ZONE interval '-03:00' AS intervalo_menos_3;
```

```text
    texto_menos_3    |    texto_mais_3     |  intervalo_menos_3  
---------------------+---------------------+---------------------
 2026-10-21 03:30:00 | 2026-10-20 21:30:00 | 2026-10-20 21:30:00
(1 row)
```

> Verificação: nível 3, 2026-11-03, Postgres 16.15, mesmo comando e mesma captura da seção 8.1. A captura marca
> `America/Sao_Paulo` com `-03:00:00` e `is_dst` falso. A imagem traz o pacote `tzdata-2026e-r0`, e o Postgres dela lê os
> fusos de `/usr/share/zoneinfo` (`--with-system-tzdata`); saída em `lab/saidas/lab9_tzdata_da_imagem.txt`, 2026-11-04. A versão mais recente da base da IANA em 2026-11-03 é a 2026f, de 2026-10-27, segundo o NEWS.

O `'-03'` deu UTC+3. O `interval '-03:00'` acerta, e o nome também. Use o nome.

**Horário de verão hoje**

Não há no Brasil. O Decreto nº 9.772, de 25 de abril de 2019, diz no art. 1º: "Fica encerrada a hora de verão no território nacional". A base de fusos da IANA registrou "Brazil has canceled DST and will stay on standard time indefinitely": o Brasil cancelou o horário de verão e fica no horário padrão por tempo indeterminado. Para 2026/2027, o relatório do Ministério de Minas e Energia assinado em 31 de agosto de 2026 registra que os estudos do ONS não indicam implantar o horário de verão e dá a ação por concluída.

Esse é o estado em 2026-11-03. Não achamos decreto posterior, e isso é resultado de busca, não de consulta a um índice oficial. Reconfira antes de depender disso. Inferência: se a regra voltar, o nome do fuso acompanha quando a base de fusos do banco for atualizada, e o desconto fixo fica errado em silêncio.

**Uma rede, vários fusos**

O Brasil tem 16 identificadores de fuso na IANA, de -02 (Noronha) a -05 (Eirunepe e Rio_Branco), todos sem horário de verão. `America/Sao_Paulo` cobre GO, DF, MG, ES, RJ, SP, PR, SC e RS. Critério da mentoria: rede com loja fora dessas UFs precisa de fuso por loja. O laboratório usa um fuso só e não testa esse caso.

##### 8.5 O fuso também erra pelo tipo e pela sessão

"Mudei a coluna para `timestamptz`. Resolveu?"

**O que é**

`timestamptz` não guarda o fuso que você informou. E o cast (conversão de tipo) para `date` segue o `TimeZone` da sessão, a configuração de fuso da conexão.

**Como funciona na prática**

```sql
SET TIME ZONE 'UTC';
SELECT TIMESTAMPTZ '2026-10-21 00:30+00' AS instante, (TIMESTAMPTZ '2026-10-21 00:30+00')::date AS dia;
SET TIME ZONE 'America/Sao_Paulo';
SELECT TIMESTAMPTZ '2026-10-21 00:30+00' AS instante, (TIMESTAMPTZ '2026-10-21 00:30+00')::date AS dia;
```

```text
SET
        instante        |    dia     
------------------------+------------
 2026-10-21 00:30:00+00 | 2026-10-21
(1 row)

SET
        instante        |    dia     
------------------------+------------
 2026-10-20 21:30:00-03 | 2026-10-20
(1 row)
```

> Verificação: nível 3, 2026-11-03, Postgres 16.15, mesmo comando e mesma captura da seção 8.1.

Mesmo instante, dois dias, e a consulta não mudou. Por isso o `dia_local` da silver escreve o fuso na expressão. Conferimos em sessão UTC e em sessão `America/Sao_Paulo`, recalculando a expressão: para o atendimento 2, as duas deram `2026-10-20`.

> Verificação: nível 3, 2026-11-04, Postgres 16.15: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/70_fuso_por_sessao.sql`, saída em `lab/saidas/lab9_fuso_por_sessao.txt`.

**O equívoco comum**

Confiar em literal com deslocamento. `TIMESTAMP '2026-10-21 00:30:00-03'` sai `00:30`. A documentação diz "PostgreSQL will silently ignore any time zone indication": o tipo sem fuso ignora em silêncio qualquer indicação de fuso. Se a origem manda texto com deslocamento, esse cast joga a informação fora.

> Verificação: nível 3, 2026-11-04, Postgres 16.15: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/70_fuso_por_sessao.sql`, saída em `lab/saidas/lab9_fuso_por_sessao.txt`.

##### 8.6 Texto que não é data

"Uma data ruim derrubou a carga. Como acho a linha?"

**Como funciona na prática**

O `to_date` não pula a linha. Ele derruba a instrução inteira:

```sql
SELECT to_date('31/02/2026', 'DD/MM/YYYY') AS impossivel;
```

```text
psql:/sql/22_fuso.sql:43: ERROR:  date/time field value out of range: "31/02/2026"
```

> Verificação: nível 3, 2026-11-03, Postgres 16.15, mesmo comando e mesma captura da seção 8.1.

Sem `ON_ERROR_STOP`, o script segue para a instrução seguinte. A captura do Lab 2 mostra isso: o erro está lá, e o `psql` termina com código 0. Se ninguém lê a saída, a carga parece ter passado.

**Como separar antes do cast**

Teste o texto primeiro. `pg_input_is_valid` responde sem dar erro, e `pg_input_error_info` diz o motivo.

```sql
SET datestyle = 'ISO, DMY';
SELECT v AS emissao_texto,
       pg_input_is_valid(v, 'date') AS valida,
       CASE WHEN pg_input_is_valid(v, 'date') THEN v::date END AS dia
FROM (VALUES ('20/10/2026'), ('31/02/2026'), ('ontem')) AS t(v);
SELECT message, sql_error_code FROM pg_input_error_info('31/02/2026', 'date');
RESET datestyle;
```

```text
 emissao_texto | valida |    dia     
---------------+--------+------------
 20/10/2026    | t      | 2026-10-20
 31/02/2026    | f      | 
 ontem         | f      | 
(3 rows)

                     message                      | sql_error_code 
--------------------------------------------------+----------------
 date/time field value out of range: "31/02/2026" | 22008
(1 row)
```

> Verificação: nível 3, 2026-11-04, Postgres 16.15: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/71_texto_antes_do_cast.sql`,
> saída em `lab/saidas/lab9_fuso_por_sessao.txt`.

O teste roda com `DateStyle` em `'ISO, DMY'`, dia antes do mês, como o texto da origem. Na imagem do laboratório, o padrão da sessão é `ISO, MDY`. Confira o da sua sessão antes de confiar no resultado.

**Critério da mentoria**

A linha ruim não some e não vira data inventada. O `CASE` devolve nulo, e nulo sem contagem é falha escondida, como no capítulo 7. Mantenha o texto original ao lado da data e conte as linhas que falharam. O capítulo 13 transforma essa contagem em teste.

**Para levar**

Pergunte em que fuso a origem grava. Converta uma vez, na silver, pelo nome do fuso. Guarde instante, horário local e dia local, com o nome dizendo o que cada um é. Separe o texto ruim antes do cast e conte o que separou. No SQL Server a escrita muda, e o capítulo 17 mostra como.

Com texto, nulo, data e fuso tratados, a silver está pronta. Agora dá para montar o que junta: fato, dimensão e a estrela do capítulo 9.

#### 9. Fato, dimensão e esquema estrela

Seu BI lê uma planilha hoje, e você quer que ele leia o banco. A dúvida é o formato da entrega. Uma tabela só, com tudo? Quatro tabelas? Qual delas recebe o quê?

O capítulo 5 escreveu o grão. Agora vamos montar a estrela a partir dele, provar o resultado com a receita da rede de lojas e comparar a estrela com as duas alternativas que você vai ouvir no mercado.

##### 9.1 Como saber se uma coluna é fato ou dimensão?

Você abre uma planilha cheia de colunas. Qual é medição e qual é contexto?

**O que é**

Fato é a medição de um evento de negócio, quase sempre numérica. A tabela de fato corresponde a um evento físico observável, não às exigências de um relatório. Ela só aceita medidas coerentes com o grão declarado.

Dimensão é o contexto do evento: quem, o quê, onde, quando, por quê e como. Os atributos dela servem para filtrar e agrupar. Sempre que possível, a dimensão tem um único valor para cada linha da fato.

Medida é a coluna numérica da fato que se resume.

**Como funciona na prática**

Na rede de lojas, o evento é o item vendido. O grão da fato é um item de pedido. Agora passe cada coluna por uma pergunta: você resume ou filtra? A pergunta é critério da mentoria, um jeito de começar, não uma regra de autor.

| Coluna | O que você faz com ela | Onde mora |
|---|---|---|
| `valor_item`, `quantidade` | resume | `fct_vendas` |
| `nome` e `cidade` da loja | filtra e agrupa | `dim_loja` |
| `nome` e `categoria` do produto | filtra e agrupa | `dim_produto` |
| `mes`, `fim_de_semana` | filtra e agrupa | `dim_data` |

**O equívoco comum**

O equívoco é desenhar a fato a partir do relatório. "Receita por dia" é um relatório. O evento é o item vendido. Por isso `fct_vendas` guarda um item por linha, e `vendas_por_dia` é uma tabela lida da estrela, fora dela.

O grão também barra a medida errada. O valor total do pedido não cabe numa fato por item. Ele se repetiria em cada item do mesmo pedido, e a soma viria inflada.

##### 9.2 Já tenho o grão. Como monto a estrela?

**O que é**

Esquema estrela (star schema) é o modelo dimensional instanciado em banco relacional: tabelas de fato ligadas às dimensões por chave primária e estrangeira.

**Como funciona na prática**

Escreva uma frase de grão por tabela, antes de qualquer `SELECT`.

| Tabela | Uma linha é | Linhas no Lab 3 |
|---|---|---|
| `fct_vendas` | um item de pedido | 13 |
| `dim_produto` | um produto por período de preço, mais o membro desconhecido | 6 |
| `dim_loja` | uma loja | 3 |
| `dim_data` | um dia do calendário | 92 |

As frases entram como comentário no topo do SQL. Repare que não há ferramenta de transformação aqui: é SQL rodado à mão.

```sql
-- Gold star. Grain written before the SQL:
--   fct_vendas: one row per order item.
--   dim_produto: one row per product and price period (type 2), plus one row for the unknown member.
--   dim_loja: one row per store. dim_data: one row per calendar day.
DROP TABLE IF EXISTS gold.fct_vendas, gold.dim_produto, gold.dim_loja, gold.dim_data, gold.vendas_por_dia CASCADE;

CREATE TABLE gold.dim_data AS
SELECT d::date AS data_id,
       EXTRACT(year FROM d)::int AS ano,
       EXTRACT(month FROM d)::int AS mes,
       EXTRACT(isodow FROM d)::int AS dia_da_semana,
       EXTRACT(isodow FROM d) IN (6, 7) AS fim_de_semana
FROM generate_series(DATE '2026-10-01', DATE '2026-12-31', INTERVAL '1 day') AS d;

CREATE TABLE gold.dim_loja AS
SELECT md5(loja_id::text) AS loja_sk, loja_id, nome, cidade FROM silver.lojas;

CREATE TABLE gold.dim_produto AS
SELECT md5(v.produto_id::text || '|' || to_char(v.valido_de, 'YYYY-MM-DD')) AS produto_sk,
       v.produto_id, p.nome, p.categoria, p.custo, v.preco AS preco_tabela,
       v.valido_de, v.valido_ate
FROM silver.produtos_vigencia v
JOIN silver.produtos p USING (produto_id)
UNION ALL
-- A sale with no version points here: the revenue stays and a test counts it.
SELECT '-1', NULL, 'Desconhecido', 'desconhecido', NULL, NULL, NULL, NULL;

-- The day goes in the half-open interval: from valido_de, up to but not including valido_ate.
CREATE TABLE gold.fct_vendas AS
SELECT md5(i.pedido_id::text || '|' || i.item_seq::text) AS venda_sk,
       i.pedido_id, i.item_seq,
       l.loja_sk, COALESCE(dp.produto_sk, '-1') AS produto_sk, o.dia_local AS data_id,
       o.status,
       i.quantidade, i.preco_unitario, i.valor_item,
       dp.preco_tabela
FROM silver.itens i
JOIN silver.pedidos o USING (pedido_id)
JOIN gold.dim_loja l USING (loja_id)
LEFT JOIN gold.dim_produto dp
       ON dp.produto_id = i.produto_id
      AND o.dia_local >= dp.valido_de
      AND (dp.valido_ate IS NULL OR o.dia_local < dp.valido_ate);
```

> Verificação: nível 3. Trecho de `lab/sql/30_gold.sql`, sem mudança, executado em 2026-11-03, em Linux, em ambiente descartável, com a imagem `postgres:16.15-alpine`. Comando que provou: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/30_gold.sql`. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

Vamos ler o código em quatro pontos.

1. **A fato guarda a chave, não o contexto.** `fct_vendas` tem `loja_sk`, não o nome da loja. Quem quer o nome vai à dimensão. Ela também traz `status` e `preco_tabela`, que a seção 9.3 e o capítulo 11 usam.
2. **Duas chaves, dois papéis.** Chave natural (natural key) é o identificador que vem do sistema de origem, como `produto_id`. Chave substituta (surrogate key) é a chave própria da dimensão, sem significado de negócio, que identifica uma versão da linha, como `produto_sk`. O Kimball diz que a chave primária da dimensão não deve ser a natural. Ela se repete quando o histórico é guardado, e origens diferentes geram chaves incompatíveis.
3. **O `md5` é critério da mentoria.** O Kimball recomenda inteiro sem significado, em sequência a partir de 1, e isenta a dimensão de data dessa regra. Em `dim_data`, a chave é a própria data. Nas outras dimensões, o laboratório usa hash, o `md5` do código. O capítulo 12 mostra o motivo, o custo e quando ele não serve.
4. **A venda sem versão não some.** O `LEFT JOIN` com `COALESCE` manda essa venda para o membro desconhecido: a linha da dimensão, aqui com chave `'-1'`, que recebe o fato sem versão correspondente. A receita fica, e um teste conta esses casos. A vigência no `JOIN` é assunto dos capítulos 11 e 12.

**A prova: a estrela devolve a receita?**

A rede de lojas já tem número publicado: a receita da apostila de Orquestração, onde ela começou. Se a estrela não devolver esse número, o erro está na estrela. Vamos conferir, com a tabela diária lida da fato.

```sql
-- Same daily table of the orchestration lab, now read from the star.
CREATE TABLE gold.vendas_por_dia AS
SELECT data_id AS dia,
       count(DISTINCT pedido_id)::int AS pedidos,
       count(DISTINCT pedido_id) FILTER (WHERE status = 'pago')::int AS pedidos_pagos,
       COALESCE(sum(valor_item) FILTER (WHERE status = 'pago'), 0)::numeric(14, 2) AS receita_paga
FROM gold.fct_vendas
GROUP BY data_id;
```

```text
    dia     | pedidos | pedidos_pagos | receita_paga 
------------+---------+---------------+--------------
 2026-10-20 |       4 |             2 |       430.90
 2026-10-21 |       3 |             2 |       111.90
 2026-10-22 |       3 |             3 |       293.30
(3 rows)
```

> Verificação: nível 3. Trecho de `lab/sql/30_gold.sql` e saída de `lab/saidas/lab3_gold_estrela_e_fan_out.txt`, sem mudança, da mesma execução de 2026-11-03, com `postgres:16.15-alpine` e o comando do bloco anterior.

Os três dias dão 430,90, 111,90 e 293,30, total de 836,10. É a receita da apostila de Orquestração, agora lida da estrela.

**Como inspecionar**

Rode o Lab 3, descrito no capítulo 20. A mesma execução confere o grão.

```sql
SELECT count(*) AS linhas_fct, count(DISTINCT venda_sk) AS chaves_fct,
       (SELECT count(*) FROM silver.itens) AS itens_silver,
       (SELECT count(*) FROM gold.obt_vendas) AS linhas_obt,
       (SELECT sum(valor_item) FILTER (WHERE status = 'pago') FROM gold.obt_vendas) AS receita_obt
FROM gold.fct_vendas;
```

```text
 linhas_fct | chaves_fct | itens_silver | linhas_obt | receita_obt 
------------+------------+--------------+------------+-------------
         13 |         13 |           13 |         13 |      836.10
(1 row)
```

> Verificação: nível 3. Trecho de `lab/sql/30_gold.sql` e saída de `lab/saidas/lab3_gold_estrela_e_fan_out.txt`, sem mudança, da mesma execução de 2026-11-03, com `postgres:16.15-alpine` e o mesmo comando.

Leia assim: 13 itens na silver, 13 linhas na fato, 13 chaves distintas. Nenhum item se perdeu e nenhum duplicou. As duas últimas colunas voltam na seção 9.4.

A dimensão de produto tem 6 linhas porque o Lab 3 usa uma foto só de preço: 5 produtos e o membro. Com as fotos dos três dias, ela chega a 8 linhas: 7 versões e o membro. A receita continua em 836,10. O capítulo 15 devolve os mesmos números em dbt.

##### 9.3 Meu Power BI já funciona com a planilha. Por que mudar o formato?

**Como funciona na prática**

A documentação do Power BI responde pelo mecanismo. Cada visual gera uma consulta que filtra, agrupa e resume. Dimensões servem para filtrar e agrupar. Fatos servem para resumir. O lado "um" da relação é sempre dimensão, e o lado "muitos" é sempre fato.

A estrela entrega essas peças separadas. O BI hoje alimentado por planilha passa a ler quatro tabelas, com três relações.

| Relação | Lado "um" (dimensão) | Lado "muitos" (fato) |
|---|---|---|
| Loja | `dim_loja.loja_sk` | `fct_vendas.loja_sk` |
| Produto | `dim_produto.produto_sk` | `fct_vendas.produto_sk` |
| Data | `dim_data.data_id` | `fct_vendas.data_id` |

Um visual de receita por cidade agrupa por `cidade`, em `dim_loja`, e resume `valor_item`, em `fct_vendas`. Para chegar à receita paga, ele também filtra `status = 'pago'`, que está na fato.

A mesma documentação traz duas recomendações. Classifique cada tabela como dimensão ou fato, sem misturar: "Avoid mixing the two types together for a single table" (evite misturar os dois tipos numa tabela só). E carregue a fato sempre num grão consistente: "fact tables always load data at a consistent grain" (tabelas de fato sempre carregam num grão consistente).

Se a sua planilha traz na mesma linha o item vendido, a cidade da loja e o nome do produto, ela já mistura os dois tipos.

**A barreira que vem junto**

No Power BI, duplicata no lado "um" de uma relação faz a atualização inteira falhar: "the entire data refresh will fail" (a atualização inteira vai falhar). Parece castigo. É proteção: você vê o erro em vez de um número inflado.

Daí sai um cuidado, e isto é inferência: ligue a relação em `produto_sk`, não em `produto_id`. Com o histórico do capítulo 11, `produto_id` se repete, e a chave substituta continua única.

**O equívoco comum**

O equívoco é achar que o Power BI avisa de toda duplicata. A checagem só existe na coluna do lado "um". Por isso, e também é inferência, uma tabela já juntada no SQL chega inflada sem relação nenhuma para barrar. O número sai errado, sem erro nenhum.

**O limite do que mostramos**

O laboratório roda em Postgres, em Linux, e não abre o Power BI. A prova deste capítulo é do SQL. O comportamento do Power BI vem da documentação da Microsoft, não de execução nossa. Antes de trocar a fonte do seu relatório, confira num modelo de teste.

##### 9.4 Estrela, tabela larga ou one big table?

"O guia do dbt recomenda tabela larga. A Microsoft recomenda estrela. Quem está certo?" Vamos separar o que cada fonte diz, porque elas partem de cenários diferentes.

**O que cada fonte diz**

A Microsoft fala do Power BI, pelo mecanismo da seção anterior.

O dbt chama de mart a tabela que serve de fonte da verdade de um conceito. O guia de marts recomenda tabela larga e desnormalizada ("Wide and denormalized"). O argumento é que, no armazém de dados moderno, armazenamento é barato e processamento é caro. O próprio guia abre exceção: com camada semântica, a camada das métricas, o mart deve ficar o mais normalizado possível.

O vocabulário não é uniforme nem dentro do dbt. A página de terminologia chama o mart de "relatively normalized" (relativamente normalizado). Ela descreve a camada semântica como "denormalization engine" (motor de desnormalização).

A mesma página chama de one big table (uma tabela só, grande) o sistema mais desnormalizado: todas as colunas de interesse de um conceito numa tabela só, para o analista só precisar de um `select`. O termo não tem autor de referência. Tratamos como uso de mercado.

**O que o benchmark mede, e o que não mede**

O benchmark (teste comparativo de desempenho) da Fivetran, de Michael Kaminsky, publicado em 2022-08-16, testou Redshift, Snowflake e BigQuery com consultas de estilo BI. Concluiu melhora de 25% a 50% com a tabela desnormalizada. No Snowflake, o resultado foi misto, com a estrela mais rápida em algumas consultas simples. No Redshift, a tabela materializada triplicou o disco usado.

Ele não mediu Postgres, SQL Server nem Power BI. É fonte de fornecedor. Não generalize para banco com armazenamento em linha.

**A comparação**

As linhas de custo e de quando considerar são critério da mentoria, salvo onde a célula cita a fonte.

| Critério | Estrela | Tabela larga | One big table |
|---|---|---|---|
| O que é | Fato ligada às dimensões por chave | Tabela final desnormalizada, com o contexto na mesma linha | O extremo: todas as colunas de interesse de um conceito numa tabela só |
| Quem recomenda | Microsoft, para o Power BI. A definição é do Kimball | Guia de marts do dbt, salvo com camada semântica | Sem autor de referência: uso de mercado |
| Argumento | Cada visual filtra, agrupa e resume | Armazenamento barato, processamento caro | O analista só precisa de um `select` |
| Custo | Mais tabelas e relações para manter | Junta os dois tipos que a documentação do Power BI pede para separar | O mesmo da larga. Materializada, ocupa disco: o triplo, no Redshift do benchmark |
| Duplicata no BI | A atualização falha no lado "um" | Sem relação para barrar (inferência) | Sem relação para barrar (inferência) |
| Desempenho | Sem medição nossa | Benchmark de fornecedor, em três armazéns, sem Postgres, SQL Server nem Power BI | O mesmo benchmark, com a mesma ressalva |
| No laboratório | `fct_vendas` e três dimensões: 836,10 | Não construímos | View sobre a estrela: 836,10 |
| Quando considerar | Fonte de verdade da gold, e consumidor Power BI | Consumidor em SQL, sem camada semântica, com medição no seu banco | Quem quer um `select` só, como view sobre a estrela |

**Como fica no laboratório**

```sql
-- One big table: a consumption view over the star, not a second source of truth.
CREATE VIEW gold.obt_vendas AS
SELECT f.venda_sk, f.pedido_id, f.item_seq, f.data_id, d.mes, d.fim_de_semana,
       l.nome AS loja, l.cidade, p.nome AS produto, p.categoria, f.status,
       f.quantidade, f.preco_unitario, f.valor_item, f.preco_tabela
FROM gold.fct_vendas f
JOIN gold.dim_data d USING (data_id)
JOIN gold.dim_loja l USING (loja_sk)
LEFT JOIN gold.dim_produto p USING (produto_sk);
```

> Verificação: nível 3. Trecho de `lab/sql/30_gold.sql`, sem mudança, da mesma execução de 2026-11-03, com `postgres:16.15-alpine` e o comando da seção 9.2. A saída de 13 linhas e 836,10 está naquela seção e em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

A view não guarda dado e roda a cada uso. Então ela oferece conveniência, não velocidade. Em compensação, não tem regra própria: só lê a estrela. Por isso devolve as mesmas 13 linhas e os mesmos 836,10. É camada de consumo, não segunda fonte de verdade.

**Como decidir (critério da mentoria)**

1. Mantenha a estrela como fonte de verdade da gold.
2. Se o consumidor é o Power BI, entregue a estrela. A one big table junta os dois tipos, e a documentação pede o contrário.
3. Se o consumidor quer um `select` só, entregue a view sobre a estrela.
4. Materialize só com lentidão medida no seu banco. O guia do dbt lembra que materializar o mart como tabela evita recalcular cadeias inteiras de modelos a cada atualização de painel. O capítulo 14 trata dessa escolha.

A estrela só devolve esses números enquanto cada `JOIN` respeita o grão. No capítulo 10, vamos ver o fan-out (multiplicação de linhas): um produto com dois fornecedores quase dobra a receita do dia 20, sem nenhum erro de sintaxe.

#### 10. Fan-out: quando o JOIN dobra o número

A consulta rodou. Não deu erro. O número veio alto demais. Este capítulo é para esse momento: reconhecer o JOIN no grão errado, medir e corrigir sem `DISTINCT`. Aqui, decidir o que uma linha significa vale para os dois lados do JOIN.

##### 10.1 O JOIN certo que dá número errado

"Se o SQL estivesse errado, o banco não avisava?"

**O que é**

Não avisa, porque para o banco o SQL está certo. A documentação do Postgres descreve o JOIN assim: para cada linha da primeira tabela, o resultado tem uma linha para cada linha da segunda que atende à condição. Se a chave se repete na segunda, a linha se repete no resultado.

Fan-out (abrir em leque, em tradução livre) é o nome que o mercado usa para isso, sem definição nas fontes desta apostila: o JOIN que multiplica linhas porque uma das tabelas tem mais de uma linha por chave. O que tem fonte é uma regra vizinha, e a ligação é leitura da mentoria: o Kimball pede que a dimensão tenha, sempre que possível, um único valor para cada linha da fato.

**Como funciona na prática**

Vamos à menor prova. Três itens de 50,00, 30,00 e 50,00 somam 130,00. Os dois de 50,00 são de um produto com dois fornecedores. Junte os itens com a tabela de fornecedores: 5 linhas e 230,00. Nenhum erro.

> Verificação: nível 3, 2026-11-04, Postgres 16.15, tabelas temporárias com esses dados sintéticos: `docker compose exec -T postgres psql -U dw -d dw -X -v ON_ERROR_STOP=1 -q -f /sql/77_provas_curtas_do_join.sql`, saída em `lab/saidas/lab9_provas_curtas_do_join.txt`. A consulta: `SELECT count(*) AS linhas, sum(i.valor) AS receita FROM itens i JOIN produto_fornecedor pf USING (produto_id);`.

##### 10.2 A receita do dia 20

"Como isso aparece num número que a diretoria lê?"

**Como funciona na prática**

No Lab 3, um produto tem dois fornecedores. Rode as duas consultas. A primeira fica no grão do item. A segunda junta a tabela de fornecedores.

```sql
SELECT sum(valor_item) FILTER (WHERE status = 'pago') AS receita_paga_dia_20
FROM gold.fct_vendas WHERE data_id = '2026-10-20';

SELECT count(*) AS linhas,
       sum(f.valor_item) FILTER (WHERE f.status = 'pago') AS receita_dobrada
FROM gold.fct_vendas f
JOIN gold.dim_produto p USING (produto_sk)
JOIN bronze.produto_fornecedor pf USING (produto_id)
WHERE f.data_id = '2026-10-20';
```

```text
 receita_paga_dia_20 
---------------------
              430.90
(1 row)
```

```text
 linhas | receita_dobrada 
--------+-----------------
      9 |          850.90
(1 row)
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03: `docker compose exec -T postgres psql -U dw -d dw -f /sql/31_fan_out.sql`. Saída copiada de `lab/saidas/lab3_gold_estrela_e_fan_out.txt`. As 6 linhas e os valores por item, abaixo, estão em `lab/saidas/lab9_fatos_da_carga.txt` (2026-11-04), com a mesma consulta: `SELECT f.pedido_id, f.item_seq, f.data_id, f.status, f.valor_item, p.produto_id FROM gold.fct_vendas f JOIN gold.dim_produto p USING (produto_sk) ORDER BY 3, 1, 2;`.

Vamos ver por que quase dobrou. O dia 20 tem 6 linhas na fato, uma por item de pedido. O produto de dois fornecedores está em 3 delas. Cada uma vira duas, e 6 linhas viram 9. As 9 contam todos os status; a receita soma só o pago. Dois desses 3 itens estão pagos, de 120,00 e 300,00. São 420,00 a mais, e 430,90 vira 850,90. Só os 10,90 de outro produto escapam. Fornecedor, neste conjunto de dados, não tem valor único por produto.

**O equívoco comum**

"O Power BI não me avisaria?" Às vezes, e só na relação. A documentação da Microsoft, vista na seção 9.3, diz que duplicata no lado "um" faz a atualização inteira falhar. Inferência: uma tabela já juntada no SQL chega inflada, sem relação nenhuma para barrar. Não rodamos isso no Power BI.

##### 10.3 Dois lados "muitos": itens e pagamentos

"Preciso dos itens e dos pagamentos na mesma consulta. E agora?"

**Como funciona na prática**

Um pedido tem vários itens e pode ter várias parcelas. Nenhum dos dois lados tem uma linha por pedido. Junte direto e veja:

```sql
SELECT f.pedido_id, count(*) AS linhas,
       sum(f.valor_item) AS soma_itens,
       sum(pg.valor) AS soma_pagamentos
FROM gold.fct_vendas f
JOIN bronze.pagamentos pg USING (pedido_id)
WHERE f.data_id = '2026-10-20' AND f.status = 'pago'
GROUP BY 1 ORDER BY 1;
```

```text
 pedido_id | linhas | soma_itens | soma_pagamentos 
-----------+--------+------------+-----------------
       101 |      1 |     120.00 |          120.00
       104 |      4 |     621.80 |          621.80
(2 rows)
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03, mesmo comando. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

O pedido 104 tem 2 itens e 2 parcelas. São 2 vezes 2, 4 linhas. O certo é 310,90 em cada lado, e os dois saem 621,80. Repare: dobraram juntos e seguem iguais. Comparar um total com o outro não acusa nada aqui.

**O equívoco comum**

A primeira reação é `DISTINCT`. Mas `SELECT DISTINCT` só remove linhas idênticas, como o capítulo 6 mostrou. Se a consulta trouxer a coluna da outra tabela, as cópias do fan-out não são idênticas e o `DISTINCT` não as remove. Tire essa coluna e o risco troca de lado: na prova curta de `lab/sql/77_provas_curtas_do_join.sql` (nível 3, 2026-11-04, saída em `lab/saidas/lab9_provas_curtas_do_join.txt`), `DISTINCT produto_id, valor` juntou 3 itens reais numa linha.

A segunda reação é `SUM(DISTINCT)`. Confira:

```sql
SELECT sum(f.valor_item) AS receita_com_join,
       sum(DISTINCT f.valor_item) AS receita_com_sum_distinct
FROM gold.fct_vendas f
JOIN bronze.pagamentos pg USING (pedido_id)
WHERE f.status = 'pago';
```

```text
 receita_com_join | receita_com_sum_distinct 
------------------+--------------------------
          1347.00 |                   716.10
(1 row)
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03, mesmo comando. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

O certo, nos três dias, é 836,10. O `SUM(DISTINCT)` dá 716,10, ou seja, 120,00 a menos. Dois itens legítimos, de pedidos diferentes, valem 120,00 cada, e ele conta esse valor uma vez só. Você trocou um erro para cima por um erro para baixo.

**Como corrigir**

Leve cada lado ao grão comum antes do JOIN. Aqui, o pedido.

```sql
WITH itens AS (
    SELECT pedido_id, sum(valor_item) AS total_itens FROM gold.fct_vendas WHERE status = 'pago' GROUP BY 1
), pagos AS (
    SELECT pedido_id, sum(valor) AS total_pago FROM bronze.pagamentos GROUP BY 1
)
SELECT sum(total_itens) AS receita, sum(total_pago) AS pago, sum(total_itens) - sum(total_pago) AS diferenca
FROM itens JOIN pagos USING (pedido_id);
```

```text
 receita |  pago  | diferenca 
---------+--------+-----------
  836.10 | 836.10 |      0.00
(1 row)
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03, mesmo comando. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

Com uma linha por pedido de cada lado, o JOIN não tem o que multiplicar. O Kimball diz o mesmo para fatos: o BI nunca deve juntar duas fatos pelas chaves estrangeiras. A saída dele é o drilling across (atravessar as fatos, em tradução livre): respostas separadas, juntadas pelos atributos comuns.

Leia o 0,00 com cuidado. Esse JOIN só guarda pedido presente nos dois lados. Um pedido pago sem pagamento sai das duas somas, e a diferença segue 0,00. Numa prova curta, com itens de 100,00, 50,00 e 30,00 e pagamento só dos dois primeiros, o `JOIN` dá 150,00, 150,00 e 0,00. O `LEFT JOIN` dá 180,00, 150,00 e 30,00, com 1 pedido sem pagamento.

> Verificação: nível 3, 2026-11-04, Postgres 16.15: `docker compose exec -T postgres psql -U dw -d dw -X -v ON_ERROR_STOP=1 -q -f /sql/77_provas_curtas_do_join.sql`, saída em `lab/saidas/lab9_provas_curtas_do_join.txt`.

E o fornecedor? O princípio é o mesmo: leve a tabela ao grão do produto antes de juntar. Critério da mentoria: se o relatório não usa fornecedor, não junte. Se usa, decida com o dono do número: contar fornecedores por produto ou eleger um principal. O laboratório não executa esse caso.

##### 10.4 Medir antes de publicar

"Como descubro isso antes de a diretoria reclamar?"

**Como inspecionar**

Pergunte à tabela se a chave se repete. O teste é `GROUP BY chave HAVING count(*) > 1`, a mesma prova do grão da seção 5.5. No Lab 3, ele olha o grão do item na fato e no JOIN de itens com fornecedores:

```sql
SELECT 'fct_vendas' AS tabela, count(*) AS chaves_repetidas FROM (
    SELECT pedido_id, item_seq FROM gold.fct_vendas GROUP BY 1, 2 HAVING count(*) > 1) x
UNION ALL
SELECT 'itens com fornecedor', count(*) FROM (
    SELECT i.pedido_id, i.item_seq FROM silver.itens i
    JOIN bronze.produto_fornecedor pf USING (produto_id) GROUP BY 1, 2 HAVING count(*) > 1) x;
```

```text
        tabela        | chaves_repetidas 
----------------------+------------------
 fct_vendas           |                0
 itens com fornecedor |                5
(2 rows)
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03, mesmo comando. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

A subconsulta devolve cada chave repetida, e a externa conta. A fato tem 0: o grão do item está de pé. Com fornecedores, 5 itens se repetem nos três dias, os 3 do dia 20 e mais 2.

Critério da mentoria, em três passos:

1. Escreva o grão do resultado antes do SQL: "uma linha é um item de pedido".
2. Rode o teste na tabela que deveria ter uma linha por chave, pela chave do JOIN, e depois no resultado, pela chave do grão.
3. Compare `count(*)` e a soma antes e depois. Se o JOIN não multiplicou nem descartou linha, nenhum dos dois muda. Mudou? Descubra qual dos dois aconteceu.

O capítulo 13 transforma esses passos em teste de dado.

##### 10.5 Isso só acontece em relatório?

"Fan-out é problema de analista ou pode derrubar sistema?"

Um caso público ajuda a pensar. No postmortem de 2025-11-18, a Cloudflare conta que uma consulta de metadados filtrava só pela tabela, sem o banco. Depois de uma mudança de permissão, ela passou a devolver colunas duplicadas. O arquivo gerado dobrou de tamanho e derrubou o proxy. A remediação inclui tratar arquivo gerado internamente como entrada de usuário.

A leitura como fan-out é da mentoria, não da Cloudflare: a consulta supunha um grão que nada garantia.

Leitura complementar, no site da mentoria: [Text-to-SQL: o SQL certo e o número errado](https://carreiradados.com.br/sql-certo-numero-errado/).

Até aqui, chave repetida no JOIN virou número errado. No próximo capítulo, o mesmo produto ganha mais de uma linha de propósito, uma por preço, e é o grão escrito que separa histórico de fan-out.

#### 11. Histórico: o preço que o UPDATE apaga

"O sistema troca o preço toda noite e não guarda o anterior. Como eu respondo qual era o preço no dia da venda?" A pergunta veio de um gerente de TI, numa sessão de mentoria. Ela vale para qualquer sistema que grava por cima.

Aqui, decidir o que uma linha significa é escolher: uma linha é um produto, ou um produto num período de preço? Este capítulo dá um caminho para decidir e mostra como consultar a versão da data certa.

##### 11.1 O que sobra depois do UPDATE

"Não dá para pedir o preço de ontem ao sistema?" Se ele grava por cima, não dá. Vamos ver isso acontecer.

**Como funciona na prática**

Na segunda noite do Lab 4, a origem roda isto:

```sql
-- Second night: the job touches every row and two prices are overwritten in place.
UPDATE produtos SET atualizado_em = '2026-10-22 03:00';
UPDATE produtos SET preco = 20.00 WHERE id = 40;
UPDATE produtos SET preco = 17.00 WHERE id = 30;
```

Depois, perguntamos pelo caderno vendido no pedido 102, do dia 20:

```sql
SELECT i.pedido_id, i.preco_unitario, p.preco AS preco_na_origem_hoje
FROM replica.itens_pedido i JOIN replica.produtos p ON p.id = i.produto_id
WHERE i.pedido_id = 102 AND i.produto_id = 40;
```

```text
 pedido_id | preco_unitario | preco_na_origem_hoje
-----------+----------------+----------------------
       102 |          20.50 |                20.00
(1 row)
```

A venda foi a 20,50. Dois dias depois, a origem só mostra 20,00. Nenhum erro, nenhum aviso. O valor só sobrevive porque o item do pedido guardou o próprio preço.

**O equívoco comum**

Medir a mudança pela data de alteração. O primeiro `UPDATE` tocou as 5 linhas, e o preço mudou em 2. Na noite anterior, a rotina tocou as 5 e não mudou preço nenhum. Guarde esse detalhe: ele volta na árvore do preço, e o capítulo 15 mostra o que ele faz com o snapshot do dbt.

> Verificação: nível 3. `docker compose exec -T postgres psql -U erp -d erp -v ON_ERROR_STOP=1 -f /sql/erp_noite_22.sql` e `docker compose exec -T postgres psql -U dw -d dw -f /sql/40_preco_update_apaga.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Saída em `lab/saidas/lab4_preco_update_e_scd2.txt`.

##### 11.2 Tipo 1 e tipo 2: quadro branco e caderno

"Qual é a diferença entre esses tipos de que todo mundo fala?" Dimensão de mudança lenta (SCD, slowly changing dimension) é a técnica para tratar o atributo que muda. Dois tipos cobrem a nossa decisão. Vigência é o período em que uma versão vale.

**O que é**

- **Tipo 1** sobrescreve o valor antigo e destrói o histórico. Agregados e cubos afetados precisam ser recalculados.
- **Tipo 2** cria uma linha nova na dimensão a cada mudança, com chave substituta nova. Pede no mínimo três colunas: início de vigência, fim de vigência e indicador de linha vigente.

O tipo 1 é um quadro branco: você apaga e escreve por cima. Ele sempre mostra o valor de hoje, e só o de hoje. O tipo 2 é um caderno: você escreve na linha de baixo, com data, e pode voltar a página. Nenhum dos dois é errado por si só. Muita coisa pede só o quadro branco.

No laboratório, a vigência tem início e fim. A terceira coluna não existe: `valido_ate` nulo faz o papel do indicador. A chave substituta fica para o capítulo 12.

**O equívoco comum**

"Eu não uso SCD." Usa, sim. Uma atualização não incremental de uma tabela de dimensão no Power BI produz o efeito de um tipo 1. Quem atualiza a dimensão do BI assim toda noite já faz tipo 1 sem saber.

**O BI resolve?**

Não, quando a origem não guarda versões. A Microsoft diz que, nesse caso, é preciso um sistema intermediário, como um armazém de dados (data warehouse), para detectar e guardar as mudanças. A fato busca a chave da versão vigente na data do fato. O modelo semântico do Power BI usa Power Query e não consegue produzir essa carga, mas pode carregar uma dimensão tipo 2 já pronta. A mesma página avisa que transformar no Power Query pode ser difícil com grande volume ou com SCD, e recomenda desenvolver antes um armazém com carga periódica.

Isso é o que a documentação diz. Nada aqui rodou em Power Query. Critério da mentoria: o histórico mora antes do BI, em SQL, no banco.

##### 11.3 A árvore do preço

"Então preciso de tipo 2 em tudo?" Não. Vamos decidir por perguntas, nesta ordem. A árvore é critério da mentoria: nenhuma documentação a escreve assim. Os fatos sobre cada técnica têm fonte na seção Fontes verificadas, no fim da apostila.

**As cinco perguntas**

1. **A venda já registra o preço praticado?** Se sim, leve esse preço para a fato, e a receita está salva. Siga só se alguém pede o preço de tabela do dia, por exemplo para medir desconto. Ninguém pede? Pare: tipo 1 na dimensão serve. Se a venda não registra o preço, siga: a versão virou necessária até para a receita.
2. **A origem já guarda versão?** Se sim, leia de lá, sem copiar o histórico. Se não, alguém precisa guardar. Siga.
3. **Quanto muda de fato?** Meça no valor, não na data de alteração. Se muda pouco, o tipo 2 economiza linhas. Se tudo muda toda noite, a aritmética é simples: o tipo 2 tem o volume da foto. Para atributo que muda muito, a Microsoft recomenda guardar o valor como medida na fato.
4. **Precisa do valor em qualquer instante, ou o do fechamento serve?** Se o fechamento do dia serve, a foto diária resolve. Se precisa de qualquer instante, a foto não alcança. Sobra a tabela temporal na origem ou a captura de mudanças (change data capture, CDC), que é assunto de ingestão.
5. **Dá para refazer se errar?** Com a foto crua guardada, a vigência se refaz. Sem ela, o tipo 2 é o único registro da história, e pode não se reconstruir. Nesse caso, proteja essa tabela como dado de origem.

**As saídas, com custo e risco**

Custo, risco e quando escolher também são critério da mentoria.

| Saída | O que guarda | Custo | Risco | Quando escolher |
|---|---|---|---|---|
| Nada (tipo 1) | Só o valor de hoje | Nenhum | O passado some, e agregados afetados pedem recálculo | Ninguém pergunta pelo valor antigo |
| Preço na fato de venda | O preço praticado, por item | Uma coluna na fato | Só conhece o que foi vendido. O preço de tabela segue perdido | A venda registra o preço e a pergunta é receita |
| Foto diária por produto e dia | O estado de cada dia | Uma linha por produto, por dia | Não vê o que mudou e voltou. A foto que falhou não volta | O fechamento serve e você quer poder refazer |
| Tipo 2 | Uma linha por período de preço | Lógica de vigência, chave substituta e busca por data | Intervalo errado duplica venda. Pode não se reconstruir | Muda pouco e a consulta pede a versão por data |
| Tabela temporal (temporal table) no SQL Server | Uma linha de histórico por modificação | Mexer na tabela que recebe o `UPDATE` (inferência) | Grava mesmo sem mudança de valor. Vigência em UTC | Precisa de qualquer instante e quem cuida do banco aceita |

Nas páginas que conferimos, a tabela temporal aparece em todas as edições do SQL Server, inclusive Express. Ela não aceita `TRUNCATE` com versionamento ligado. Só que ela grava uma linha a cada modificação. Com a rotina do nosso laboratório, que toca todas as linhas toda noite, o histórico cresceria sem preço nenhum mudar (inferência). Essa saída fica em nível 1: a mentoria não a testou. O capítulo 17 volta a ela.

**A árvore na rede de lojas**

Vamos percorrer. A venda registra `preco_unitario`, então a receita está salva. Só que queremos o preço de tabela, para medir desconto. A origem não guarda versão. Em três dias, 5 produtos, dois preços mudaram uma vez. O fechamento do dia serve. E queremos poder refazer.

A saída é uma combinação: foto diária crua, tipo 2 derivado dela, e o preço praticado na fato. O resultado aparece aqui:

```text
 pedido_id | item_seq |  data_id   | produto_id | preco_unitario | preco_tabela | desconto
-----------+----------+------------+------------+----------------+--------------+----------
       102 |        2 | 2026-10-20 |         40 |          20.50 |        20.50 |     0.00
       103 |        1 | 2026-10-20 |         30 |          15.00 |        15.00 |     0.00
       104 |        2 | 2026-10-20 |         30 |          10.90 |        15.00 |    -4.10
       107 |        1 | 2026-10-21 |         30 |          15.00 |        15.00 |     0.00
       108 |        2 | 2026-10-22 |         40 |          20.00 |        20.00 |     0.00
(5 rows)
```

O item do pedido 104 saiu 4,10 abaixo de um preço de tabela que a origem não mostra mais. Se foi desconto, o dado não diz: não há coluna de desconto nem de promoção, e o capítulo 12 volta a isso. A diferença só aparece porque alguém guardou a versão.

> Verificação: nível 3. `docker compose exec -T postgres psql -U dw -d dw -f /sql/40_preco_update_apaga.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Saída em `lab/saidas/lab4_preco_update_e_scd2.txt`.

##### 11.4 Foto crua na bronze, vigência na silver

"Em que camada isso mora?" Nenhuma fonte diz. Critério da mentoria: a foto fica crua na bronze, e a silver monta a vigência. A foto é o que foi observado. A vigência é uma regra sobre isso, e regra se refaz.

**Como funciona na prática**

Uma foto é cópia agendada do estado da tabela num dia:

```sql
-- Daily photo of the product table, raw. Run with: psql -v dia=2026-10-20 -f ...
DELETE FROM bronze.produtos_foto WHERE _dia_referencia = :'dia'::date;
INSERT INTO bronze.produtos_foto SELECT *, :'dia'::date FROM replica.produtos;
```

O `DELETE` antes do `INSERT` deixa rodar de novo o mesmo dia sem dobrar a foto. A silver lê as fotos e fica com uma linha por período de preço:

```sql
-- Type 2 history derived from the photos: one row per price period, half-open interval.
CREATE TABLE silver.produtos_vigencia AS
WITH fotos AS (
    SELECT id AS produto_id, preco, _dia_referencia AS dia,
           lag(preco) OVER (PARTITION BY id ORDER BY _dia_referencia) AS preco_anterior,
           row_number() OVER (PARTITION BY id ORDER BY _dia_referencia) AS ordem
    FROM bronze.produtos_foto
), mudancas AS (
    SELECT produto_id, preco, dia AS valido_de
    FROM fotos
    WHERE ordem = 1 OR preco IS DISTINCT FROM preco_anterior
)
SELECT produto_id, preco, valido_de,
       lead(valido_de) OVER (PARTITION BY produto_id ORDER BY valido_de) AS valido_ate
FROM mudancas;
```

O passo a passo:

1. `lag` traz o preço da foto anterior do mesmo produto.
2. O `WHERE` fica com a primeira foto e com as fotos em que o preço mudou.
3. `lead` usa o início da versão seguinte como fim desta. O fim de uma é o início da outra.

```text
 produto_id | preco | valido_de  | valido_ate
------------+-------+------------+------------
         10 | 60.00 | 2026-10-20 |
         20 | 33.30 | 2026-10-20 |
         30 | 15.00 | 2026-10-20 | 2026-10-22
         30 | 17.00 | 2026-10-22 |
         40 | 20.50 | 2026-10-20 | 2026-10-22
         40 | 20.00 | 2026-10-22 |
         50 | 12.00 | 2026-10-20 |
(7 rows)

 linhas_nas_fotos | linhas_no_tipo_2
------------------+------------------
               15 |                7
(1 row)
```

As fotos guardam 15 linhas: 5 produtos em 3 dias. O tipo 2 guarda 7: os 5 produtos e as 2 trocas. Se os 5 mudassem em cada foto, o tipo 2 também teria 15. A pergunta 3 da árvore é essa conta.

Tudo isso é SQL à mão, e é um começo válido. Você não precisa de ferramenta para ter histórico. Precisa de agenda.

> Verificação: nível 3. Foto: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -v dia=2026-10-21 -f /sql/11_bronze_foto_precos.sql`, repetido com o dia 22; a do dia 20 vem do Lab 1. Vigência: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/20_silver.sql`. Consulta: `docker compose exec -T postgres psql -U dw -d dw -f /sql/40_preco_update_apaga.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Saída em `lab/saidas/lab4_preco_update_e_scd2.txt`.

**Por que guardar a foto, se o tipo 2 é menor?**

Porque o tipo 2 pode não se reconstruir. A Microsoft manda nunca truncar e recarregar uma dimensão com chave substituta gerada automaticamente, porque isso invalida as fatos. E avisa que, com tipo 2, pode não ser possível regenerar as versões históricas.

A foto é o seguro. No Lab 5, o snapshot do dbt foi apagado e refeito dia a dia, com as fotos dos dias 20, 21 e 22. Deu as mesmas 7 linhas.

> Verificação: nível 3. `docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-20"}'`, repetido para os dias 21 e 22. dbt-core 1.12.6, dbt-postgres 1.11.0, Postgres 16.15, executado em 2026-11-03. Saída em `lab/saidas/lab5_projeto_dbt.txt`.

**A última foto de cada produto**

`silver.produtos` usa a última foto de cada produto, não a última foto geral. O motivo: produto que sai da última foto não pode perder as versões na dimensão. A Microsoft recomenda não sincronizar exclusão com a dimensão, salvo membro criado por engano e sem fato relacionada.

Nos dados do laboratório, os 5 produtos estão nas 3 fotos, e essa regra não muda nenhum número. O efeito só aparece numa simulação: uma consulta só de leitura tira o produto 50 de uma foto do dia 23. Pela última foto geral, a dimensão ficaria com 6 versões. Por produto, um join de conferência com a mesma regra dá 7, igual à vigência.

> Verificação: nível 3. `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/41_produto_fora_da_ultima_foto.sql`. Postgres 16.15, executado em 2026-11-03. Saída em `lab/saidas/produto_fora_da_ultima_foto.txt`.

##### 11.5 A versão da data certa: intervalo meio aberto

"Tenho as versões. Como pego a do dia da venda sem duplicar?"

**O equívoco comum**

Escrever com `BETWEEN`. Ele usa intervalo fechado: inclui as duas pontas. Na vigência, o fim de uma versão é o início da seguinte. O dia da troca cai nas duas.

```sql
SELECT i.pedido_id, i.item_seq, o.dia_local, count(*) AS versoes_casadas, sum(i.valor_item) AS valor_somado
FROM silver.itens i JOIN silver.pedidos o USING (pedido_id)
JOIN silver.produtos_vigencia v
  ON v.produto_id = i.produto_id
 AND o.dia_local BETWEEN v.valido_de AND COALESCE(v.valido_ate, DATE '9999-12-31')
GROUP BY 1, 2, 3 HAVING count(*) > 1 ORDER BY 1, 2;
```

```text
 pedido_id | item_seq | dia_local  | versoes_casadas | valor_somado
-----------+----------+------------+-----------------+--------------
       108 |        2 | 2026-10-22 |               2 |       160.00
(1 row)
```

O item vale 80,00: 4 cadernos a 20,00. O `BETWEEN` soma 160,00. É o fan-out do capítulo 10 com outra roupa, e também sem erro de sintaxe.

Com timestamp, piora: o evento da meia-noite conta em dois dias. Numa prova curta, 3 eventos sintéticos viraram 2 + 2 com `BETWEEN` e 1 + 2 com `>=` e `<`. A wiki do projeto Postgres tem uma seção só para isso: "Don't use BETWEEN (especially with timestamps)".

**Como funciona na prática**

Intervalo meio aberto (half-open) vale do início, inclusive, até o fim, exclusive: `>=` e `<`. Trecho da fato do laboratório:

```sql
LEFT JOIN gold.dim_produto dp
       ON dp.produto_id = i.produto_id
      AND o.dia_local >= dp.valido_de
      AND (dp.valido_ate IS NULL OR o.dia_local < dp.valido_ate);
```

No dia 22, a versão que termina em 22 não casa, e a que começa em 22 casa. Com `valido_ate` nulo, a versão aberta segue valendo.

No estado do Lab 4, as formas se comparam assim, sobre os 13 itens reais:

| Forma | Linhas | Receita paga | Leitura |
|---|---|---|---|
| `>=` e `<`, com fim nulo | 13 | 836,10 | A do laboratório, igual ao Lab 3 |
| `BETWEEN` com fim em 9999-12-31 | 14 | 916,10 | Dobra a venda do dia da troca: 80,00 a mais |
| `BETWEEN` com fim menos 1 dia, sobre `date` | 13 | 836,10 | Funciona, enquanto a coluna for `date` |
| `BETWEEN` com fim menos 1 dia, sobre `timestamp` | 12 | 836,10 | Perde o item 1 do pedido 107. Está pendente, e a receita paga não denuncia |
| `daterange` com `'[)'` | 13 | 836,10 | O mesmo intervalo, como tipo do Postgres |

> Verificação: nível 3, 2026-11-04, Postgres 16.15: `docker compose exec -T postgres psql -U dw -d dw -X -v ON_ERROR_STOP=1 -q -f /sql/72_ligacao_com_a_versao.sql`, com o estado do Lab 4. A tabela e a contagem dos 3 eventos saem de `lab/saidas/lab9_ligacao_com_a_versao.txt`.

**Como inspecionar**

Rode o seu join de vigência com `GROUP BY` na chave do item e `HAVING count(*) > 1`, como na consulta acima. Zero linhas: cada venda achou uma versão só. O capítulo 13 transforma esse tipo de consulta em teste de dado.

**O que a vigência não sabe**

Venda anterior à primeira foto fica sem preço de tabela:

```text
 produto_id |    dia     | preco_tabela
------------+------------+--------------
         10 | 2026-10-19 |
(1 row)
```

O preço daquele dia não existe em lugar nenhum. O capítulo 12 decide o que fazer com essa venda.

> Verificação: nível 3. Consultas do pedido 108 e da venda anterior à primeira foto: `docker compose exec -T postgres psql -U dw -d dw -f /sql/40_preco_update_apaga.sql`. Trecho da fato: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/30_gold.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Saída em `lab/saidas/lab4_preco_update_e_scd2.txt`.

##### 11.6 O que a foto não vê

"Com foto todo dia, estou coberto?" Quase. Sobram três limites.

- **O que mudou e voltou.** Preço trocado e desfeito entre duas fotos nunca existiu para elas.
- **O instante da troca.** `valido_de` é o dia da foto, não o momento em que o preço mudou.
- **A foto que falhou.** A apostila de Orquestração, na seção 10.3, deixou a lição: o dia em que a foto falha não volta. Por isso ela é forte candidata a primeiro passo agendado, com nova tentativa e alerta.

Se algum desses limites dói no seu negócio, volte à pergunta 4 da árvore.

##### 11.7 Três sentidos de "snapshot"

"Alguém do time sugeriu usar snapshot. De qual deles está falando?" A palavra engana, porque muda de sentido conforme quem fala.

| Onde | O que significa |
|---|---|
| Kimball | Fato periódica: resume eventos de um período, e o grão é o período |
| dbt | Implementa SCD tipo 2 |
| CDC, no Debezium | Por padrão (modo `initial`, configurável), cópia consistente das tabelas na primeira conexão |

Por isso esta apostila diz "foto" para a cópia crua do dia. Pergunte qual dos três a pessoa quer antes de discutir.

Sobre o dbt, uma frase por enquanto: o snapshot registra mudança só quando roda, precisa de agenda, não se reconstrói, e por isso a documentação sugere schema separado e pede chave realmente única. O capítulo 15 mostra como ele fica no projeto.

As versões estão guardadas, e a consulta acha a da data certa. Falta a fato apontar para ela por uma chave que sobreviva a uma reconstrução da dimensão. Esse é o capítulo 12.

#### 12. Chave substituta e a venda na versão certa

Duas perguntas abrem este capítulo. "Se eu reconstruo a dimensão hoje, a venda de ontem ainda aponta para o produto certo?" Depois: "Qual foi a receita?" A primeira decide a forma da chave. A segunda tem três respostas certas, para três perguntas diferentes.

O que uma linha significa já está decidido. Na `dim_produto`, uma linha é um produto num período de preço.

##### 12.1 Por que a chave natural não serve

"O produto já tem id na origem. Para que outra chave?"

**O que é**

Chave natural (natural key) é o identificador que vem do sistema de origem. Chave substituta (surrogate key) é a chave própria da dimensão, sem significado de negócio, que identifica uma versão da linha.

O Kimball dá dois motivos contra a chave natural como chave primária da dimensão. Ela se repete quando o histórico é guardado. E origens diferentes geram chaves incompatíveis. O primeiro você viu no capítulo 11: o produto 30 tem duas versões, então `30` não identifica mais uma linha.

**O que as fontes mandam**

O Kimball recomenda inteiros sem significado, em sequência a partir de 1, e isenta a dimensão de data. A Microsoft recomenda o menor tipo inteiro possível, tipicamente `IDENTITY` em ambiente SQL Server, sem significado, salvo data e hora.

O motivo do inteiro é largura. Em fato de 1 bilhão de linhas, cada byte por linha é um gigabyte, e 4 bytes representam mais de 2 bilhões de valores. O ganho em join é outra conversa. Em 1998, o Kimball o chama de "one that I strongly suspect but have never proven". Em 2003, afirma melhora por fatos e índices menores.

##### 12.2 Reconstruir pode mudar o que a chave significa

"Se eu reconstruo a dimensão hoje, a venda de ontem ainda aponta para o produto certo?"

**Como funciona na prática**

Vamos ver com inteiro gerado pelo banco, nos dados do laboratório. A dimensão do dia 21 tinha 5 versões, com chaves de 1 a 5. A fato guardou 9 itens, total de 683,30. Surgiram duas versões novas, e a reconstrução com `TRUNCATE` e `RESTART IDENTITY` recomeçou a numeração do 1:

| Chave guardada na fato | Antes | Depois da reconstrução |
|---|---|---|
| 3 | Caneca, 15,00 | Caneca, 15,00 |
| 4 | Caderno, 20,50 | Caneca, 17,00 |
| 5 | Lápis, 12,00 | Caderno, 20,50 |

Resultado: 2 de 9 itens lidos errado. O lápis some do relatório. O total segue em 683,30. A busca por órfãs e a busca por nulos voltam com 0. Nenhum erro.

É o que a Microsoft evita ao mandar nunca truncar e recarregar dimensão com chave substituta gerada automaticamente, porque isso invalida as fatos. Ela avisa também que, com tipo 2, as versões históricas podem não se reconstruir.

**O equívoco comum**

"Reconstruir com identidade sempre quebra em silêncio." Nem sempre. O `TRUNCATE` padrão (`CONTINUE IDENTITY`) continua de 6 a 12 e deixa 9 órfãs, que o `relationships` acusa. Com chave estrangeira declarada, o banco recusa o `TRUNCATE`. O silêncio vem de reiniciar a sequência. Com os mesmos dados em ordem inversa de carga, são 9 de 9 itens lidos errado.

> Verificação: nível 3, em 2026-11-04, em Linux, com `postgres:16.15-alpine` e o estado do Lab 4: `docker compose exec -T postgres psql -U dw -d dw -X -q -f /sql/73_chave_identidade_reconstrucao.sql`. Saída em `lab/saidas/lab9_chave_identidade.txt`, com os nomes completos, que a tabela abrevia. Órfãs e nulos contados à mão, com o mesmo SQL da macro, não pelo teste do dbt.

No SQL Server o efeito é o mesmo com `IDENTITY`, e a gold em T-SQL usa `HASHBYTES` com `SHA2_256`, então o valor da chave difere do `md5` do Postgres: veja o capítulo 17.

##### 12.3 Inteiro, hash ou mapa persistente

"Então qual forma de chave eu escolho?"

**O que é**

Há três caminhos. Hash, aqui, é um valor calculado a partir das colunas de negócio.

| Forma | A mesma versão volta com a mesma chave? | Custo | De onde vem |
|---|---|---|---|
| Inteiro gerado pelo banco | Sem truncar, sim. Truncando, não | 4 bytes, e a dimensão não pode ser apagada | Kimball e Microsoft |
| Hash das colunas de negócio | Sim: 5 de 5 versões antigas, 0 de 9 itens errados | 33 bytes gravado como texto, e cuidado com a entrada | Blog da dbt Labs, fonte de fornecedor |
| Inteiro num mapa persistente (`produto_id`, `valido_de`), fora da reconstrução | Sim: 0 de 9 itens errados | 4 bytes, mais uma tabela com estado | Variação da mentoria, num teste à parte, sem arquivo publicado |

Com hash, quando a chave muda de verdade, ela vira órfã, em vez de virar outro produto. Perder a primeira foto deixou 9 órfãs, a fato toda, porque a prova removeu a foto inteira. A falha fica visível. No mapa, `ON CONFLICT DO NOTHING` queima números: as versões novas ficaram com 9 e 11. Sequência não garante ausência de buraco.

**Quem defende o hash**

Um blog da dbt Labs: é determinístico e torna as transformações idempotentes. O mesmo texto admite armazenamento maior, texto (string) sem particionamento fácil e 50% de chance de colisão em 2^64 registros com MD5, e condiciona a escolha ao caso de cada empresa. Nas páginas da Microsoft e do Kimball que abrimos, nada trata de hash como chave, e a ausência vale só para essas páginas.

**O equívoco comum**

"O hash dispensa o join com a dimensão." Esse argumento vem de um texto cujas dimensões não têm versão. **Inferência:** com tipo 2, a fato precisa achar a versão pela data antes de saber o que entra no hash. O join por intervalo continua, com hash ou com inteiro.

**Número real: o custo da largura**

Medição só daquela prova, e nenhum número aqui vira regra. Fato sintética de 1 milhão de linhas sobre 10 mil chaves, sem compressão de coluna:

| Medida | `integer` | md5 em texto | Diferença |
|---|---|---|---|
| Chave gravada | 4 bytes | 33 bytes | |
| Tabela de fato com 3 colunas | 43 MB | 74 MB | +73% |
| Índice de chave repetida | 6,6 MB | 7,2 MB | +10% |
| Índice de chave única | 21 MB | 56 MB | +163% |

A diferença é de 32,5 bytes por linha, e com 200 bytes a mais de atributos o +73% cai para +14% (245 MB contra 280 MB). O que se transfere é o absoluto, não a porcentagem. Gravado como `uuid`, o md5 fica em 16 bytes e 58 MB (+35%). A distância entre os índices vem da deduplicação do B-tree (árvore B): com `deduplicate_items = off`, o índice repetido também dá 21 MB contra 56 MB. O tempo de join não reproduziu entre rodadas, então não publicamos tempo.

No Power BI, o motor usa value encoding (codificação por valor) em número e hash encoding (codificação por hash) em texto. Trocar texto de alta cardinalidade por número pode reduzir bastante o modelo em tabela grande, mas a doc fala de número de pedido, não de chave substituta. **Inferência:** chave de 32 caracteres tende a custar mais no modelo que um inteiro. Nada foi medido em Power BI.

> Verificação: tabela em nível 3, num teste à parte, sem arquivo publicado, em 2026-11-03, em Linux, com `psql -v ON_ERROR_STOP=1` e `postgres:16.15-alpine`. Power BI em nível 1, conferido na doc na mesma data.

##### 12.4 Critério da mentoria: hash neste laboratório

"Se o Kimball manda inteiro, por que o laboratório usa hash?"

**O critério, e o que ele não é**

**Critério da mentoria.** O laboratório usa hash nos dois fluxos, com a mesma fórmula no SQL à mão e no dbt. **Não é o que o Kimball manda.** Ele manda inteiro sem significado, e a Microsoft recomenda o menor inteiro possível. Dois motivos do nosso cenário pesam mais aqui:

1. A gold é apagada e refeita a cada execução, e a foto na bronze permite refazer as versões. A mesma versão volta com a mesma chave.
2. A chave vale igual nos dois executores, então a comparação entre SQL à mão e dbt inclui a chave.

O custo fica escrito na tabela acima, medido só naquela prova e sem virar regra. O critério tem fronteira: **dimensão persistente com carga incremental pede inteiro gerado pelo banco, sem truncar.** Numa revisão de arquitetura, a primeira pergunta não é "hash ou inteiro". É "esta dimensão é refeita ou persiste?".

**Como funciona na prática**

```sql
CREATE TABLE gold.dim_produto AS
SELECT md5(v.produto_id::text || '|' || to_char(v.valido_de, 'YYYY-MM-DD')) AS produto_sk,
       v.produto_id, p.nome, p.categoria, p.custo, v.preco AS preco_tabela,
       v.valido_de, v.valido_ate
FROM silver.produtos_vigencia v
JOIN silver.produtos p USING (produto_id)
UNION ALL
-- A sale with no version points here: the revenue stays and a test counts it.
SELECT '-1', NULL, 'Desconhecido', 'desconhecido', NULL, NULL, NULL, NULL;
```

> Verificação: nível 3. Trecho de `lab/sql/30_gold.sql`, executado em 2026-11-03, em Linux, com `postgres:16.15-alpine`: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/30_gold.sql`. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

No dbt, a fórmula é a mesma, sobre o início da versão no snapshot:

```sql
    md5(s.id::text || '|' || to_char(s.dbt_valid_from, 'YYYY-MM-DD')) as produto_sk,
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse` e pelo SQL compilado, em 2026-11-03, em Linux, com `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0: `docker compose --profile dbt run --rm dbt dbt build`, e a comparação com `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/50_comparar_a_mao_e_dbt.sql`. Saída em `lab/saidas/lab5_projeto_dbt.txt`.

**Como inspecionar**

Confira a dimensão. No Lab 3, com uma foto só, são 6 linhas: 5 produtos e o membro desconhecido. Depois das três fotos, são 8: 7 versões e o membro. Rode a comparação do Lab 5: o `EXCEPT` nos dois sentidos dá zero em `vendas_por_dia`, `fct_vendas`, `dim_produto`, pedidos e atendimentos, com `produto_sk` na comparação. Nada disso pede ferramenta: o SQL à mão chega à mesma chave.

**As armadilhas do hash**

| Armadilha | O que acontece | O que fazer |
|---|---|---|
| Nulo | `md5(NULL)` dá nulo, e hash nulo passa no `unique`, que filtra nulo | `not_null` ao lado da chave |
| `concat` e `concat_ws` | `concat` faz nulo e vazio colidirem. `concat_ws` pula valor e separador: `('a', NULL, 'b')` colide com `('a', 'b', NULL)` | Não conte com eles para distinguir nulo |
| Separador | Sem ele, `'1'\|\|'12'` e `'11'\|\|'2'` colidem | Sempre um separador entre os campos |
| `DateStyle` | `date::text` obedece à sessão: a mesma versão deu três chaves em ISO, SQL e German | `to_char(dia, 'YYYY-MM-DD')` |
| Número | `20.5` e `20.50` geram textos e chaves diferentes | A fórmula daqui leva só id e data |

O risco do `DateStyle` é do SQL à mão e de outros clientes, porque a sessão do dbt fica em ISO. O `generate_surrogate_key`, do `dbt_utils`, troca nulo por um marcador, separa os campos com `'-'` e aplica md5. Fica como referência, porque o laboratório não usa pacote externo.

> Verificação: tabela em nível 3, num teste à parte, sem arquivo publicado, em 2026-11-03, com `postgres:16.15-alpine`. `generate_surrogate_key` em nível 1, lido na tag 1.4.1 do `dbt_utils`.

**Por que não o `dbt_scd_id`**

O snapshot do dbt já traz um hash, o `dbt_scd_id`. Três motivos para não usar:

1. A doc diz que ele é chave única por linha, de uso interno, e não o trata como chave de dimensão.
2. A doc diverge do código. No pacote, a fórmula combina `unique_key` e `updated_at`, e o exemplo da página bate com ela. A frase sobre `check`, que fala em chave e `check_cols`, casou com 0 de 7 linhas.
3. Ele depende do relógio. Com `updated_at` no dia da foto, apagar o snapshot e refazer os três dias devolve as mesmas 7 chaves. Sem `updated_at`, o hash leva `now()`, e nenhuma volta.

> Verificação: nível 3, num teste à parte, sem arquivo publicado, em 2026-11-03, com `dbt-core` 1.12.6, `dbt-adapters` 1.24.5 e `dbt-postgres` 1.11.0. Fórmula lida no pacote instalado e conferida no banco. Outras versões e o dbt v2 não foram testados.

##### 12.5 A venda na versão vigente na data

"Tenho as versões. Como a venda acha a dela?"

**Como funciona na prática**

```sql
-- The day goes in the half-open interval: from valido_de, up to but not including valido_ate.
CREATE TABLE gold.fct_vendas AS
SELECT md5(i.pedido_id::text || '|' || i.item_seq::text) AS venda_sk,
       i.pedido_id, i.item_seq,
       l.loja_sk, COALESCE(dp.produto_sk, '-1') AS produto_sk, o.dia_local AS data_id,
       o.status,
       i.quantidade, i.preco_unitario, i.valor_item,
       dp.preco_tabela
FROM silver.itens i
JOIN silver.pedidos o USING (pedido_id)
JOIN gold.dim_loja l USING (loja_id)
LEFT JOIN gold.dim_produto dp
       ON dp.produto_id = i.produto_id
      AND o.dia_local >= dp.valido_de
      AND (dp.valido_ate IS NULL OR o.dia_local < dp.valido_ate);
```

> Verificação: nível 3. Trecho de `lab/sql/30_gold.sql`, com o comando e as versões da seção 12.4, em 2026-11-03. Com as três fotos, `lab/saidas/lab4_preco_update_e_scd2.txt` traz 13 itens, 13 chaves e 836,10.

Três decisões moram nesse `JOIN`.

**1. `>=` e `<`.** É o intervalo meio aberto do capítulo 11: 13 linhas e 836,10. `BETWEEN` com fim em 9999-12-31 dá 14 linhas e 916,10, porque o dia da troca casa com duas versões. Guardar 9999-12-31 na versão aberta tira o `OR` e mantém 836,10, mas não salva o `BETWEEN`.

**2. A data local.** **Critério da mentoria, com prova:** a data da venda entra no mesmo calendário da foto, o local. Em UTC, os pedidos 104 e 110 mudam de dia, e uma venda sintética do dia 21 às 22h30 sai com a versão de 20,00 em vez da de 20,50. A foto diária tem limite: venda sintética à 1h do dia em que a rotina das 3h trocou o preço casa com o preço novo e mostra diferença de 0,50 que não houve.

**3. A busca na validade, não a versão aberta.** A Microsoft pede a versão corrente ao descrever o processamento da fato e a busca dentro da validade ao falar de recarga. A página de Power BI pede busca por tempo relevante à data do fato. O laboratório refaz a fato inteira, então busca na validade. Pedir só a versão aberta deixa 4 itens com o preço de tabela de hoje, sem mudar a receita. A Microsoft trata truncar e recarregar fato grande como último recurso. **Critério da mentoria:** em fato grande, repense essa recarga.

> Verificação: 916,10, as vendas sintéticas e os 4 itens em nível 3, em 2026-11-04, com `postgres:16.15-alpine` e o estado do Lab 4. Saídas em `lab/saidas/lab9_ligacao_com_a_versao.txt` e `lab/saidas/lab9_venda_sem_versao.txt`.

##### 12.6 A venda que não acha versão nenhuma

"E a venda anterior à primeira foto? E o produto que nenhuma foto viu?"

**Como funciona na prática**

Agora somamos 4 vendas sintéticas às 13 reais, num schema à parte. A receita paga certa é 946,10, e duas vendas ficam sem versão:

| Saída | Linhas | Receita paga | O que os testes de chave dizem |
|---|---|---|---|
| `JOIN`: a venda some | 15 | 877,10 | Nada acusa |
| `LEFT JOIN`: chave nula | 17 | 946,10 | `not_null` acusa 2 |
| Primeira versão recuada | 17 | 946,10 | Resolve só o produto conhecido, 1 fica nula |
| Versão zero, com preço nulo | 17 | 946,10 | Resolve só o produto conhecido, 1 fica nula |
| Membro desconhecido | 17 | 946,10 | `not_null` e `relationships` passam |

Recuar a primeira versão vem de uma sugestão da Microsoft: guardar a menor data da dimensão de data no início da primeira versão, "to represent the initial version". **Inferência:** isso evita fato anterior à primeira versão. Aplicada a preço, atribui valor que nenhuma foto viu: a venda sintética de 19/10 ganhou tabela de 60,00.

> Verificação: a tabela e a venda de 19/10 em nível 3, em 2026-11-04, com `postgres:16.15-alpine` e o estado do Lab 4: `docker compose exec -T postgres psql -U dw -d dw -X -v ON_ERROR_STOP=1 -q -f /sql/75_venda_sem_versao.sql`. Saída em `lab/saidas/lab9_venda_sem_versao.txt`.

O membro desconhecido (unknown member) tem fonte. Na falha da busca, a Microsoft manda inserir a linha da fato com chave válida e avisa que isso requer atualização posterior. Sugere, como exemplo, membro especial com -1 para `Unknown`, e chama de boa prática a chave `NOT NULL`. O Kimball pede linha padrão e, para fato que chega antes, linha provisória com a chave natural como atributo. A Microsoft chama isso de inferred member (membro inferido).

**Critério da mentoria:** venda sem versão vai para o membro `'-1'`, com um teste que conta. A receita fica e o problema continua à vista.

**O equívoco comum**

"Passou no `not_null` e no `relationships`, então está tudo ligado." Com o membro, os dois passam, porque `'-1'` é chave válida. O `relationships` também exclui nulo: com duas vendas sem versão e chave nula, ele passa e o `not_null` falha com 2. Na chave natural, ele acusa só o produto que nenhuma foto viu (1), não a venda anterior à primeira foto. Só um teste que conta acusa (`WARN 2`).

```sql
{{ config(severity='warn') }}

-- Warns when a sale found no product version, so the unknown member does not hide it.
select f.pedido_id, f.item_seq, f.data_id, i.produto_id, f.valor_item
from {{ ref('fct_vendas') }} f
join {{ ref('stg_itens') }} i using (pedido_id, item_seq)
where f.produto_sk = '-1'
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse`, em 2026-11-03, em Linux, com `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0: `docker compose --profile dbt run --rm dbt dbt build`, com `PASS=44 WARN=2 ERROR=0 SKIP=0 TOTAL=46` em `lab/saidas/lab5_projeto_dbt.txt`. O `WARN 2` está em `lab/saidas/lab9_dbt_venda_sem_versao.txt`, com as vendas sintéticas de `lab/sql/75b_vendas_sinteticas_na_bronze.sql`, em 2026-11-04.

**Como inspecionar**

Nos dados do laboratório, `assert_vendas_sem_versao` passa: nenhuma venda real cai no membro. Os dois avisos do `dbt build` são outros. Fica um limite: a reconciliação de receita que pegaria a venda perdida pelo `JOIN` não foi executada nesse cenário.

##### 12.7 Qual foi a receita? Três respostas certas

"Afinal, a receita paga é 836,10, 840,20 ou 842,20?"

**O que é**

| Receita paga | Conta | Pergunta que responde |
|---|---|---|
| 836,10 | Quantidade por `preco_unitario` do item | Quanto vendemos ao preço praticado? Confere com `pedidos.valor` |
| 840,20 | Quantidade pelo `preco_tabela` da versão na data | Quanto daria a tabela do dia da venda? |
| 842,20 | Quantidade pelo preço da versão aberta | Quanto daria a tabela de hoje? |

A diferença toda vem de um item pago, o 104/2: vendido a 10,90, com tabela de 15,00 no dia e 17,00 hoje. Daí saem os 4,10 e os 2,00.

**O equívoco comum**

"Então houve desconto de 4,10." Os dados não dizem isso. Não há coluna de desconto nem de promoção, e o motivo da diferença não está no dado. O Lab 4 apelida a conta de `desconto`, e isso é só o nome da coluna calculada. Antes de afirmar, pergunte a quem vende.

Outro erro é somar preço, que é não aditivo. Microsoft: "rates, like unit prices" são não aditivos, e "unit price multiplied by order quantity produces sales revenue, which is additive". Power BI: "It should never be summed". Kimball: "you don't need to store the unit price", porque ele sai do valor dividido pela quantidade. Na caneca, a média simples dá 13,63 e a ponderada, 14,18. Para atributo numérico que muda muito, a Microsoft admite levar à fato como medida.

Quando pedirem "a receita", escreva junto qual das três é.

> Verificação: 836,10 e o item 104/2 em nível 3, em `lab/saidas/lab3_gold_estrela_e_fan_out.txt` e `lab/saidas/lab4_preco_update_e_scd2.txt`, em 2026-11-03, com `postgres:16.15-alpine`. 840,20, 842,20 e as médias em nível 3, em 2026-11-04, em `lab/saidas/lab9_receita_tres_precos.txt`.

A chave se sustenta e a receita tem nome. Falta quem avise quando isso deixar de ser verdade: no próximo capítulo, os testes viram consultas que precisam voltar vazias.

#### 13. Testes de dado: consultas que precisam voltar vazias

Como saberíamos que o número dobrou? Se a resposta é "o usuário avisa", falta teste. Antes do SQL, você decidiu o que uma linha significa. Agora, escreva a consulta que desmente essa decisão, e decida o que acontece quando ela acha alguma coisa.

##### 13.1 Preciso de ferramenta para ter teste?

Não. Você já escreveu alguns sem esse nome.

**O que é**

Teste de dado (data test) é uma afirmação sobre o resultado do modelo, escrita como um `SELECT` que busca as linhas que a desmentem. Zero linhas, passou. Inferência da mentoria: a ideia vale antes da ferramenta, como consultas que precisam voltar vazias.

O `HAVING count(*) > 1` dos capítulos 10 e 11 tem essa forma. A contagem de datas que falharam, do capítulo 8, também, se você pedir as linhas em vez do total. Falta um passo: tratar essas consultas como parte do modelo, ao lado da frase de grão.

**Como funciona na prática**

Escreva a regra em português. Depois, escreva o `SELECT` que acha quem a quebra. A regra aqui é: os itens de um pedido somam o valor do pedido.

```sql
-- Reconciliation: the items of an order must add up to the order value.
select o.pedido_id, o.valor, sum(i.valor_item) as soma_itens
from {{ ref('stg_pedidos') }} o
join {{ ref('stg_itens') }} i using (pedido_id)
group by 1, 2
having o.valor <> sum(i.valor_item)
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse`, em 2026-11-03, em Linux, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`: `docker compose --profile dbt run --rm dbt dbt build`. Código em `lab/projeto_dbt/tests/assert_itens_batem_com_pedido.sql`, saída em `lab/saidas/lab5_projeto_dbt.txt`.

O `{{ ref(...) }}` é do dbt. O resto é SQL. Este é um teste singular (singular test): uma consulta escrita para uma regra só. Se você está no SQL à mão, troque o `ref` pelo nome da sua tabela.

##### 13.2 Quais testes vêm prontos, e o que cada um não pega?

"Escrevo uma consulta dessas para cada coluna?" Para as regras comuns, não. O dbt traz quatro testes genéricos (generic tests): você informa a tabela e a coluna, e ele monta a consulta.

| Teste | Regra | No laboratório | O que ele não pega |
|---|---|---|---|
| `unique` (único) | A chave não repete | `pedido_id` em `stg_pedidos` | Nulo: a consulta filtra `is not null` |
| `not_null` (não nulo) | A coluna vem preenchida | `custo` em `stg_produtos` | Valor preenchido que esconde o problema, como o membro `'-1'` |
| `accepted_values` (valores aceitos) | Só valores da lista | `status` em `stg_pedidos` | Nulo, e o `'desconhecido'`, porque ele está na lista |
| `relationships` (relacionamentos) | Todo filho tem pai: a integridade referencial | `pedido_id` de `stg_itens` em `stg_pedidos` | Nulo no filho, e o `'-1'`, porque ele é chave válida |

**Como inspecionar**

Não confie no nome do teste. Abra o SQL que ele virou. Depois de um `dbt build`, esse SQL fica em `lab/projeto_dbt/target/compiled/`, e a saída aponta o arquivo quando o teste não passa. Este é o teste do grão de `stg_itens`, o `unique` sobre a expressão que o capítulo 5 mostrou:

```sql
select
    (pedido_id || '-' || item_seq) as unique_field,
    count(*) as n_records

from "dw"."dbt_silver"."stg_itens"
where (pedido_id || '-' || item_seq) is not null
group by (pedido_id || '-' || item_seq)
having count(*) > 1
```

> Verificação: nível 2 pelo SQL compilado e nível 3 pela execução, em 2026-11-03, em Linux, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`: `docker compose --profile dbt run --rm dbt dbt build`. Arquivo gerado em `lab/projeto_dbt/target/compiled/rede_de_lojas/models/silver/_silver.yml/unique_stg_itens__pedido_id_item_seq_.sql`, sem as linhas em branco do início e do fim. Saída em `lab/saidas/lab6_testes_que_param.txt`.

Tem a forma da consulta de prova do capítulo 5, com um filtro a mais. Repare no `where`: é aí que mora o limite.

**O equívoco comum**

"Passou no `unique`, então a chave não repete." Repete, se tiver nulo. No código do `dbt-adapters`, `unique`, `accepted_values` e `relationships` ignoram nulo. Rodamos as formas compiladas à mão: status nulo e loja nula passaram em `accepted_values` e `relationships`. O par `(2, nulo)` repetido escapou do `unique` sobre a chave concatenada. Só o `not_null` ao lado pega. Isso vale para o dbt v1. A implementação no v2 não foi conferida.

> Verificação: nível 3, com `postgres:16.15-alpine`, em 2026-11-03. Formas compiladas à mão, fora dos scripts do laboratório: não há arquivo em `lab/saidas/` para elas.

Então, escreva `not_null` ao lado dos outros três. O laboratório deixa um caso à vista: `stg_itens` testa o grão pela expressão, sem `not_null` em `item_seq`. Na gold, `venda_sk` sai dessa coluna e tem `not_null`, então o nulo apareceria um passo depois. É inferência pela leitura do código: esse caso não foi executado. Na sua tabela, escreva o `not_null` já na silver.

Os limites também se somam. `CASE` sem `ELSE` devolve nulo quando nenhuma condição casa, e `accepted_values` não olha nulo. Inferência: um status novo, sem `ELSE`, quebra a regra e passa no teste. Com `ELSE` nomeado, o valor continua visível e um teste que conta pega. O membro `'-1'` do capítulo 12 esconde por outro caminho: com ele, `not_null` e `relationships` passam. Com vendas sintéticas, só o teste que conta acusou (`WARN 2`).

> Verificação do `WARN 2`: nível 3, em 2026-11-04, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`. Saída em `lab/saidas/lab9_dbt_venda_sem_versao.txt`.

##### 13.3 O que para a carga e o que só avisa?

"Todo teste que não passa deve parar tudo?" Não. Essa é uma decisão de modelagem, e ela é sua.

**Como funciona na prática**

No `dbt build`, falha de teste faz os dependentes serem pulados. Para não pular, ajusta-se a severidade (severity) ou os limites do teste. Sem configuração nenhuma, o teste falha: a saída diz `configured to fail if != 0`. O aviso precisa ser escrito:

```yaml
      - name: custo
        description: Null means unknown. Warns instead of becoming zero.
        data_tests:
          - not_null:
              config:
                severity: warn
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse`, em 2026-11-03, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`: `docker compose --profile dbt run --rm dbt dbt build`, com `WARN 1 not_null_stg_produtos_custo`. Trecho de `lab/projeto_dbt/models/silver/_silver.yml`. Saída em `lab/saidas/lab5_projeto_dbt.txt`.

Critério da mentoria: pergunte se publicar com essa linha deixa o número errado para quem decide. Se deixa, para. Se o número segue valendo com a ressalva à vista, avisa. No laboratório, ficou assim:

| Regra | Teste | Se voltar linha | Motivo |
|---|---|---|---|
| Uma linha por item | `unique` na chave do grão | Para | A soma sai dobrada |
| Itens somam o pedido | `assert_itens_batem_com_pedido` | Para | O dinheiro não fecha |
| Custo preenchido | `not_null` em `custo` | Avisa | A receita não depende dele, e custo nulo fica nulo |
| Status reconhecido | `assert_status_desconhecido` | Avisa | O pedido fica fora da receita, e a contagem fica à vista |
| Venda com versão | `assert_vendas_sem_versao` | Avisa | A receita fica, no membro `'-1'` |

Escreva essa tabela junto da frase de grão, antes do SQL. E, também como critério da mentoria, dê dono ao aviso: combine quem olha e quando, porque aviso sem dono vira ruído.

##### 13.4 Como saberíamos que o número dobrou?

É a quebra que a seção 5.5 adiantou, agora lida linha a linha. No Lab 6, o script carrega os itens do pedido 104 duas vezes. Depois, rodamos os dois fluxos. O `dbt build` responde assim:

```text
20:39:03  15 of 46 FAIL 2 unique_stg_itens__pedido_id_item_seq_ .......................... [FAIL 2 in 0.19s]
20:39:03  17 of 46 FAIL 1 assert_itens_batem_com_pedido .................................. [FAIL 1 in 0.03s]
20:39:04  32 of 46 SKIP relation dbt_gold.fct_vendas ..................................... [SKIP]
20:39:04  43 of 46 SKIP relation dbt_gold.vendas_por_dia ................................. [SKIP]
20:39:04  Done. PASS=27 WARN=2 ERROR=2 SKIP=15 NO-OP=0 REUSED=0 TOTAL=46
```

| | SQL à mão | `dbt build` |
|---|---|---|
| Código de saída | 0 | 1 |
| Receita do dia 20 na gold | 741,80 | 430,90 |
| O que acusou | Nada | `FAIL 2` no grão e `FAIL 1` na soma |

Quem dobrou foi o pedido 104. O dia 20 foi de 430,90 para 741,80, e a diferença são os 310,90 desse pedido. `FAIL 2` são duas chaves repetidas. `FAIL 1` é um pedido cuja soma não fecha. Dois testes, duas perguntas.

O `dbt build` também não para tudo. Ele pula o que depende do teste: três modelos da gold e 12 testes. A `dim_produto` rodou, porque não depende dos itens.

O fluxo à mão também deu a pista, na saída do próprio script:

```text
 linhas_fct | chaves_fct | itens_silver | linhas_obt | receita_obt 
------------+------------+--------------+------------+-------------
         15 |         13 |           15 |         15 |     1147.00
(1 row)
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse`, em 2026-11-03, em Linux, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`. Carga dupla: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/12_bronze_itens_carga_dupla.sql`. À mão: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/20_silver.sql -f /sql/30_gold.sql`. No dbt: `docker compose --profile dbt run --rm dbt dbt build`. Trechos copiados de `lab/saidas/lab6_testes_que_param.txt`.

São 15 linhas para 13 chaves, e o script seguiu. À mão, quem para é você. O laboratório não traz um script que transforme linha devolvida em parada, então não vamos prometer um aqui. Critério da mentoria: rode as consultas depois da silver e antes da gold, leia a saída e só siga com todas vazias. Quando isso depender de uma pessoa só, volte à decisão de degrau, no capítulo 19.

Para consertar, refaça a bronze com `10_bronze_carga.sql` e rode de novo: o `dbt build` volta a `PASS=44`. Pelo orquestrador, a sequência foi a mesma, em `lab/saidas/lab7_orquestrador_roda_dbt.txt`.

##### 13.5 O teste barrou. Então ninguém viu o número errado?

Depende de onde a pessoa lê.

**O equívoco comum**

Teste com falha protege só o que vem depois dele. A silver do dbt é view, e a documentação avisa: "views on top of source data will always have the latest records in them". Quem lê `stg_itens` vê a duplicata na hora, 15 linhas para 13 chaves. A fato é tabela, e ficou com o número antigo.

Daí saem dois cuidados, e os dois são critério da mentoria. O relatório lê a gold, não a silver. E número antigo não é número de hoje: quem usa a gold precisa saber que a carga parou.

Inferência: zero linhas diz que nenhuma linha desmente aquela regra, não que o número está certo. Teste só responde o que você perguntou. Contratos e integração contínua (CI) ficam para o conceito de Qualidade e governança.

Tudo neste capítulo rodou em Postgres, em Linux. A silver e a gold em SQL Server estão no capítulo 17.

Os testes dizem quando não publicar. Falta decidir como guardar o resultado e como reprocessar sem duplicar. É o próximo capítulo.

#### 14. Materialização, incremental e reprocesso

Os testes dizem quando não publicar. Faltam duas decisões: como guardar o resultado e o que acontece quando a mesma carga roda de novo. Quem decidiu o que uma linha significa já sabe qual é a chave. E é a chave que separa reprocesso de duplicata.

##### 14.1 View, table ou incremental?

"Preciso gravar tudo em tabela, ou a view resolve?"

**O que é**

Materialização é a estratégia para guardar o resultado do modelo no banco. O dbt tem cinco tipos embutidos: table, view, incremental, ephemeral e materialized view. Vamos ficar em três. A escolha existe com ou sem ferramenta.

| Forma | O que guarda | Quando processa | Indicação | O preço |
|---|---|---|---|---|
| View | Nada, só a consulta | A cada uso | É o padrão do dbt | Fica lenta quando empilhada |
| Table | O resultado | Refeita a cada execução | O que o BI consulta | Refaz tudo, até o que não mudou |
| Incremental | O resultado acumulado | Só parte dos dados, sobre o que já existe | Nunca como ponto de partida | Chave, reprocesso, atraso e afastamento da origem |

Critério da mentoria: comece em view. Passe para table o que o BI consulta, quando a lentidão aparecer medida no seu banco. Passe para incremental só quando refazer a table ficar lento demais, também medido.

**Como funciona sem ferramenta**

Sem ferramenta, o Postgres já entrega as peças. `CREATE VIEW` não materializa: a consulta roda a cada uso. `CREATE OR REPLACE VIEW` exige as mesmas colunas, com os mesmos nomes, na mesma ordem e com os mesmos tipos, e pode acrescentar colunas no fim. `REFRESH MATERIALIZED VIEW` substitui todo o conteúdo. Numa prova curta, depois de um `INSERT` na tabela base, a view mostrou 2 linhas e a materializada 1. Depois do `REFRESH`, 2 e 2.

> Verificação: nível 3, `postgres:16.15-alpine`, 2026-11-04, dados sintéticos: `docker compose exec -T postgres psql -U dw -d dw -X -f /sql/76_reprocesso_sintetico.sql`, saída em `lab/saidas/lab9_reprocesso_sintetico.txt`.

**O equívoco comum**

"Incremental é o jeito profissional." A documentação do dbt diz o contrário: "don't start with incremental models". Incremental troca tempo de execução por decisões que você passa a carregar. O resto do capítulo é essa conta.

##### 14.2 A mesma carga, rodada duas vezes

"O orquestrador repetiu a tarefa. O que aconteceu com o meu número?"

**O que é**

A apostila de Orquestração deixou a definição: idempotência é rodar de novo e ter o mesmo resultado de rodar uma vez. O orquestrador repete a tarefa que falha. Por isso a documentação do Airflow pede o mesmo resultado a cada nova tentativa e manda trocar `INSERT` por `UPSERT` (atualizar se a linha existe, inserir se não).

**Como funciona na prática**

Vamos ver por que dobra, na menor carga possível: uma linha por loja e dia.

```sql
-- A daily load with one row per store. Synthetic data.
CREATE TEMP TABLE carga_do_dia (dia date, loja_id int, receita numeric(10,2));
INSERT INTO carga_do_dia VALUES ('2026-10-20', 1, 130.00), ('2026-10-20', 2, 90.00);
CREATE TEMP TABLE fct_dia (dia date, loja_id int, receita numeric(10,2));

-- The same load twice, as an orchestrator retry would do.
INSERT INTO fct_dia SELECT * FROM carga_do_dia;
INSERT INTO fct_dia SELECT * FROM carga_do_dia;

SELECT loja_id, count(*) AS linhas, sum(receita) AS receita
FROM fct_dia GROUP BY 1 ORDER BY 1;
```

```text
 loja_id | linhas | receita 
---------+--------+---------
       1 |      2 |  260.00
       2 |      2 |  180.00
(2 rows)
```

Nenhum erro. A loja 1 vendeu 130,00, e a tabela diz 260,00. Há dois caminhos de saída. Limpe a tabela antes de cada um e repita o `SELECT` no fim.

```sql
TRUNCATE fct_dia;

-- Path A: replace the window inside one transaction. Run this block twice.
BEGIN;
DELETE FROM fct_dia WHERE dia = '2026-10-20';
INSERT INTO fct_dia SELECT * FROM carga_do_dia;
COMMIT;
```

```sql
TRUNCATE fct_dia;
ALTER TABLE fct_dia ADD CONSTRAINT fct_dia_grao UNIQUE (dia, loja_id);

-- Path B: the key lives in the table. Run this INSERT twice.
INSERT INTO fct_dia SELECT * FROM carga_do_dia
ON CONFLICT (dia, loja_id) DO UPDATE SET receita = EXCLUDED.receita;
```

| Caminho, rodado duas vezes | Linhas por loja | Receita da loja 1 |
|---|---|---|
| `INSERT` | 2 | 260,00 |
| `DELETE` da janela e `INSERT`, numa transação | 1 | 130,00 |
| `UNIQUE (dia, loja_id)` e `ON CONFLICT DO UPDATE` | 1 | 130,00 |

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-04, dados sintéticos: `docker compose exec -T postgres psql -U dw -d dw -X -f /sql/76_reprocesso_sintetico.sql`, saída em `lab/saidas/lab9_reprocesso_sintetico.txt`. O arquivo traz os blocos desta seção e da 14.4, sem `ON_ERROR_STOP`.

Por que a transação? Sem ela, um erro no meio pode deixar a janela pela metade. Na mesma prova, forçamos um erro no `INSERT` depois do `DELETE`: o `ROLLBACK` deixou a janela como estava, com 1 linha e 130,00. No teste do capítulo 19, rodado à mão, o script que falhou no meio apagou a carga anterior, gravou metade da nova e o `psql` saiu com 0. Com `ON_ERROR_STOP` e `--single-transaction`, saiu com 3 e preservou o estado anterior.

Critério da mentoria: refaz a janela inteira? `DELETE` e `INSERT`. A chave é estável e a tabela aceita `UNIQUE`? `ON CONFLICT`.

##### 14.3 O mesmo reprocesso no dbt

"A ferramenta me protege sozinha?"

**Como funciona na prática**

Só se você der a chave a ela. No Lab 6, dois modelos leem os mesmos 4 atendimentos com o mesmo filtro.

```sql
{{ config(materialized='incremental') }}

-- No unique_key: dbt appends, so the lookback window duplicates rows on every reprocess.
select atendimento_id, loja_id, dia_local
from {{ ref('stg_atendimentos') }}
{% if is_incremental() %}
where dia_local >= (select max(dia_local) from {{ this }})
{% endif %}
```

O outro modelo muda a primeira linha e o comentário:

```sql
{{ config(materialized='incremental', unique_key='atendimento_id') }}
```

Rode o `dbt build` duas vezes e conte as linhas:

```text
  modelo   | linhas | atendimentos 
-----------+--------+--------------
 sem_chave |      5 |            4
 com_chave |      4 |            4
(2 rows)
```

> Verificação: nível 3. `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, `postgres:16.15-alpine`, 2026-11-03. Primeira carga com `docker compose --profile dbt run --rm dbt dbt build --select tag:experimento --vars '{experimentos: true}'`. Reprocesso com `docker compose --profile dbt run --rm dbt dbt build --select exp_inc_sem_chave exp_inc_com_chave --vars '{experimentos: true}'`. Saída em `lab/saidas/lab6_testes_que_param.txt`. Nível 2: `dbt parse` em `lab/saidas/lab5_projeto_dbt.txt` e o SQL compilado em `target/compiled`.

Vamos ver por que deu 5, e não 8. O filtro traz de volta só o último dia, que tem 1 atendimento. A segunda execução registra `INSERT 0 1` nos dois modelos. Sem chave, essa linha fica repetida. Com chave, o adaptador usa `delete+insert`: o `logs/dbt.log` mostra `delete from` antes do `insert`, e o total fica em 4.

O teste `unique` do capítulo 13 acusa a diferença: `FAIL 1` no modelo sem chave, `PASS` no outro, e o `dbt build` sai com 1. Depois, `--full-refresh` reconstruiu o modelo sem chave com 4.

**O que é**

Sem `unique_key`, a maioria dos adaptadores só acrescenta (append), sem olhar se a linha é duplicata. No `dbt-postgres`, as estratégias são `append`, padrão sem chave; `merge`; `delete+insert`, padrão com chave; e `microbatch`. Se a regra mudou, `--full-refresh` derruba a tabela e reconstrói tudo.

##### 14.4 Tenho chave. Estou protegido?

"O que ainda duplica depois da chave única?"

**Chave com nulo**

Por padrão, dois nulos não colidem numa restrição `UNIQUE`. O `ON CONFLICT` não vê o conflito. Continue na tabela do caminho B:

```sql
-- Run this INSERT twice: the nulls do not collide.
INSERT INTO fct_dia VALUES ('2026-10-23', NULL, 10.00)
ON CONFLICT (dia, loja_id) DO UPDATE SET receita = EXCLUDED.receita;

SELECT count(*) AS linhas FROM fct_dia WHERE dia = '2026-10-23';
```

```text
 linhas 
--------
      2
(1 row)
```

Com a restrição refeita como `UNIQUE NULLS NOT DISTINCT (dia, loja_id)`, as mesmas duas cargas deram 1 linha. O dbt faz o mesmo aviso: coluna de `unique_key` com nulo pode gerar duplicata.

Critério da mentoria: não esconda na restrição um defeito da chave. Ponha `not_null` ao lado do `unique`, como no capítulo 13, e decida o que aquele nulo significa, como no capítulo 7.

**Chave repetida no lote**

Agora a própria carga traz a mesma chave duas vezes. Testamos cada comando em separado, com chave nova e com chave já gravada no alvo.

```sql
-- A batch with the same key twice.
CREATE TEMP TABLE lote (dia date, loja_id int, receita numeric(10,2));
INSERT INTO lote VALUES ('2026-10-22', 1, 10.00), ('2026-10-22', 1, 20.00);

INSERT INTO fct_dia SELECT * FROM lote
ON CONFLICT (dia, loja_id) DO UPDATE SET receita = EXCLUDED.receita;

MERGE INTO fct_dia f USING lote l ON f.dia = l.dia AND f.loja_id = l.loja_id
WHEN MATCHED THEN UPDATE SET receita = l.receita
WHEN NOT MATCHED THEN INSERT VALUES (l.dia, l.loja_id, l.receita);

DELETE FROM fct_dia f USING lote l WHERE f.dia = l.dia AND f.loja_id = l.loja_id;
INSERT INTO fct_dia SELECT * FROM lote;
```

| Comando | Chave nova no alvo | Chave já no alvo |
|---|---|---|
| `ON CONFLICT DO UPDATE` | `ON CONFLICT DO UPDATE command cannot affect row a second time` | O mesmo erro |
| `MERGE`, com `UNIQUE` | `duplicate key value violates unique constraint` | `MERGE command cannot affect row a second time` |
| `MERGE`, sem `UNIQUE` | Grava as duas, `MERGE 2`, 30,00 | `MERGE command cannot affect row a second time` |
| `DELETE ... USING` e `INSERT`, numa transação, sem `UNIQUE` | Grava as duas, 30,00 | Grava as duas, 30,00 |

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-04, dados sintéticos: `docker compose exec -T postgres psql -U dw -d dw -X -f /sql/76_reprocesso_sintetico.sql`, saída em `lab/saidas/lab9_reprocesso_sintetico.txt`. O `DELETE` e o `INSERT` rodaram entre `BEGIN` e `COMMIT`.

Erro é o caso bom: a carga parou, e o alvo ficou como estava. O caso ruim é o silencioso: duas linhas e 30,00 numa chave só. A documentação do `MERGE` explica a diferença: `INSERT` repetido causa violação de unicidade; `UPDATE` ou `DELETE` repetido, violação de cardinalidade.

E no dbt? O `delete+insert` apaga as chaves do lote e insere o lote inteiro, sem deduplicar. Lendo a macro `default__get_delete_insert_merge_sql`, a chave repetida entraria duas vezes. Nível 1: leitura de código, não executamos esse caso no dbt.

Critério da mentoria: deduplique o lote antes de gravar, por chave e com desempate explícito, como no capítulo 6. Depois da carga, rode `unique`.

Tudo aqui rodou em Postgres, em Linux. Em outro banco, confira o comportamento antes de confiar na tabela. O `MERGE` em T-SQL está no capítulo 17.

##### 14.5 O fato que chega atrasado

"O atendimento de ontem só apareceu hoje. Ele entra?"

**O equívoco comum**

"Filtro por `max(updated_at)` e todo dado novo entra." Não entra. O incremental filtrado assim perde o fato que chega atrasado. O dbt recomenda uma janela de volta (lookback window) junto com `unique_key`. E admite o limite: os incrementais "inevitably drift from the source data over time", ou seja, se afastam da origem com o tempo.

**Como funciona na prática**

Numa prova curta, com `atendimento_id` como chave e `ON CONFLICT`, só muda o `WHERE`:

```sql
-- Looks forward only: the late row is older than the target's maximum.
WHERE dia >= (SELECT max(dia) FROM alvo)

-- Lookback window of one day: the key absorbs the rows that come back.
WHERE dia >= (SELECT max(dia) FROM alvo) - 1
```

| Situação, com o alvo já no dia 21 | Na origem | No alvo |
|---|---|---|
| Chega um atendimento do dia 20, filtro no máximo | 3 | 2 |
| O mesmo caso, janela de um dia | 3 | 3 |
| Chega outro, do dia 18, fora da janela | 4 | 3 |

> Verificação: nível 3, `postgres:16.15-alpine`, 2026-11-04, dados sintéticos: `docker compose exec -T postgres psql -U dw -d dw -X -f /sql/76_reprocesso_sintetico.sql`, saída em `lab/saidas/lab9_reprocesso_sintetico.txt`.

A última linha é o afastamento que o dbt admite. A janela só alcança o atraso que cabe nela. O filtro do Lab 6 é o caso mínimo: volta só ao último dia.

Critério da mentoria: meça o maior atraso real da sua origem antes de escolher a janela. Lembre que janela sem chave duplica, como na seção 14.3. E agende uma reconstrução com `--full-refresh`, conferindo o total contra a origem. Ela só funciona enquanto a camada anterior ainda guarda o dado.

##### 14.6 O histórico cabe num incremental?

"Posso guardar o histórico do preço com incremental?"

Não. `delete+insert` apaga a linha antiga e não guarda histórico. A documentação do dbt é direta: "For SCD2, use dbt snapshots, not delete+insert". O tipo 2 do capítulo 11 cria uma linha nova a cada mudança. O incremental com chave substitui a linha. O capítulo 15 mostra o snapshot.

**Como decidir**

Critério da mentoria, para revisar qualquer incremental:

1. Qual é o grão, e que coluna o garante?
2. A chave pode ter nulo?
3. O lote pode trazer a chave repetida?
4. Qual é o maior atraso da origem, e a janela o cobre?
5. Se a tarefa rodar duas vezes, o que muda no total?

Alguma resposta foi "não sei"? Fique na table até saber.

Decidido como guardar, falta organizar. No próximo capítulo, o mesmo SQL vira projeto dbt, e vamos conferir se o número continua o mesmo.

#### 15. O mesmo SQL como projeto dbt

Até aqui, tudo rodou em SQL à mão. Esse caminho é válido, e este capítulo não pede que você o abandone. Ele mostra o que muda quando o mesmo fluxo vira projeto no dbt, a ferramenta que usamos como exemplo. O que uma linha significa, o dbt não decide por você.

##### 15.1 O SELECT sai do script e vira modelo

"Vou ter de reescrever o SQL que já escrevi?"

**O que é**

Não. No dbt, um modelo é principalmente um `SELECT` salvo num arquivo `.sql`. Rodar o modelo transforma o dado sem tirá-lo do armazém: é o T do ELT. A dbt Labs mostra o caminho num guia de migração: o `INSERT ... SELECT` vira modelo quando o `SELECT` sai da procedure e vai para o arquivo do modelo.

**Como funciona na prática**

Vamos ver a mesma tabela dos dois jeitos. Primeiro, o script do Lab 1:

```sql
CREATE TABLE silver.pedidos AS
WITH ultima_carga AS (
    SELECT *, row_number() OVER (PARTITION BY id ORDER BY _carregado_em DESC) AS ordem
    FROM bronze.pedidos
)
SELECT id AS pedido_id,
       loja_id,
       COALESCE(NULLIF(initcap(trim(cliente)), ''), 'Não informado') AS cliente,
       valor,
       lower(trim(status)) AS status_origem,
       CASE lower(trim(status))
           WHEN 'pago' THEN 'pago'
           WHEN 'cancelado' THEN 'cancelado'
           WHEN 'pendente' THEN 'pendente'
           ELSE 'desconhecido'
       END AS status,
       to_date(emissao_texto, 'DD/MM/YYYY') AS dia_emissao,
       criado_em AT TIME ZONE 'America/Sao_Paulo' AS criado_em_utc,
       criado_em::date AS dia_local
FROM ultima_carga
WHERE ordem = 1;
```

Agora, o modelo do Lab 5, em `models/silver/stg_pedidos.sql`:

```sql
with ultima_carga as (
    select
        *,
        row_number() over (partition by id order by _carregado_em desc) as ordem
    from {{ source('bronze', 'pedidos') }}
)

select
    id as pedido_id,
    loja_id,
    coalesce(nullif(initcap(trim(cliente)), ''), 'Não informado') as cliente,
    valor,
    lower(trim(status)) as status_origem,
    case lower(trim(status))
        when 'pago' then 'pago'
        when 'cancelado' then 'cancelado'
        when 'pendente' then 'pendente'
        else 'desconhecido'
    end as status,
    to_date(emissao_texto, 'DD/MM/YYYY') as dia_emissao,
    criado_em at time zone 'America/Sao_Paulo' as criado_em_utc,
    criado_em::date as dia_local
from ultima_carga
where ordem = 1
```

> Verificação: script em nível 3, com `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql`, saída em `lab/saidas/lab1_silver_a_mao.txt`. Modelo em nível 3 pela execução com `docker compose --profile dbt run --rm dbt dbt build`, e em nível 2 por `dbt parse` e pelo SQL compilado, saída em `lab/saidas/lab5_projeto_dbt.txt`. `postgres:16.15-alpine`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03.

Compare os dois. Saiu o `CREATE TABLE silver.pedidos AS`. A leitura de `bronze.pedidos` virou `{{ source('bronze', 'pedidos') }}`. A caixa das palavras mudou, e isso é estilo. O `COALESCE`, o `CASE` com `ELSE`, o `to_date`, o fuso e a última carga são os mesmos.

**O equívoco comum**

"Então é copiar e colar e está pronto." O `SELECT` vem junto. O modo de pensar, não. A própria dbt Labs reconhece que migrar procedures é uma mudança grande de paradigma, do procedural para o declarativo. Leitura da mentoria: o SQL escrito à mão não se perde. Você para de escrever cada passo na ordem e passa a declarar o resultado e de quem ele depende.

##### 15.2 O que mais mora na pasta

"Além dos SELECT, o que eu passo a manter?"

**Como funciona na prática**

Vamos abrir o projeto do Lab 5. O resumo abaixo diz o papel de cada item neste laboratório.

```text
projeto_dbt/
  dbt_project.yml           nome do projeto e como guardar cada camada
  profiles.yml              a conexão, com a senha vinda de variável de ambiente
  models/_sources.yml       as tabelas da bronze, carregadas pela ingestão
  models/silver/            stg_*.sql, foto_do_dia.sql e _silver.yml, com os testes
  models/gold/              dim_*.sql, fct_vendas.sql, obt_vendas.sql, vendas_por_dia.sql e _gold.yml
  models/experimentos/      os casos de erro do Lab 6, desligados por padrão
  seeds/                    de_para_categoria.csv
  snapshots/_snapshots.yml  o histórico do preço
  tests/                    assert_*.sql, os testes escritos à mão
```

Cada camada diz como guardar o resultado. Trecho do `dbt_project.yml`:

```yaml
models:
  rede_de_lojas:
    silver:
      +schema: silver
      +materialized: view
    gold:
      +schema: gold
      +materialized: table
    experimentos:
      +schema: experimentos
      +enabled: "{{ var('experimentos', false) }}"
      +tags: ["experimento"]
```

Materialização é a estratégia para guardar o resultado do modelo. A silver fica em view, o padrão do dbt, que não guarda dado. A gold fica em table, a indicada para o que o BI consulta, com uma exceção: `obt_vendas`, view sobre a estrela, configurada no próprio modelo. O script da silver grava tabela, e o projeto grava view. A seção 15.4 compara o conteúdo dos dois, e o capítulo 14 trata da escolha.

O `var('experimentos', false)` tem um detalhe que custa tempo. Um `var()` no `dbt_project.yml` não enxerga o bloco `vars` do próprio arquivo. Sem o valor padrão, o `dbt debug` para em `Required var 'experimentos' not found in config`.

> Verificação: trecho em nível 3 pela execução do Lab 5, e em nível 2 por `dbt parse`. A falha sem valor padrão: nível 3, `dbt-core` 1.12.6, 2026-11-04, numa cópia que só tira o valor padrão (`lab/checagens/var_sem_padrao/dbt_project.yml`), com `dbt debug`; saída em `lab/saidas/lab9_dbt_var_e_full_refresh.txt`. A mensagem inteira: `Could not render {{ var('experimentos') }}: Required var 'experimentos' not found in config`.

Agora o elo entre os modelos. No código de `fct_vendas`, ele está escrito assim:

```sql
from {{ ref('stg_itens') }} i
join {{ ref('stg_pedidos') }} o using (pedido_id)
```

No SQL compilado, o que chega ao banco é SQL comum:

```sql
from "dw"."dbt_silver"."stg_itens" i
join "dw"."dbt_silver"."stg_pedidos" o using (pedido_id)
```

O `dbt` de `dbt_silver` vem do `schema` do `profiles.yml`, e o `silver`, do `+schema`.

O mesmo `ref` alimenta o grafo do projeto. O `dbt docs generate` roda local, sem conta, e escreve `index.html`, `catalog.json` e `manifest.json` em `target/`. O manifesto guarda os pais de cada modelo, no `parent_map` (mapa de pais):

```text
pais de fct_vendas: ['model.rede_de_lojas.dim_loja', 'model.rede_de_lojas.dim_produto', 'model.rede_de_lojas.stg_itens', 'model.rede_de_lojas.stg_pedidos']
```

> Verificação: nível 3. `docker compose --profile dbt run --rm dbt dbt docs generate`, `dbt-core` 1.12.6, 2026-11-03. SQL compilado e pais em `lab/saidas/lab5_projeto_dbt.txt`.

**O equívoco comum**

"Se está no dbt, a linhagem está completa." Não está. O grafo só vê o que o projeto declara com `ref`, `source`, `function` ou `metric`. No Lab 9, um modelo com a tabela escrita à mão roda e fica sem pai nenhum: `pais de model.linhagem.copia_sem_ref: []`. Saída em `lab/linhagem/saidas/dbt_01_linhagem.txt`. Inferência, sem teste com esses produtos: o cálculo de um ERP e o Power Query só entram se alguém os declarar. O capítulo 18 volta a isso.

##### 15.3 Snapshot em YAML

"O capítulo 11 montou a vigência à mão. O dbt faz isso por mim?"

**O que é**

Faz. No dbt, snapshot é a implementação de SCD tipo 2. A forma atual é em YAML, com `relation` e `config`. `strategy` e `unique_key` são obrigatórios. O bloco abaixo traz duas estratégias de propósito, lendo a mesma foto:

```yaml
snapshots:
  - name: snap_produtos_preco
    description: Type 2 history of the price. check compares the column, and the photo day dates the version.
    relation: ref('foto_do_dia')
    config:
      schema: snapshots
      unique_key: id
      strategy: check
      check_cols: [preco]
      updated_at: foto_em

  - name: snap_produtos_por_timestamp
    description: The wrong choice on purpose. The nightly job touches atualizado_em on every row, so every night looks like a change.
    relation: ref('foto_do_dia')
    config:
      schema: snapshots
      unique_key: id
      strategy: timestamp
      updated_at: atualizado_em
```

O modelo `foto_do_dia` lê da bronze a foto do dia escolhido pela variável `dia_foto`. A foto crua fica na bronze, como critério da mentoria desde o capítulo 11.

**Como funciona na prática**

Rode os três dias, um por vez:

```bash
docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-20"}'
docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-21"}'
docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-22"}'
```

O `check` guarda 7 versões para 5 produtos:

```text
 id | preco |   dbt_valid_from    |    dbt_valid_to     
----+-------+---------------------+---------------------
 10 | 60.00 | 2026-10-20 00:00:00 | 
 20 | 33.30 | 2026-10-20 00:00:00 | 
 30 | 15.00 | 2026-10-20 00:00:00 | 2026-10-22 00:00:00
 30 | 17.00 | 2026-10-22 00:00:00 | 
 40 | 20.50 | 2026-10-20 00:00:00 | 2026-10-22 00:00:00
 40 | 20.00 | 2026-10-22 00:00:00 | 
 50 | 12.00 | 2026-10-20 00:00:00 | 
(7 rows)
```

O `timestamp` guarda 15, três por produto. Veja o produto 10, com o preço sempre igual:

```text
 id | preco |   dbt_valid_from    |    dbt_valid_to     
----+-------+---------------------+---------------------
 10 | 60.00 | 2026-10-20 03:00:00 | 2026-10-21 03:00:00
 10 | 60.00 | 2026-10-21 03:00:00 | 2026-10-22 03:00:00
 10 | 60.00 | 2026-10-22 03:00:00 | 
(3 rows)
```

> Verificação: nível 3 pela execução, nível 2 por `dbt parse`. `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03. Saída em `lab/saidas/lab5_projeto_dbt.txt`.

Vamos ver por que 15. O capítulo 11 mostrou a rotina que toca a data de alteração de todas as linhas toda noite. O `timestamp` cria versão quando essa data é mais recente que a última execução. Toda noite parece mudança, e nascem versões falsas. O `check` compara só o preço. A documentação indica esse uso: "The check strategy is useful for tables which do not have a reliable updated_at column".

Três detalhes da saída:

- Com `updated_at: foto_em`, a versão nasce no dia da foto, sem aviso.
- A vigência já nasce meio aberta. Nas versões fechadas, `dbt_valid_to` é igual ao `dbt_valid_from` da seguinte, o que combina com `>=` e `<`. Aqui, só as 2 fechadas provam isso, as dos produtos 30 e 40. As outras 5 estão abertas. `hard_deletes` em `invalidate` não testamos.
- O snapshot acrescenta `dbt_scd_id`, `dbt_updated_at`, `dbt_valid_from` e `dbt_valid_to`. A documentação trata o `dbt_scd_id` como chave de uso interno. O capítulo 12 explica por que a chave da dimensão é outra.

**O equívoco comum**

"É mais um modelo. Se der errado, refaço." Não é. "Snapshots can't be rebuilt", diz a documentação. Ela sugere schema separado e pede chave realmente única. O snapshot também trabalha em lote: só registra mudança quando roda, e por isso precisa de agenda, entre uma vez por hora e uma por dia.

Recarga completa (full refresh) não resolve. A documentação diz que snapshot ignora tanto a configuração `full_refresh` quanto a flag `--full-refresh`. O que refaz é a foto crua. Só faça isto no laboratório: o `DROP` apaga o histórico.

```bash
docker compose exec -T postgres psql -U dw -d dw -c "drop table dbt_snapshots.snap_produtos_preco, dbt_snapshots.snap_produtos_por_timestamp"
```

Repita os três dias e confira:

```text
 linhas_check | linhas_timestamp 
--------------+------------------
            7 |               15
(1 row)
```

> Verificação: nível 3, `dbt-core` 1.12.6, 2026-11-03, saída em `lab/saidas/lab5_projeto_dbt.txt`. Em `lab/saidas/lab9_dbt_var_e_full_refresh.txt`, nível 3, 2026-11-04: `dbt snapshot --full-refresh` é recusado com `No such option`, e `dbt build --full-refresh --select` no snapshot manteve as 7 linhas.

Inferência: sem a foto, snapshot apagado é histórico perdido. E o `updated_at` protege também a chave interna. Num teste à parte, sem arquivo publicado, com `updated_at` no dia da foto, refazer os três dias devolveu as mesmas 7 chaves. Sem ele, o hash leva a hora da execução, e nenhuma voltou.

> Verificação: nível 3, num teste à parte, sem arquivo publicado. `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, PostgreSQL 16.15, 2026-11-03.

##### 15.4 A prova: o mesmo número

"Como sei que o dbt não mudou o meu número?"

**Como inspecionar**

Rode o projeto inteiro e compare com o SQL à mão, que grava em `silver` e `gold`. O dbt grava em `dbt_silver` e `dbt_gold`, então os dois convivem.

```bash
docker compose --profile dbt run --rm dbt dbt build
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/50_comparar_a_mao_e_dbt.sql
```

```text
Done. PASS=44 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=46
```

São 46 nós: 1 seed (o CSV de categorias), 2 snapshots, 5 modelos em table, 6 em view e 32 testes de dado. O dbt acha 12 modelos e roda 11, porque `foto_do_dia` é ephemeral (efêmero) e não aparece na saída como objeto. Os 2 avisos são de propósito: `assert_status_desconhecido` e `not_null_stg_produtos_custo`. O `assert_vendas_sem_versao` passa, porque nenhuma venda real cai no membro desconhecido.

A comparação usa `EXCEPT` nos dois sentidos. Cada coluna conta as linhas que só existem de um lado. Trecho de `50_comparar_a_mao_e_dbt.sql`:

```sql
SELECT 'pedidos da silver',
       (SELECT count(*) FROM (SELECT * FROM silver.pedidos EXCEPT SELECT * FROM dbt_silver.stg_pedidos) x),
       (SELECT count(*) FROM (SELECT * FROM dbt_silver.stg_pedidos EXCEPT SELECT * FROM silver.pedidos) x)
```

```text
         tabela         | so_a_mao | so_dbt 
------------------------+----------+--------
 vendas_por_dia         |        0 |      0
 fct_vendas             |        0 |      0
 dim_produto            |        0 |      0
 pedidos da silver      |        0 |      0
 atendimentos da silver |        0 |      0
(5 rows)

 lado  | linhas | chaves 
-------+--------+--------
 a_mao |      8 |      8
 dbt   |      8 |      8
(2 rows)
```

> Verificação: nível 3. `postgres:16.15-alpine`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03, com os dois comandos acima. Saída em `lab/saidas/lab5_projeto_dbt.txt`, sem os carimbos de hora na linha `Done`.

Zero nas duas colunas. Mudou quem organiza. O tratamento não mudou.

A chave está na comparação: `produto_sk` entra na lista de colunas de `dim_produto` e de `fct_vendas`. A fórmula de hash é a mesma nos dois fluxos, critério da mentoria que o capítulo 12 explicou. Os dois lados têm 8 linhas e 8 chaves: 7 versões e o membro `'-1'`. A receita paga segue em 836,10, com 430,90, 111,90 e 293,30 nos dias 20, 21 e 22. É o número que a apostila de Orquestração publicou, e o teste `assert_receita_igual_a_do_piloto` passa a vigiá-lo.

**O equívoco comum**

"Deu zero, então a ferramenta garante." Não garante. Inferência: o zero vale para estes dados e estas cinco comparações. Critério da mentoria para a sua migração: rode script e modelo lado a lado, escreva o seu `EXCEPT` nos dois sentidos e só desligue o script quando voltar zero. Se a chave não entrar na comparação, ela pode divergir sem ninguém ver.

##### 15.5 Sintaxe atual contra material antigo

"Achei um tutorial com `tests:`, e ele roda. Posso seguir?"

**Como inspecionar**

Pode rodar. Não copie para projeto novo. Compare com esta tabela, que mostra o que aconteceu ao rodar a forma antiga em cada geração:

| No material antigo | Na sintaxe atual | No dbt v1 | No dbt v2 |
|---|---|---|---|
| `tests:` | `data_tests:` | Roda sem aviso | Roda sem aviso |
| `values:` direto em `accepted_values` | `values:` sob `arguments:` | Só aviso, com `WARN=0` no resumo | Erro `dbt1159` |
| `meta` fora de `config` | `meta` dentro de `config` | Passa em silêncio | Erro `dbt1060` |
| Chave própria direto em `config` | A chave dentro de `meta` | Passa em silêncio | Erro `dbt1060` |
| `materialized` sem `+` no `dbt_project.yml` | `+materialized` | Passa em silêncio | Erro `dbt1013` |
| Snapshot em bloco SQL, com `target_schema` | YAML com `relation` e `config` | Roda sem aviso | Roda sem aviso |

> Verificação: nível 3 num teste à parte da mentoria, sem arquivo publicado, com um projeto em cada sintaxe. `dbt-core` 1.12.6 e `dbt-oss` 2.0.11, os dois com DuckDB, 2026-11-03. Esta tabela não testa o v2 com Postgres, e o capítulo 16 conta por quê. Entrada de cada forma, pela documentação (nível 1): `data_tests` na 1.8, snapshot em YAML na 1.9, `arguments` na 1.10.5.

Leia as duas últimas colunas juntas. Passar no v1 não prova que passa no v2. Parte desses avisos, diz a documentação, vale só para Snowflake, Databricks, BigQuery e Redshift. Inferência: silêncio em outro banco não é aprovação. O `tests:` não quebra hoje, mas está fora da sintaxe documentada. O snapshot em bloco SQL segue disponível, e a documentação recomenda YAML para os novos. O laboratório já nasce na sintaxe atual, para você não aprender duas vezes.

**O equívoco comum**

"Migrar o snapshot para YAML é só trocar a forma." Não é: a tabela muda de lugar. Num teste à parte, sem arquivo publicado, `target_schema='snapshots'` gravou em `snapshots`. Com `schema: snapshots`, o dbt gravou em `main_snapshots`, porque juntou o schema da conexão, `main` naquele teste. No nosso laboratório, o mesmo arranjo dá `dbt_snapshots`. Como snapshot não se reconstrói, a documentação orienta criar antes uma tabela de backup ("create a backup snapshot table"). Faça a cópia e confira onde a tabela nova nasce antes de agendar.

##### 15.6 O dbt como passo de uma Dag

"E quem roda isso às 6h, sem mim?"

**O que é**

A apostila de Orquestração deixou a frase: o orquestrador não é o código de limpeza, é quem roda o código. Aqui ela fica literal. A Dag do Lab 7 não limpa nada. Ela roda o `dbt build`, diz qual é o dia e lê o código de saída.

**Como funciona na prática**

O dbt entra na imagem do Airflow num ambiente virtual do Python (virtualenv), criado na construção da imagem. Critério da mentoria: ambiente próprio, para os pacotes fixados dele não disputarem com os do Airflow.

```dockerfile
FROM apache/airflow:3.3.2-python3.13
# dbt gets its own virtualenv, so its pinned packages never fight the Airflow constraints.
COPY runner/requirements.lock /tmp/dbt-requirements.lock
RUN python -m venv /opt/airflow/dbt-venv \
    && /opt/airflow/dbt-venv/bin/pip install --no-cache-dir -r /tmp/dbt-requirements.lock
```

A tarefa é um `BashOperator`. Dois trechos da Dag, que está inteira em `lab/orquestrador/dags/dbt_rede_de_lojas.py`:

```python
DBT = "/opt/airflow/dbt-venv/bin/dbt"
# target and logs go to /tmp so the run never writes into the mounted project.
FLAGS = "--project-dir /lab/projeto_dbt --target-path /tmp/dbt-target --log-path /tmp/dbt-logs"
```

```python
    BashOperator(
        task_id="dbt_build",
        bash_command=f"{DBT} build {FLAGS} --exclude test_type:unit --vars '{{dia_foto: \"{{{{ ds }}}}\"}}'",
    )
```

O `--exclude test_type:unit` segue a recomendação da dbt Labs de rodar teste unitário só em desenvolvimento ou CI. Este projeto não tem teste unitário, e o dbt avisou `does not match any enabled nodes` no Lab 7.

O contrato é o código de saída. A documentação do operador diz: "a non-zero exit code produces an AirflowException and thus a task failure". Vamos provar em três rodadas, com a mesma Dag:

| Rodada | O que aconteceu | Resumo do dbt | Código de saída | DagRun |
|---|---|---|---|---|
| 1 | Dados normais | `PASS=44 WARN=2 ERROR=0 SKIP=0` | 0 | Sucesso |
| 2 | A ingestão duplica os itens do pedido 104 | `PASS=27 WARN=2 ERROR=2 SKIP=15` | 1 | Falha |
| 3 | Bronze refeita | `PASS=44 WARN=2 ERROR=0 SKIP=0` | 0 | Sucesso |

Linhas da segunda rodada:

```text
Done. PASS=27 WARN=2 ERROR=2 SKIP=15 NO-OP=0 REUSED=0 TOTAL=46
Command exited with return code 1
airflow.sdk.exceptions.AirflowException: Bash command failed. The command returned a non-zero exit code 1.
DagRun failed
```

> Verificação: nível 3 pela execução, com `docker compose --profile orquestrador run --rm airflow-teste bash -c "airflow db migrate > /tmp/migrate.log 2>&1 && airflow dags test dbt_rede_de_lojas 2026-10-22"`, nível 2 por `dbt parse`. Airflow 3.3.2, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03, em Linux. Saídas em `lab/saidas/lab7_orquestrador_construir_imagem.txt` e `lab/saidas/lab7_orquestrador_roda_dbt.txt`. Linhas filtradas, sem carimbo de hora e sem os campos de log.

Repare em duas coisas. Aviso não derruba a Dag: a rodada 1 tem `WARN=2` e sai com 0. Erro derruba: os testes `unique_stg_itens__pedido_id_item_seq_` e `assert_itens_batem_com_pedido` falham, e 15 nós são pulados. O efeito está medido no Lab 6, com a mesma carga dupla: a gold do dbt mantém 430,90 no dia 20, e o SQL à mão sai com 0 e publica 741,80. O capítulo 13 trata dessa decisão.

**O equívoco comum**

"Se a tarefa falhar, o orquestrador repete, e está resolvido." Repetir só é seguro se der o mesmo resultado, como o Airflow pede da tarefa (seção 14.2). Neste projeto, as tabelas são refeitas, e o snapshot do mesmo dia não cria versão: o `dbt build` do Lab 5, com a foto do dia 22 já registrada, mostra `INSERT 0 0` nos dois snapshots. Modelo incremental pede mais cuidado, e o capítulo 14 mostra por quê.

**O limite desta prova**

Foi `airflow dags test`: uma execução da Dag, sem agendador de pé. A agenda das 6h não foi exercitada. O dia chegou ao comando, que saiu renderizado com `--vars '{dia_foto: "2026-10-22"}'`. Nada rodou em Windows. E, como o snapshot só registra quando roda, a agenda da Dag define o que o histórico enxerga (inferência).

O número é o mesmo, e o orquestrador já sabe rodar. Falta a pergunta que vem antes de instalar qualquer coisa: qual dbt, para o seu banco? O próximo capítulo responde.

#### 16. dbt hoje: geração, licença, adaptador e preço

Não decore nome nem número. Decore a pergunta. Os nomes e a licença do dbt mudaram em pouco tempo, e todo número deste capítulo vale para 2026-11-03. Reconfira no dia da sua decisão.

Se você está no SQL à mão, siga: é caminho válido, e o capítulo 19 discute quando subir de degrau. E nenhuma geração decide o que uma linha significa. Isso continua com você.

Critério da mentoria: cinco perguntas, nesta ordem.

| Pergunta | Onde conferir |
|---|---|
| 1. Meu banco tem adaptador em qual geração? | [Tabela de adaptadores do v2](https://docs.getdbt.com/docs/supported-data-platforms) e a página de conexão do banco |
| 2. Quem mantém o adaptador, e quem assume o risco? | Cabeçalho da página de conexão: "Maintained by" e "dbt support" |
| 3. Até quando essa linha tem suporte? | [Página de versões](https://docs.getdbt.com/docs/dbt-versions) e [FAQ de licenças](https://www.getdbt.com/licenses-faq) |
| 4. Preciso de algo que só a plataforma paga entrega? | [Página de preço](https://www.getdbt.com/pricing) |
| 5. Que versões estão travadas, e em que data conferi? | O seu arquivo de versões travadas (lock) |

##### 16.1 Quantos dbt existem?

"Vejo dbt Core, dbt v2, `dbt-oss`. Qual é qual?"

**O que é**

São duas gerações. A v1 é a linha 1.x, no pacote `dbt-core`. A v2 é a geração nova, com duas distribuições locais e gratuitas: `dbt`, a completa, e `dbt-oss`, um subconjunto. O nome "dbt Core" não se aplica a nenhuma distribuição do v2. Adaptador é o pacote que liga o dbt a um banco específico.

| | dbt v1 | dbt v2, `dbt` | dbt v2, `dbt-oss` |
|---|---|---|---|
| Versão no PyPI (índice de pacotes do Python) | `dbt-core` 1.12.6 | 2.0.9 | 2.0.11 |
| Licença | Apache 2.0 | Código proprietário sob o dbt Product Licensing Agreement, com uso interno gratuito e sem restrição | Apache 2.0 |
| Exige conta ou plano pago? | Não: o Lab 5 roda local, sem conta | Não, e sem limite de usuários | Não, e sem limite de usuários |
| O que tem | Recursos novos chegam só no v2 | Compreensão de SQL, análise estática, servidor de linguagem (LSP), `dbt lint` e integração com a extensão do VS Code | Nenhum desses cinco recursos |
| Adaptadores | Entre outros, `dbt-postgres`, da dbt Labs, `dbt-sqlserver`, de comunidade, e `dbt-duckdb` | Tabela do v2: Snowflake, BigQuery, Databricks, Redshift e DuckDB disponíveis; Apache Spark em beta; ClickHouse em beta privado | Não conferimos a tabela por distribuição; o DuckDB rodou aqui, embutido, sem adaptador separado |

**O equívoco comum**

"Código proprietário quer dizer pago." Não. A dbt Labs responde "No" a "If I use dbt, do I have to pay dbt Labs anything?". As condições recaem sobre quem redistribui como serviço gerenciado e, para todos, sobre contornar o login da plataforma, derivar o código proprietário e remover avisos de licença. Critério da mentoria: se o dbt vai entrar num produto que você oferece a terceiros, leve o contrato ao jurídico.

> Verificação: nível 3. `dbt-oss` 2.0.11, 2026-11-03: `dbt build` num projeto mínimo à parte, fora do laboratório, sem arquivo publicado, contra um DuckDB local, sem conta, sem login e sem adaptador separado. Resultado: `Summary: 6 total | 6 success`.

##### 16.2 O banco escolhe a geração

"Quero começar na geração nova. O que me impede?"

**Como funciona na prática**

O seu banco. A própria dbt Labs diz que, hoje, o principal fator para escolher o v2 é o adaptador ter suporte completo: "Today, the main determinant is whether your adapter is fully supported for your use case".

Postgres e SQL Server não aparecem na tabela do v2. A issue (chamado) `dbt-labs/dbt#13123`, que pede o adaptador de Postgres, segue aberta. No v1, o `dbt-postgres` 1.11.0 é mantido pela dbt Labs, com "dbt support: Supported", e exige `dbt-core<2.0,>=1.8.0rc1`. Postgres com dbt hoje quer dizer v1, e por isso o laboratório roda nessa linha.

Vamos ver o que o v2 responde ao perfil do laboratório:

```text
[error] [InvalidConfig (dbt1005)]: Configuration Error: The 'postgres' adapter is not yet supported by dbt. Supported adapters: snowflake, bigquery, databricks, redshift, duckdb, salesforce, clickhouse. To use an experimental adapter, set the environment variable DBT_ALLOW_EXPERIMENTAL_ADAPTERS=true. Note that experimental adapters may be unstable and are not yet recommended for production use.
```

**O equívoco comum**

"Mas dá para ligar." Dá. Com a variável acima, a `libpq.so.5` do sistema e o snapshot refeito dia a dia, o projeto constrói: `47 total | 44 success | 2 warn | 1 no-op`, e `EXCEPT` 0 e 0 contra o v1 em `vendas_por_dia`, `dim_produto` e `fct_vendas`. Isso prova compatibilidade do projeto, não suporte. A própria mensagem avisa que o modo não é recomendado para produção.

Em outra rodada da mesma sonda, o snapshot começou tarde, só com a foto do dia 22, e as vendas dos dias 20 e 21 ficaram sem versão de preço. Elas foram para o membro desconhecido, e o build saiu com código 0 (`47 total | 43 success | 3 warn | 1 no-op`): quem acusou foi o teste que conta as vendas sem versão, em aviso. Inferência: com o membro, snapshot que começa tarde não para mais o build, e só o aviso mostra.

> Verificação: nível 3. dbt 2.0.9, `postgres:16.15-alpine`, 2026-11-03: `dbt debug`, `dbt parse` e `dbt build` em imagem à parte, com o projeto do laboratório, e `EXCEPT` nos dois sentidos. Saída em `lab/saidas/sonda_dbt_v2_com_postgres.txt`.

##### 16.3 Até quando a linha 1.x vale, e quando migrar?

"Se eu ficar no v1, estou comprando um problema?"

**O que é**

Ficar no v1 é caminho suportado ("remains fully supported"), mas recursos novos chegam só no v2. A página de versões diz:

| Versão | Situação em 2026-11-03 |
|---|---|
| v2.0, lançada em 2026-09-14 | Suporte ativo até 2027-09-13 |
| v1.13 | Beta ("coming soon") |
| v1.12, lançada em 2026-07-16 | Suporte ativo até 2027-07-15 |
| v1.11 | Suporte crítico até 2026-12-18 |
| v1.8 a v1.10, v1.1 e v1.2 | Deprecated (depreciada) |
| v1.3 a v1.7 | End of Life (fim de vida), com data de depreciação em 2027-01-31 |

Olhe o material que você tem em mãos contra essa tabela. A versão que ele ensina diz quanto ele envelheceu.

O horizonte não tem data de corte. A dbt Labs declara que a 1.13 será a última versão menor da linha 1.x, com suporte crítico (segurança e instalação) além da janela normal de um ano, e que espera de 3 a 5 anos. Critério da mentoria: trate isso como expectativa, não como prazo. Reabra a conta quando a 1.13 sair e quando o seu adaptador aparecer na tabela do v2.

**Como funciona na prática**

Para migrar, as páginas da dbt Labs pedem adaptador e autenticação suportados e o projeto rodando na última versão do v1 sem avisos de depreciação nem erros. Os avisos se resolvem antes, com o `dbt-autofix` para os que se corrigem automaticamente. Na 1.12, teste o projeto com a opção `--use-v2-parser`, que só vale se você ligar. Nada disso foi executado aqui. O capítulo 15 mostra a sintaxe que separa as gerações.

##### 16.4 A fusão e os nomes: o que muda para quem decide?

"Teve fusão com a Fivetran. Isso mexe na minha decisão?"

**O que é**

A fusão da Fivetran com a dbt Labs foi concluída em 2026-06-01, por troca de ações, depois de anunciada em 2025-10-13. No FAQ de licenças, a empresa combinada se compromete a manter o `dbt-oss` sob Apache 2.0 por tempo indeterminado. O compromisso está no FAQ, não no comunicado da fusão. O histórico do mesmo FAQ mostra o movimento:

| Data | Registro |
|---|---|
| 2025-05-28 | Publicação original, no lançamento do Fusion, então sob ELv2 |
| 2026-06-01 | Saem as referências a ELv2; o código do Fusion passa a Apache 2.0; o binário ganha contrato próprio |
| 2026-09-15 | "dbt Fusion engine" e "dbt Core v2" viram `dbt` e `dbt OSS` |

São três mudanças em 16 meses, na contagem da mentoria. Material que fala em "Fusion" ou "dbt Core 2.0" está desatualizado.

**O equívoco comum**

"A fusão decide por mim." Inferência: ela não muda o que o seu banco aceita hoje. O efeito prático é outro: decisão sem data envelhece rápido, porque nome e licença já mudaram. O SQL que você escreveu segue seu.

Existe alternativa aberta? O SQLMesh é Apache 2.0, projeto da Linux Foundation, ainda na série 0.x (0.236.4 em 2026-10-22). Lista Postgres, DuckDB e MSSQL entre os motores e hoje exige `duckdb` abaixo de 2. A Tobiko Data, criadora dele, foi comprada pela Fivetran em 2025-09-03. Nós não o executamos.

##### 16.5 Preciso pagar a plataforma?

"Para usar dbt, tenho que contratar a plataforma?"

**O que é**

Para rodar, não, nas duas gerações. A plataforma é outra decisão. Preço público consultado em 2026-11-03. Reconfira antes de decidir.

| Plano | Preço | O que a página lista |
|---|---|---|
| Developer | Grátis | 1 assento, 1 projeto, 3.000 modelos com sucesso por mês, sem linhagem listada |
| Starter | US$ 100 por usuário por mês | 5 assentos, 15.000 modelos com sucesso por mês, "Lineage with dbt Catalog" |
| Enterprise e Enterprise+ | Sob consulta | Linhagem por coluna no Catalog, que só aparece nesses dois |

O dbt State exige login e é cobrado por uso.

**Como funciona na prática**

Veja primeiro o que já é grátis. No v1, `dbt docs generate` roda local e sem conta. No v2, os docs v2 (lite ou full) são marcados como gratuitos para sempre e servidos localmente, e o modo full traz linhagem por coluna, visível ao compilar com `--static-analysis strict`. Inferência: quem está em Postgres ou SQL Server fica no v1 e não alcança isso hoje, e o `dbt-oss` não traz análise estática.

Critério da mentoria: comece sem plataforma. Pague quando houver um pedido concreto que a tabela cubra, como mais pessoas precisando da linhagem no Catalog. Antes, pergunte se o plano conecta ao seu banco: isso não foi conferido aqui.

##### 16.6 Fixe a versão: o ambiente muda em dias

"Instalei igual ao colega e deu diferente. Como?"

**Como funciona na prática**

Um pacote traz outros junto, e esses não ficam parados. O lock é o arquivo com a versão exata de cada pacote. O do laboratório, `lab/runner/requirements.lock`, é de 2026-11-01, sai de dois pinos (versões fixadas à mão) e tem `dbt-core-experimental-parser==2.0.8`. Resolvendo os mesmos dois pinos sem o lock, em 2026-11-03 e outra vez em 2026-11-04, `dbt-core` e `dbt-postgres` ficam em 1.12.6 e 1.11.0, e o `dbt-core-experimental-parser` sai 2.0.11:

```bash
uv pip compile runner/requirements.in --python-version 3.13 --no-header --no-annotate -q | grep -E "^(dbt-core|dbt-postgres|dbt-adapters|dbt-core-experimental-parser)=="
```

```text
dbt-adapters==1.24.5
dbt-core==1.12.6
dbt-core-experimental-parser==2.0.11
dbt-postgres==1.11.0
```

> Verificação: nível 2, resolução sem instalar. uv 0.11.13, Python 3.13, 2026-11-04. Saída em `lab/saidas/cap16_resolucao_sem_lock.txt`.

Os pinos ficaram. O pacote que veio junto andou em dois dias.

**O equívoco comum**

"Deixo sem versão e pego sempre a estável." Hoje, `dbt-core` sem versão entrega a 1.12.6, porque a 2.0.0rc10 é pré-lançamento. Mas a dbt Labs diz que, por ora, `pip install dbt-core` continua funcionando e instalará o `dbt-oss`, e o README da 2.0.0rc10 avisa que o nome `dbt-core` no PyPI será descontinuado a longo prazo. Inferência: sem versão, o mesmo comando pode trocar de geração no dia em que a estável mudar. Escreva o pino, gere o lock, versione o lock.

##### 16.7 Nota: não seria mais leve com DuckDB?

"Por que não DuckDB, que parece mais leve?"

**O equívoco comum**

Em memória, não é. Medido em 2026-11-03, num host Linux de 14 CPUs e 31 GB: Postgres parado com 31 a 41 MiB e pico do processo do dbt entre 112 e 151 MiB, contra pico do dbt com DuckDB entre 186 e 202 MiB. A ordem de grandeza é firme, e as faixas variam por rodada. Não houve teste em máquina de 8 GB nem em Windows.

> Verificação: nível 3. `postgres:16.15-alpine`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `dbt-duckdb` 1.11.1, 2026-11-03: `docker stats` e o relatório de recursos do log do dbt. Saídas em `lab/saidas/recursos_medidos.txt` e `lab/saidas/alternativa_duckdb.txt`.

O DuckDB tem adaptador nas duas gerações: `dbt-duckdb` 1.11.1 no v1 e embutido no v2, só na linha de comando (CLI), com driver que não carrega extensões. O risco é o arquivo. O `dbt-duckdb` declara `duckdb>=1.0.0` sem teto e resolve o 2.0.0, lançado em 2026-10-21, com suporte longo até ao menos outubro de 2027; a 1.5 tem suporte até março de 2027. Arquivo criado pela 2.0 não abre na 1.5.6:

```text
duckdb py 1.5.6
ERRO IOException IO Error: Trying to read a database file with version number 69, but we can only read versions between 64 and 68.
```

> Verificação: nível 3. `dbt-duckdb` 1.11.1, `duckdb` 2.0.0 e 1.5.6, 2026-11-03: `dbt build` num projeto mínimo à parte, fora do laboratório, sem arquivo publicado (`PASS=6 WARN=0`), e abertura do arquivo pelo pacote `duckdb` em Python.

Critério da mentoria: o DuckDB fica como nota, e o laboratório segue em Postgres, por continuidade.

##### 16.8 "Meu banco é SQL Server. Qual dbt eu uso?"

**Como funciona na prática**

Aplique as cinco perguntas, na ordem. A preferência não entra antes do adaptador.

1. **Banco.** SQL Server não aparece na tabela do v2. Logo, dbt v1 com `dbt-sqlserver`, que exige `dbt-core<2.0,>=1.12.0`.
2. **Quem mantém.** A página diz "Maintained by: Community" e "dbt support: Not Supported", e avisa: "Some core functionality may be limited". A licença é MIT, e o piso é SQL Server 2016. Esse é o risco.
3. **Horizonte.** Sem data de corte, como na seção 16.3.
4. **Plataforma.** Comece sem, e confirme antes se ela conecta ao seu banco.
5. **Versões.** Trave no lock.

A documentação do adaptador lista limites. Ele não suporta a materialização `ephemeral` (pode funcionar em casos simples; T-SQL não aceita CTE aninhada). Cria tabela em armazenamento por coluna (columnstore) por padrão, o que exige SQL Server 2017 ou mais novo em servidor próprio. E não aceita restrições nas colunas das tabelas de origem de snapshot. Inferência: num SQL Server 2016 próprio, o piso passa e o padrão de tabela não.

```text
$ printf 'dbt-core==1.12.6\ndbt-sqlserver[pyodbc]\n' | uv pip compile - --python-version 3.13 --no-header --no-annotate -q | grep -E '^(dbt-core|dbt-sqlserver|dbt-adapters|pyodbc)=='
dbt-adapters==1.24.5
dbt-core==1.12.6
dbt-sqlserver==1.12.2
pyodbc==5.3.0
```

> Verificação: nível 2, resolução sem instalar. uv 0.11.13, Python 3.13, 2026-11-03. Saída em `lab/sqlserver/saidas/dbt_sqlserver_resolucao.txt`.

A 1.12.2 saiu no mesmo dia da consulta; mais cedo, a resolução dava 1.12.1. O `pyodbc` só vem com o extra `[pyodbc]`, e há também o extra `mssql`, com outro driver. O lock vale mais que o número daqui.

**O limite desta apostila**

`dbt debug` e `dbt run` contra SQL Server não foram executados. O adaptador ficou só em resolução, e o T-SQL do capítulo 17 rodou direto no banco. Nada rodou em Windows. E não conhecemos a versão, a edição nem a collation (regra do banco para ordenar e comparar texto) do seu banco.

**O risco fica por escrito**

Critério da mentoria: antes de adotar, registre uma página com estes campos.

| Campo | Exemplo |
|---|---|
| Decisão e data | dbt v1 com `dbt-sqlserver`, conferido em AAAA-MM-DD, versões no lock |
| Risco aceito | Adaptador de comunidade, sem suporte da dbt Labs, com funcionalidade que pode ser limitada |
| Prova | `dbt debug` e `dbt run` num banco de teste, com a sua versão e a sua collation |
| Dono | Quem acompanha o adaptador e atualiza o lock |
| Saída | Se o adaptador travar, views e scripts T-SQL versionados seguem de pé |
| Quando reabrir | SQL Server na tabela do v2, ou a 1.13 publicada |

Se o risco não couber, não adote agora. SQL versionado continua caminho válido.

Com adaptador ou sem ele, o SQL é seu. No próximo capítulo, a silver e a gold vão para T-SQL, direto no banco, e vamos ver onde o comportamento muda.

#### 17. SQL Server: a silver e a gold em T-SQL

"Meu ERP roda em SQL Server. O que vimos em Postgres vale para mim?" O raciocínio vale inteiro: antes do SQL, decida o que uma linha significa. A escrita muda, e este capítulo mostra onde. T-SQL é o dialeto SQL do SQL Server.

Comece pelo resultado. Os mesmos tratamentos da silver e da gold, em T-SQL, dão os números do laboratório em Postgres: **32 de 32 linhas batem**, na 2022, na 2025 Enterprise Developer e na 2025 Standard Developer. Entre a 2022 e a 2025, nenhum número muda.

```text
item|postgres|sql_server|resultado
----|--------|----------|---------
gold.dim_produto, linhas|8.00|8.00|bate
gold.dim_produto, membro -1|1.00|1.00|bate
gold.fct_vendas, vendas no membro -1|.00|.00|bate
receita paga, dia 20|430.90|430.90|bate
receita paga, dia 21|111.90|111.90|bate
receita paga, dia 22|293.30|293.30|bate
receita paga, total|836.10|836.10|bate
fan-out 1, receita dobrada|850.90|850.90|bate
```

> Verificação: nível 3. `mcr.microsoft.com/mssql/server:2022-CU27-GDR1-ubuntu-22.04` e `2025-CU10-ubuntu-24.04`, 2026-11-03: `ACCEPT_EULA=Y ./roteiro.sh 2022` e `ACCEPT_EULA=Y ./roteiro.sh 2025`, depois com `MSSQL_PID=StandardDeveloper`. Trecho, 8 das 32 linhas, de `lab/sqlserver/saidas/2022/lab5_conferencia_postgres.txt`; igual em `lab/sqlserver/saidas/2025/lab5_conferencia_postgres.txt` e, com `StandardDeveloper`, em `lab/sqlserver/saidas/diferencas_2025_enterprise_standard.txt`.

Bater não quer dizer que os dois bancos se comportam igual. Quer dizer que o SQL foi ajustado onde eles diferem. É o que o Lab 8 mostra, com um ERP fictício e a silver num banco próprio. O banco `erp` faz o papel da réplica. O `dw` guarda bronze, silver e gold e lê o `erp` por sinônimos. Os dois ficam na mesma instância, sem grupo de disponibilidade: o `erp` é um banco comum, não uma réplica de verdade.

Tudo rodou em Linux, em contêiner, e nada em Windows. Quando o texto disser "prova à parte", o caso rodou em nível 3, em 2026-11-03, nas imagens de SQL Server deste capítulo ou em Postgres 16.15, fora do roteiro do laboratório e sem captura publicada.

##### 17.1 Licença e contêiner: leia antes de subir

"Posso subir um SQL Server na minha máquina sem pagar?" Para desenvolver e testar, pode. Leia os termos antes.

**O que os termos dizem**

A edição Developer pode ser instalada e usada em qualquer dispositivo para projetar, desenvolver, testar e demonstrar programas. Não pode ser usada em produção. Na 2025, ela se divide em Enterprise Developer e Standard Developer, e só a primeira tem tudo. Os termos não citam contêiner. A Microsoft publica a imagem com Developer no registro e documenta como rodá-la. Esta é uma leitura factual dos termos, não um parecer jurídico.

Inferência: a silver que vai para produção não fica em Developer. A Express existe, mas não tem SQL Server Agent e limita o banco a 10 GB na 2022 e a 50 GB na 2025.

A seção 5 dos termos, na 2022 e na 2025, exige aprovação prévia por escrito da Microsoft para divulgar a terceiros o resultado de qualquer teste de desempenho (benchmark). Por isso este capítulo não traz duração, memória nem comparação de desempenho, e as capturas levam só a data.

**Como funciona na prática**

O `docker-compose.yaml` não traz o aceite. Quem roda aceita na linha de comando:

```bash
./preparar.sh                    # generates .env with a random sa password
ACCEPT_EULA=Y ./roteiro.sh 2022  # runs everything from an empty volume, then takes the project down
ACCEPT_EULA=Y ./roteiro.sh 2025  # same script on 2025
```

> Verificação: nível 3. Mesmas imagens, 2026-11-03. Capturas em `lab/sqlserver/saidas/2022/` e `lab/sqlserver/saidas/2025/`.

A trava do Compose só barra a variável vazia ou ausente. E a imagem aceita qualquer valor: em prova à parte, na imagem da 2022, subiu com `N`, com um texto qualquer e com `1`. Nem a trava nem o contêiner de pé provam que alguém leu. Passar `Y` com uma edição em `MSSQL_PID` declara ter licença válida para aquela edição e versão.

Os links de licença das páginas oficiais não levam ao termo da versão. Use os PDFs listados nas fontes.

A tabela de `MSSQL_PID` da 2025 traz `EnterpriseDeveloper` e `StandardDeveloper`, sem `Developer`, e o exemplo de Docker da mesma página passa `Developer`. Na execução, `Developer` e `EnterpriseDeveloper` subiram Enterprise Developer, e `StandardDeveloper`, Standard Developer (`./edicoes_2025.sh`, saída em `lab/sqlserver/saidas/2025/lab0_edicoes.txt`).

**O equívoco comum**

Procure o `sqlcmd` em `/opt/mssql-tools18/bin`. Nas imagens testadas, `/opt/mssql-tools/bin` não existe (prova à parte). Sem `-C`, ele recusa o certificado autoassinado do contêiner e sai com 1:

```text
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : SSL Provider: [error:0A000086:SSL routines::certificate verify failed:self-signed certificate].
```

> Verificação: nível 3. Mesmas imagens, 2026-11-03. Primeira das duas linhas de erro, copiada de `lab/sqlserver/saidas/2022/lab0_ambiente.txt`; igual em `lab/sqlserver/saidas/2025/lab0_ambiente.txt`.

Com `-C` e a senha na variável `SQLCMDPASSWORD`, sai com 0. A documentação chama `-P` de inseguro, e o laboratório não o usa.

##### 17.2 O mesmo tratamento nos dois dialetos

"O que eu troco, linha a linha?" A tabela sai das duas silver e das duas gold do laboratório. A última coluna diz o que olhar.

| Tratamento | Postgres | T-SQL | O que olhar |
|---|---|---|---|
| Espaço | `trim(nome)` | `TRIM(nome)` | Sem lista, só tira `char(32)`. Seção 17.3 |
| Iniciais e acento | `initcap(unaccent(trim(cidade)))` | `silver.iniciais(silver.sem_acento(TRIM(cidade)))` | Funções do laboratório, não há nativas. Seção 17.3 |
| Texto literal | `'Não informado'` | `N'Não informado'` | Sem `N`, passa pela página de código. Seção 17.3 |
| Data em texto | `to_date(emissao_texto, 'DD/MM/YYYY')` | `TRY_CONVERT(date, NULLIF(TRIM(emissao_texto), N''), 103)` | Inválida vira `NULL`. Sem o `NULLIF`, vazio vira 1900-01-01, e só tab passa mesmo com ele. Seção 17.4 |
| Fuso | `AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo'` | `AT TIME ZONE N'UTC' AT TIME ZONE N'E. South America Standard Time'` | O nome do fuso. Seção 17.5 |
| Nulo | `COALESCE(NULLIF(initcap(trim(cliente)), ''), 'Não informado')` | `COALESCE(NULLIF(silver.iniciais(TRIM(cliente)), N''), N'Não informado')` | `ISNULL` trunca. Seção 17.6 |
| Regra de negócio | `CASE lower(trim(status)) ... ELSE 'desconhecido' END` | `CASE LOWER(TRIM(status)) ... ELSE N'desconhecido' END` | Sem `ELSE`, devolve `NULL`. Seção 17.6 |
| Duplicata | `row_number()` em CTE, ou `DISTINCT ON (id)` | `ROW_NUMBER()` em CTE | Não há `DISTINCT ON`. Seção 17.7 |
| Tabela nova | `CREATE TABLE silver.itens AS SELECT ...` | `SELECT ... INTO silver.itens FROM ...` | Entra em transação. Seção 17.8 |
| Chave em hash | `md5(loja_id::text)` | `CONVERT(char(64), HASHBYTES('SHA2_256', CONVERT(varchar(20), loja_id)), 2)` | O valor da chave difere. Seção 17.9 |

> Verificação: nível 3 nos dois lados. `lab/sql/20_silver.sql`, `lab/sql/30_gold.sql`, `lab/sqlserver/sql/20_silver.sql` e `lab/sqlserver/sql/30_gold.sql`, em Postgres 16.15 e nas imagens acima, 2026-11-03. Execução capturada em `lab/saidas/lab1_silver_a_mao.txt` e `lab/saidas/lab3_gold_estrela_e_fan_out.txt` e, em T-SQL, por `./sq.sh dw 20_silver.sql -b` e `./sq.sh dw 30_gold.sql -b`, em `lab1_silver_a_mao.txt` e `lab3_gold_estrela_e_fan_out.txt` de `lab/sqlserver/saidas/2022/` e de `lab/sqlserver/saidas/2025/`. Reticências marcam o corte na tabela.

##### 17.3 Texto: o mesmo SQL pode esconder a sujeira

"Por que o meu `DISTINCT` deu 2 categorias, se no dado eu vejo 4?"

**Como funciona na prática**

Rode:

```sql
CREATE TABLE #categorias (categoria nvarchar(30));
INSERT INTO #categorias VALUES (N'Papelaria'), (N'PAPELARIA'), (N'papelaria '), (N'Papelária');

SELECT DISTINCT categoria AS distinct_padrao FROM #categorias;
```

```text
distinct_padrao
---------------
Papelaria
Papelária

(2 rows affected)
```

> Verificação: nível 3. Imagem da 2022, 2026-11-04: `./sq.sh dw 60_texto_e_collation.sql`. Saída copiada de `lab/sqlserver/saidas/2022/lab6_texto_e_collation.txt`; igual na 2025. A contagem de 4 no Postgres 16 está em `lab/sqlserver/saidas/postgres_contraprova.txt`.

O Postgres dá 4 linhas. Vamos ver o que juntou aqui. São duas regras.

A primeira é a collation, a regra do banco para ordenar e comparar texto. Sem `MSSQL_COLLATION`, a do contêiner é `SQL_Latin1_General_CP1_CI_AS`: insensível a caixa e sensível a acento. Ela junta `Papelaria` e `PAPELARIA`, e sobra `Papelária`.

A segunda é o preenchimento do SQL-92, que ignora o espaço à direita e não depende da collation. Sob `Latin1_General_100_BIN2`, `N'papelaria'` e `N'papelaria '` ainda viram uma linha só (prova à parte).

Leitura da mentoria: o mesmo SQL pode ser limpo em um banco e esconder sujeira no outro. No Postgres, as 4 linhas denunciam o problema. Aqui, a contagem parece boa antes de você limpar qualquer coisa. E a comparação engana igual: no laboratório, `CASE bruto WHEN N'pago'` casa `PAGO` e `pago `, e não casa ` Pago `, com espaço à esquerda (`lab/sqlserver/saidas/2022/lab6_texto_e_collation.txt`).

Critério da mentoria: `DISTINCT` não prova que o texto está padronizado. Limpe mesmo onde a collation já junta, porque ela muda a comparação, não o valor gravado.

**Como inspecionar**

Rode no seu banco antes de escrever a silver:

```sql
SELECT CAST(SERVERPROPERTY('Collation') AS nvarchar(128)) AS servidor,
       CAST(DATABASEPROPERTYEX(DB_NAME(), 'Collation') AS nvarchar(128)) AS banco,
       UNICODE(N'ã') AS unicode_de_a_til;
```

> Verificação: nível 3. Imagem da 2022, 2026-11-04: primeira consulta de `./sq.sh dw 60_texto_e_collation.sql`, em `lab/sqlserver/saidas/2022/lab6_texto_e_collation.txt`; igual em `lab/sqlserver/saidas/2025/lab6_texto_e_collation.txt`. O contêiner devolve `SQL_Latin1_General_CP1_CI_AS` nas duas colunas e 227 na terceira. O seu banco pode ter outra collation.

**O que mais muda no texto**

- **`TRIM` sem lista só tira `char(32)`.** Tab e espaço duro (`NCHAR(160)`) ficam: `LEN` dá 3 em `x` cercado por eles, e com lista de caracteres dá 1. `TRIM` existe a partir da 2017. `LEADING` e `TRAILING` pedem 2022 com compatibilidade 160.
- **Espaço à direita é ignorado em `=` e em `LEN`, e conta em `DATALENGTH`.** Só vale para `char(32)`: tab e espaço duro à direita mudam `LEN` e deixam o `=` diferente (prova à parte). No Postgres, `'abc' = 'abc   '` é falso em `text` (`lab/sqlserver/saidas/postgres_contraprova.txt`).
- **`varchar` troca caractere por `?` sem erro.** Com collation de página de código legada, o que não cabe nela vira `?`: `São João` seguido da letra cirílica `Ж` sai `São João ?`. A documentação avisa que essa perda não é reportada. Com collation `_UTF8`, da 2019 em diante, `varchar` guarda o caractere. O laboratório usa `nvarchar` e literal com `N`.
- **Collation compara ignorando acento, mas não remove.** `N'São Paulo' COLLATE Latin1_General_100_CI_AI` continua `São Paulo`.
- **`INITCAP` e `unaccent` não existem**, na 2022 nem na 2025: erro 195. O laboratório traz duas funções próprias, com o mesmo resultado do Postgres nestes dados. "Nestes dados" é limite real: `silver.sem_acento` deixa `Ñandu Ýdalir` intacto, onde `unaccent` dá `Nandu Ydalir`, e `silver.iniciais` dá `Caixa-d'água`, onde `initcap` dá `Caixa-D'Água` (prova à parte). Confira com o seu texto antes de adotar.

A forma documentada de trocar caractere é `TRANSLATE`, a partir da 2017:

```sql
-- T-SQL has no unaccent. The binary collation matters: under a case-insensitive collation
-- TRANSLATE would map an uppercase accented letter to the first lowercase match.
CREATE OR ALTER FUNCTION silver.sem_acento (@texto nvarchar(200))
RETURNS nvarchar(200)
AS
BEGIN
    RETURN TRANSLATE(@texto COLLATE Latin1_General_100_BIN2,
                     N'áàâãäéèêëíìîïóòôõöúùûüçÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÇ',
                     N'aaaaaeeeeiiiiooooouuuucAAAAAEEEEIIIIOOOOOUUUUC');
END;
```

> Verificação: nível 3. Imagens da 2022 e da 2025, 2026-11-03: `./sq.sh dw 20_silver.sql -b`, com o arquivo em `lab/sqlserver/sql/20_silver.sql`. Execução capturada em `lab/sqlserver/saidas/2022/lab1_silver_a_mao.txt` e `lab/sqlserver/saidas/2025/lab1_silver_a_mao.txt`.

Por que `BIN2`? No padrão insensível a caixa, `TRANSLATE(N'Álvaro São João', N'áãÁÃ', N'aaAA')` devolve `alvaro Sao Joao`: o `Á` virou minúsculo. Com `COLLATE Latin1_General_100_BIN2`, devolve `Alvaro Sao Joao`. A página de `TRANSLATE` só diz "always SC collation aware", então isso é comportamento observado, não documentado. Listas de tamanhos diferentes dão erro, o 9828, número que vem da execução.

> Verificação: nível 3. Imagem da 2022, 2026-11-04: `./sq.sh dw 60_texto_e_collation.sql`. Valores desta seção, fora os de prova à parte, em `lab/sqlserver/saidas/2022/lab6_texto_e_collation.txt`; igual em `lab/sqlserver/saidas/2025/lab6_texto_e_collation.txt`.

As 32 linhas não exercitam essa collation, porque nenhuma maiúscula acentuada passa pela função nesses dados. Quem testa é a etapa de texto e collation do Lab 8.

**Duas collations no mesmo JOIN**

Comparar duas colunas de collations diferentes é erro 468:

```text
Cannot resolve the collation conflict between "SQL_Latin1_General_CP1_CI_AS" and "Latin1_General_CI_AS" in the equal to operation.
```

> Verificação: nível 3. Imagem da 2022, 2026-11-04, `lab/sqlserver/saidas/2022/lab6_texto_e_collation.txt`. O número 468 vem da execução: a página de `COLLATE` não fala de conflito.

`COLLATE` na expressão resolve, como em `ON #a.c = #b.c COLLATE Latin1_General_CI_AS`. Coluna contra literal não dá erro (prova à parte). Inferência: esse erro é o que se espera ao juntar um ERP com um banco novo em outra collation. Critério da mentoria: leia a collation do ERP antes de criar o banco da silver, e decida de propósito.

##### 17.4 Data: a carga que não aborta

"Uma data inválida derruba a carga?" Com `TRY_CONVERT`, não. É a vantagem, e é o risco.

**Como funciona na prática**

`TRY_CONVERT` com estilo 103, dia/mês/ano, devolve `NULL` em data inválida: `N'31/02/2026'` vira nulo, onde `CONVERT` dá erro 241. A carga segue, e quem não conta perde a linha em silêncio. Conte o texto que virou nulo.

Três surpresas:

- **Não salva conversão proibida.** Inteiro para `date` é erro 529. Inteiro para `datetime` é permitido, e `TRY_CONVERT(datetime, 46000)` devolve 2025-12-11 sem erro (prova à parte).
- **O estilo 103 não valida o formato.** Aceita `'20261020'`, `'20-10-2026'`, `'20.10.2026'` e `'Oct 20 2026'`. Dá `NULL` em `'20/10/26'` e `'2026-10-20'`, então ano de dois dígitos cai no mesmo nulo calado da data inválida (prova à parte).
- **Texto vazio não vira `NULL`.** Em `date` dá 1900-01-01, em `int` dá 0, e só em `numeric` dá `NULL`. A documentação registra o caso só para `numeric` e `decimal`. Em `date` e `int`, é comportamento observado.

A silver usa `NULLIF(TRIM(x), N'')` por causa disso. Cobre vazio e espaços. Não cobre tab:

```sql
SELECT caso,
       TRY_CONVERT(date, NULLIF(TRIM(texto), N''), 103) AS nullif_trim,
       TRY_CONVERT(date, NULLIF(TRIM(NCHAR(9) + NCHAR(160) + N' ' FROM texto), N''), 103) AS trim_com_lista
FROM (VALUES (1, N'vazio', N''),
             (2, N'espacos', N'   '),
             (3, N'tab', NCHAR(9)),
             (4, N'tab_e_espaco', NCHAR(9) + N' '),
             (5, N'espaco_duro', NCHAR(160)),
             (6, N'valor_real', N'20/10/2026'),
             (7, N'valor_real_com_tab', NCHAR(9) + N'20/10/2026' + NCHAR(160))) AS casos(ordem, caso, texto)
ORDER BY ordem;
```

```text
caso|nullif_trim|trim_com_lista
----|-----------|--------------
vazio|NULL|NULL
espacos|NULL|NULL
tab|1900-01-01|NULL
tab_e_espaco|1900-01-01|NULL
espaco_duro|NULL|NULL
valor_real|2026-10-20|2026-10-20
valor_real_com_tab|NULL|2026-10-20
```

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 69_datas_com_tab.sql`. Saída copiada de `lab/sqlserver/saidas/2022/lab15_datas_com_tab.txt`; igual em `lab/sqlserver/saidas/2025/lab15_datas_com_tab.txt`. Os outros valores desta seção, fora os de prova à parte, saem de `./sq.sh dw 61_datas_em_texto.sql`, em `lab/sqlserver/saidas/2022/lab7_datas_em_texto.txt`.

Os dados do laboratório não têm tab, por isso a silver dele usa a forma curta. Os seus podem ter. Critério da mentoria: se a origem aceita texto digitado à mão, use `TRIM` com lista, e trate 1900-01-01 na silver como sintoma.

**O equívoco comum**

"Meu `CAST` funciona aqui." Sem estilo, data em texto depende da sessão. `'02/03/2026'` dá 3 de fevereiro em `mdy`, padrão do `us_english`, e 2 de março em `dmy` ou com `SET LANGUAGE Brazilian`, sem erro. Sob `dmy`, `'2026-02-03'` é 3 de fevereiro em `date` e `datetime2`, e 2 de março em `datetime`.

Com estilo explícito e data só em números, a sessão não interfere. Mês por extenso segue o idioma: com estilo 103, `'Oct 20 2026'` dá 2026-10-20 em `us_english` e `NULL` em `Brazilian` (prova à parte). Critério da mentoria: estilo explícito e tipo `date`.

##### 17.5 Fuso: o nome muda, a armadilha não

"`America/Sao_Paulo` funciona aqui?" Não. Nem `-03:00`: os dois dão erro 9820.

**O que é**

Os nomes de fuso em T-SQL são os do Windows, não os da IANA, e ficam listados em `sys.time_zone_info`, também no contêiner Linux. O de Brasília é `E. South America Standard Time`, e a documentação de fuso no Linux mapeia `America/Sao_Paulo` para ele. Nenhum nome da lista tem barra. Cruzada com os nomes do Postgres, só `UTC` coincide (prova à parte).

`AT TIME ZONE` em `datetime` ou `datetime2` supõe que o valor já está no fuso pedido e só aplica o deslocamento. Em `datetimeoffset`, converte. Por isso, de UTC para Brasília, encadeie os dois.

**Como funciona na prática**

```sql
SELECT x AS origem_utc,
       CAST(x AT TIME ZONE N'UTC' AT TIME ZONE N'E. South America Standard Time' AS datetime2(0)) AS certo,
       x AT TIME ZONE N'E. South America Standard Time' AT TIME ZONE N'UTC' AS direcao_errada_em_utc,
       CAST(CAST(x AT TIME ZONE N'UTC' AT TIME ZONE N'E. South America Standard Time' AS datetime2(0))
            AT TIME ZONE N'UTC' AT TIME ZONE N'E. South America Standard Time' AS datetime2(0)) AS convertido_duas_vezes,
       CAST(x AT TIME ZONE N'UTC' AT TIME ZONE N'E. South America Standard Time'
            AT TIME ZONE N'E. South America Standard Time' AS datetime2(0)) AS repetido_sem_perder_o_deslocamento
FROM (VALUES (CAST('2026-10-21 00:30' AS datetime2(0)))) AS t(x);
```

```text
origem_utc|certo|direcao_errada_em_utc|convertido_duas_vezes|repetido_sem_perder_o_deslocamento
----------|-----|---------------------|---------------------|----------------------------------
2026-10-21 00:30:00|2026-10-20 21:30:00|2026-10-21 03:30:00 +00:00|2026-10-20 18:30:00|2026-10-20 21:30:00
```

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 22_fuso.sql`. Saída copiada de `lab/sqlserver/saidas/2022/lab2_fuso_e_datas.txt`; na 2025, muda só a contagem de zonas, de 141 para 144.

O certo é 21:30 do dia 20, e o atendimento muda de dia. A direção errada dá 03:30 UTC. A conversão dupla dá 18:30. São os mesmos valores do laboratório em Postgres. A última coluna mostra o detalhe: a conversão dupla só aparece quando o deslocamento se perde no meio.

**O equívoco comum**

"Então eu subtraio 3 horas." Não. Com o nome, o deslocamento é -2 h em 2018-12-01, com horário de verão, e -3 h em 2019-12-01 e em 2026-12-01. Bate com o Postgres.

Hora local em troca de horário segue a regra da documentação: 2018-11-04 00:30, que não existiu, vira 01:30 -02:00, e aí a hora muda. Já 2019-02-16 23:30, que existiu duas vezes, fica com -02:00. De hora local para UTC na hora repetida, os motores divergem: 01:30 UTC no T-SQL e 02:30 UTC no Postgres (prova à parte). Conversão por instante, em `datetimeoffset`, separa as duas 23:30. Se o seu histórico atravessa essas datas, converta por instante.

##### 17.6 Nulo: `ISNULL` trunca

"`ISNULL` e `COALESCE` não fazem a mesma coisa?" Não.

```sql
DECLARE @curto varchar(2) = NULL;
SELECT ISNULL(@curto, 'desconhecido') AS com_isnull, COALESCE(@curto, 'desconhecido') AS com_coalesce;
```

```text
com_isnull|com_coalesce
----------|------------
de|desconhecido
```

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 62_nulos.sql`. Saída copiada de `lab/sqlserver/saidas/2022/lab8_nulos.txt`; igual na 2025.

`ISNULL` usa o tipo do primeiro argumento e corta o rótulo, sem erro. `COALESCE` usa o tipo de maior precedência. Três cuidados ficam, além do critério do capítulo 7:

- **Tipo misturado quebra tarde.** `COALESCE` de `int` com texto dá erro 245 quando o valor chega à conversão. `COALESCE(CAST(1 AS int), N'desconhecido')` devolve 1 sem erro (prova à parte). A carga passa no teste e quebra quando aparece o nulo.
- **`CASE` sem `ELSE` devolve `NULL`.** No laboratório, `estornado` sai `NULL` sem `ELSE` e `desconhecido` com ele (`lab/sqlserver/saidas/2022/lab8_nulos.txt`).
- **`UNIQUE` aceita um só nulo por coluna**, ao contrário do Postgres, e a mesma DDL se comporta diferente com chave nula. Em chave composta, a regra vale para a combinação. Isso vem da documentação, nível 1, sem execução aqui.

##### 17.7 Duplicata: sem `DISTINCT ON` nem `QUALIFY`

"Como deixo uma linha por chave?" Escreva o grão primeiro: uma linha é um item de pedido, com a chave `pedido_id` e `item_seq`. Depois numere e filtre por fora:

```sql
WITH ultima_carga AS (
    SELECT pedido_id, item_seq, quantidade, preco_unitario,
           ROW_NUMBER() OVER (PARTITION BY pedido_id, item_seq ORDER BY _carregado_em DESC) AS ordem
    FROM bronze.itens_pedido
)
SELECT pedido_id, COUNT(*) AS linhas, SUM(quantidade * preco_unitario) AS soma
FROM ultima_carga
WHERE ordem = 1 AND pedido_id = 104
GROUP BY pedido_id;
```

```text
pedido_id|linhas|soma
---------|------|----
104|2|310.90
```

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 63_dedup.sql`. Saída copiada de `lab/sqlserver/saidas/2022/lab9_dedup.txt`; igual na 2025.

Sem deduplicar, a carga dupla do pedido 104 soma 621,80. Com `ROW_NUMBER`, 310,90. O que não passa: `DISTINCT ON` é erro 156. `QUALIFY` é erro 102, e a documentação o restringe ao Fabric Data Warehouse. `ROW_NUMBER` no `WHERE` é erro 4108. Tabela derivada e `SELECT TOP (1) WITH TIES ... ORDER BY ROW_NUMBER() OVER (...)` dão o mesmo (prova à parte).

**O equívoco comum**

"Ordenei por data, a escolha é estável." Só sem empate. `ROW_NUMBER` é não determinístico quando o `ORDER BY` empata. O laboratório não exercita isso, porque a carga dupla tem 2 instantes distintos. Milissegundos não evitam empate dentro de uma carga: na bronze do laboratório principal, em Postgres, as 13 linhas de `itens_pedido`, gravadas num só `INSERT`, têm um só `_carregado_em` (seção 6.5). Critério da mentoria: chave repetida no mesmo lote pede coluna de desempate.

##### 17.8 Recarga segura

"Se a recarga falhar no meio, o que sobra da silver?" Depende de como você escreve e de como você chama.

**`MERGE`: chave repetida no lote**

| Caso, com a chave repetida no lote | Resultado |
|---|---|
| Já existe no alvo, e `WHEN MATCHED` atualiza a mesma linha duas vezes | Erro 8672 |
| Nova, com `PRIMARY KEY` no alvo | Erro 2627 |
| Nova, com `UNIQUE INDEX` no alvo | Erro 2601 (prova à parte) |
| Nova, sem chave no alvo | Grava as duas, sem erro |
| Já existe, sem `WHEN MATCHED`, ou com condição que deixa passar uma linha | Sem erro (prova à parte) |

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 64a_merge_chave_repetida.sql`. Saída em `lab/sqlserver/saidas/2022/lab10_merge_e_recarga.txt`; igual na 2025.

Ou seja, o resultado depende do alvo e da cláusula, no mesmo padrão do Postgres (capítulo 14). Sem ponto e vírgula no fim, é erro 10713. O conserto é deduplicar a fonte antes, no próprio grão, com a CTE da seção 17.7 na frente do `MERGE`. O arquivo do laboratório traz essa forma (`lab/sqlserver/sql/64a_merge_chave_repetida.sql`, saída em `lab/sqlserver/saidas/2022/lab10_merge_e_recarga.txt`).

A documentação do `MERGE` avisa: em escala, ele pode trazer problemas complicados de concorrência, e pede teste completo antes de produção. Filtrar o alvo no `ON` pode dar resultado errado. E `INSERT`, `UPDATE` e `DELETE` separados podem ser melhores sob concorrência alta. Não comparamos em tempo, pelos termos da seção 17.1.

**`DELETE` e `INSERT`: as duas travas**

A tabela começa com 3 linhas boas. A recarga repete a chave 1 no meio:

```sql
-- Same reload, now with XACT_ABORT: the first run-time error ends the batch and rolls everything back.
SET XACT_ABORT ON;
BEGIN TRANSACTION;
DELETE FROM silver.recarga_demo;
INSERT INTO silver.recarga_demo VALUES (1, 11.00);
INSERT INTO silver.recarga_demo VALUES (1, 99.00);
INSERT INTO silver.recarga_demo VALUES (2, 22.00);
COMMIT;
GO
```

| `SET XACT_ABORT ON` | `sqlcmd -b` | Saída | A tabela no fim |
|---|---|---|---|
| Não | Não | 0 | 2 linhas: carga parcial |
| Não | Sim | 1 | 2 linhas: carga parcial, porque o `COMMIT` do lote roda |
| Sim | Não | 0 | 3 linhas: estado anterior |
| Sim | Sim | 1 | 3 linhas: estado anterior |

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 64d_recarga_com_xact_abort.sql -b` e as outras três combinações. Saídas em `lab/sqlserver/saidas/2022/lab10_merge_e_recarga.txt`; igual em `lab/sqlserver/saidas/2025/lab10_merge_e_recarga.txt`.

Vamos ler a tabela. `XACT_ABORT` cuida do dado, e `-b` avisa quem chamou. Inferência: com saída 0, o orquestrador segue em frente sobre uma silver que pode estar pela metade.

**O que escapa das duas travas**

| Como falha | Saída | A tabela no fim |
|---|---|---|
| `RAISERROR` de severidade 16, com as duas travas | 1 | 2 linhas: o `COMMIT` roda |
| `THROW`, com as duas travas | 1 | 3 linhas: estado anterior |
| `TRY/CATCH` que engole o erro, com as duas travas | 0 | 3 linhas, e quem chamou não sabe |
| Vários lotes, com `XACT_ABORT` e sem `-b` | 0 | O lote seguinte grava fora de transação: a linha 4 entrou |

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 68a_recarga_raiserror.sql -b` e seguintes. Saídas em `lab/sqlserver/saidas/2022/lab14_erro_na_recarga.txt`; igual em `lab/sqlserver/saidas/2025/lab14_erro_na_recarga.txt`.

A documentação de `RAISERROR` diz que ele não obedece a `SET XACT_ABORT`. Por isso o par não equivale ao `psql` com `ON_ERROR_STOP` e `--single-transaction`, que no nosso teste sai com 3 e preserva o estado anterior (nível 3, psql 16.15, 2026-11-04, `lab/saidas/lab9_psql_erro.txt`). O par protege contra erro de execução do motor e contra `THROW`. Só isso.

Critério da mentoria: `SET XACT_ABORT ON`, um lote só, `sqlcmd -b`, `THROW` para falha de validação, e confira o estado da tabela depois.

**Reconstruir a tabela inteira**

`DROP TABLE` e `SELECT INTO` entram em transação. Com falha depois do `DROP`, a tabela antiga continua lá: é o que a silver do laboratório usa (`lab/sqlserver/sql/20_silver.sql`, com `BEGIN TRANSACTION`, `DROP TABLE`, `SELECT ... INTO` e `COMMIT`). `TRUNCATE` com `ROLLBACK` preserva a linha, e `CREATE DATABASE` em transação dá erro 226 (prova à parte). `DROP TABLE IF EXISTS` pede 2016, e `CREATE OR ALTER VIEW` pede 2016 SP1.

Se você tem view sobre a tabela, atenção. View criada sem `SCHEMABINDING` precisa de `sp_refreshview` quando a tabela de baixo muda de forma que afete a definição. Senão, pode devolver resultado inesperado. Leitura da mentoria: é um risco silencioso do degrau de views. Isso vem da documentação, nível 1.

##### 17.9 Chave: `IDENTITY` truncada e `HASHBYTES`

"Por que a gold não usa `IDENTITY`?" Por causa da recarga.

**O equívoco comum**

`IDENTITY` não garante unicidade nem valores seguidos, e o valor se perde no `ROLLBACK`. `SEQUENCE` é objeto próprio, compartilhável entre tabelas e fora da transação. Vamos ver o que acontece ao truncar e recarregar a dimensão em outra ordem:

```text
momento|sk_na_fato|produto_que_a_chave_aponta
-------|----------|--------------------------
antes|4|40

momento|sk_na_fato|produto_que_a_chave_aponta
-------|----------|--------------------------
depois|4|20
```

> Verificação: nível 3. Imagem da 2022, 2026-11-03: `./sq.sh dw 65_chave_substituta.sql`. Saída copiada de `lab/sqlserver/saidas/2022/lab11_chave_substituta.txt`; igual na 2025.

A fato passou a apontar para outro produto, sem erro. `DELETE` não reinicia o contador, `TRUNCATE` reinicia, e é isso que produz a troca (prova à parte). Sem truncar, com `NOT EXISTS`, a chave fica igual. Com hash, também, por construção, porque o hash só depende do id, e não da ordem de carga. Na gold, ele junta o id e o início da vigência, e a mesma versão volta com a mesma chave.

**Como funciona na prática**

```sql
SELECT CONVERT(char(64), HASHBYTES('SHA2_256', CONCAT(v.produto_id, '|', CONVERT(char(10), v.valido_de, 23))), 2) AS produto_sk,
```

> Verificação: nível 3. Imagens da 2022 e da 2025, 2026-11-03: `./sq.sh dw 30_gold.sql -b`. Linha de `lab/sqlserver/sql/30_gold.sql`; execução capturada em `lab/sqlserver/saidas/2022/lab3_gold_estrela_e_fan_out.txt` e `lab/sqlserver/saidas/2025/lab3_gold_estrela_e_fan_out.txt`.

O hash é critério da mentoria, explicado no capítulo 12, ao custo de 64 caracteres por chave. Dimensão persistente com carga incremental pede inteiro gerado pelo banco, sem truncar. Venda sem versão vai para o membro `'-1'`, e o laboratório tem 0 vendas nele. O que olhar em T-SQL:

- **Algoritmo.** Desde a 2016, todo algoritmo de `HASHBYTES` fora `SHA2_256` e `SHA2_512` está preterido. O MD5 ainda roda, sem erro e sem aviso.
- **Bytes.** `HASHBYTES('MD5', '1')` e `HASHBYTES('MD5', N'1')` dão valores diferentes, e só o `varchar` coincide com o MD5 do texto em ASCII. Com acento, `'ã'` em `varchar` difere entre CP1252 e UTF-8 (prova à parte).
- **Separador.** `CONCAT(1, 23)` e `CONCAT(12, 3)` colidem sem ele. Como `CONCAT` troca `NULL` por vazio, nem o separador distingue `NULL` de texto vazio (prova à parte).
- **Conferência.** O valor da chave difere do `md5` do Postgres. A conferência entre motores compara contagem e receita, não o valor da chave.

##### 17.10 Réplica e tabela temporal

"Posso montar a silver na réplica do ERP?" Em grupo de disponibilidade Always On, não.

**Réplica**

A seção 4.5 já trouxe o que a documentação diz. Secundário legível (readable secondary) não aceita mudança de esquema nem de dado. Outros bancos de leitura e escrita da mesma instância aceitam, inclusive `tempdb`. Grupo de disponibilidade básico, só da edição Standard, nem permite leitura no secundário.

Leitura da mentoria: por isso a silver não mora nele, e sim num banco próprio. Isso é documentação, nível 1, e trata só dessa tecnologia. Pergunte ao DBA qual réplica você tem, porque a receita depende disso.

**Tabela temporal**

"A tabela temporal não resolve o preço que muda?" Pode ser alternativa à foto, e nós não a testamos. A seção 11.3 a pôs na árvore do preço, com os três fatos que pesam na decisão: ela grava uma linha no histórico a cada modificação, mesmo sem mudança de valor. Não aceita `TRUNCATE` com versionamento ligado. E registra a vigência em UTC. Inferência: num ERP cuja tarefa noturna toca todas as linhas, o histórico cresce sem mudança real. Isso também é só documentação.

##### 17.11 O que não testamos

"Isso garante que vai rodar no meu banco?" Não. Veja o que ficou de fora:

- **Windows, Power Query e monitor de ERP.** Nada rodou.
- **Abaixo da 2022.** As versões mínimas vêm da documentação. Compatibilidade 140 na 2022 deu o mesmo (prova à parte), o que não prova a 2017.
- **Grupo de disponibilidade.** Não foi montado. O `erp` é um banco comum.
- **`dbt run`.** O `dbt-sqlserver` ficou só em resolução de dependências, e `dbt debug` também não rodou. O que a documentação do adaptador diz, de quem mantém aos limites, e como decidir estão na seção 16.8.
- **Desempenho.** Nada medido, pelos termos da seção 17.1.

> Verificação: nível 2 na resolução. `uv` 0.11.13, Python 3.13, `dbt-core` 1.12.6 resolveu `dbt-sqlserver` 1.12.2, 2026-11-03. Saída em `lab/sqlserver/saidas/dbt_sqlserver_resolucao.txt`. Fixe a versão num arquivo de lock: a resolução mudou no mesmo dia.

Entre a 2022 e a 2025, a diferença apareceu em outro lugar. `REGEXP_REPLACE`, `||` e `CURRENT_DATE` rodam na 2025, mesmo com banco em compatibilidade 160 (prova à parte), e dão erro na 2022. A compatibilidade padrão de banco novo é 160 na 2022 e 170 na 2025. Com `StandardDeveloper`, mudam só o nome da edição e o código de `EngineEdition`, de 3 para 2. Saídas em `lab/sqlserver/saidas/diferencas_2022_2025.txt` e `lab/sqlserver/saidas/diferencas_2025_enterprise_standard.txt`. Se a sua produção é mais antiga que o seu laboratório, escreva para a mais antiga (critério da mentoria).

**Como inspecionar**

O seu banco tem versão, edição e collation próprias, e nós não as conhecemos. Leia antes de copiar. Troque os nomes dos bancos pelos seus:

```sql
SET NOCOUNT ON; SELECT @@VERSION; SELECT SERVERPROPERTY('Edition'); SELECT SERVERPROPERTY('Collation')
SET NOCOUNT ON; SELECT name, collation_name, compatibility_level FROM sys.databases WHERE name IN ('erp', 'dw') ORDER BY name
```

> Verificação: nível 3. Imagens da 2022 e da 2025, 2026-11-03, dentro de `./roteiro.sh 2022` e de `./roteiro.sh 2025`. Saídas em `lab/sqlserver/saidas/2022/lab0_ambiente.txt` e `lab/sqlserver/saidas/2025/lab0_ambiente.txt`, que diferem na versão, na edição e na compatibilidade.

Começar com SQL à mão, como no Lab 8, é caminho válido também aqui. O tratamento agora você escreve nos dois bancos. Falta a pergunta que vem antes dele: de onde vem o número que você quer reproduzir? É o próximo capítulo.

#### 18. De onde vem este número: definição e linhagem

"O faturamento do relatório do sistema não bate com o meu. De onde ele vem?" Quem cruza um relatório de sistema com a própria planilha cedo ou tarde faz essa pergunta. Este capítulo dá o caminho para responder sem pesar a produção e sem permissão de ler as tabelas. E termina num registro curto, para a pergunta não voltar no mês seguinte. A frase guia é: antes do SQL, decida o que uma linha significa. Aqui ela ganha um par: antes de discutir o número, escreva o que ele significa.

O exemplo é o Lab 9. Um sistema fictício gera o relatório de faturamento por loja, e descobrimos o SQL de fora, em Postgres e em SQL Server, com dados sintéticos. O limite vem logo: rodou em Linux, em contêiner. Nada rodou em Windows, no Power Query nem no monitor de um ERP. Não sabemos a versão, a edição nem a tecnologia de réplica do seu banco, e parte da receita depende disso.

##### 18.1 Duas perguntas que parecem uma

"O número está errado, ou é outro número?"

**O que é**

A definição do número diz o que ele significa, com regra, grão e dono. É decisão de negócio. A linhagem diz como o dado se move, onde é transformado e onde é consumido. É rastro técnico. Essa definição de linhagem é de um fornecedor, a dbt Labs, e serve para reduzir a análise de causa raiz e os efeitos inesperados de uma mudança feita antes no caminho.

**O equívoco comum**

Achar que a linhagem encerra a discussão. Critério da mentoria: sem a definição, a linhagem só mostra como o erro foi calculado.

Quem decide é o dono do número. Na pesquisa de comunidade de Joe Reis publicada em 2026-02-20 (1.101 respostas, múltipla escolha), 51% citaram falta de dono claro entre as dores da modelagem, e 19% apontaram a ferramenta. Leitura da mentoria: não é amostra representativa, e o post agradece a um fornecedor de ferramenta de modelagem pela parceria. É sinal, não medida.

##### 18.2 O caminho em quatro passos

"Preciso pedir acesso ao banco de produção para isso?"

**Como funciona na prática**

Para começar, não. Critério da mentoria, do que pede menos para o que pede mais:

1. Pergunte onde o relatório roda: primário ou réplica, com qual login ou aplicação.
2. Leia o que já está ligado, sem mudar nada: catálogo, `pg_stat_statements` ou Query Store.
3. Se faltar a consulta ou o valor, capture por pouco tempo, com filtro.
4. Do SQL capturado, vá pelo catálogo até as tabelas de origem e registre a definição.

Se o seu sistema tem um monitor de consultas, ele ajuda no passo 2. Nenhum monitor de ERP foi testado aqui. Confira se ele mostra o comando inteiro, com que valores e para quem. Os quatro passos pedem só SQL à mão, sem projeto nenhum.

##### 18.3 No Postgres: o que já está guardado

"Preciso ligar alguma coisa para ver o que o relatório rodou?"

**O que é**

Talvez não. Cada fonte conta uma parte. Literal, na tabela, é o valor escrito no texto do comando.

| Fonte | O que mostra | Limite |
|---|---|---|
| `pg_stat_statements`, módulo de estatísticas de comandos | texto normalizado, papel, banco, contagem | sem aplicação, host, plano nem momento de cada execução; sobreviveu a reinício limpo e sumiu em queda |
| `pg_stat_activity`, visão das sessões | o comando de agora, ou o último de sessão aberta, com o literal | é uma foto: sessão encerrada não deixa linha, e texto maior que `track_activity_query_size` vem cortado |
| Log de consultas | o texto com o literal, e o parâmetro enviado à parte (bind) em `DETAIL` | com `log_min_duration_statement`, o comando de dentro de função não aparece |
| `auto_explain`, plano no log | com `log_nested_statements`, o comando de dentro da função e um plano com as tabelas por trás da view | exige superusuário ou `SET` nos parâmetros |
| Catálogo: `pg_get_viewdef`, `pg_depend` | definição da view, tabelas e colunas de que ela depende | corpo em PL/pgSQL não gera dependência, função `BEGIN ATOMIC` gera; `information_schema.view_table_usage` filtra por dono e devolveu zero linhas ao papel de fora |

**Como inspecionar**

Comece pelo `pg_stat_statements`. Confira se ele está ligado: o módulo exige `shared_preload_libraries`, e isso pede reinício do servidor para ligar ou desligar. Se não estiver, o passo 2 vira pedido ao DBA.

```sql
-- What pg_stat_statements kept for the application role.
SELECT r.rolname AS papel, s.queryid, s.calls, s.rows, s.toplevel,
       left(regexp_replace(s.query, '\s+', ' ', 'g'), 150) AS query
FROM pg_stat_statements s
JOIN pg_roles r ON r.oid = s.userid
WHERE r.rolname = 'app_relatorio'
ORDER BY s.toplevel DESC, query;
```

```text
     papel     |       queryid        | calls | rows | toplevel |                                                          query                                                           
---------------+----------------------+-------+------+----------+--------------------------------------------------------------------------------------------------------------------------
 app_relatorio |  6373311547144384952 |     2 |    3 | t        | SELECT dia, sum(valor_item) AS total FROM relatorios.vw_faturamento_itens WHERE dia >= DATE $1 GROUP BY dia ORDER BY dia
 app_relatorio | -1234613963579190824 |     2 |    5 | t        | SELECT loja, faturamento FROM relatorios.faturamento_por_loja($1, $2)
 app_relatorio | -3418423842587297862 |     2 |    2 | t        | SELECT pedido_id, valor_item FROM relatorios.vw_faturamento_itens WHERE trim(cliente) = $1
(3 rows)
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03, dentro de `lab/linhagem/`: `bin/pg postgres admin_lab lab -f /cenario/ver_statements.sql`. Saída copiada de `lab/linhagem/saidas/pg_02_statements.txt`.

O relatório rodou duas vezes, com `'Cliente A'` e `'Cliente E'`, e virou uma linha só: `calls = 2`, `trim(cliente) = $1`. Repare no que falta. O texto cita uma view e uma função, e a regra não aparece. No padrão, `track = top`, só a chamada da função entra. Com `track = all`, o comando de dentro dela aparece, com `toplevel = false`.

Vá então ao catálogo. Rodamos com um papel sem `GRANT` nos schemas:

```sql
-- Definition of the view.
SELECT pg_get_viewdef(c.oid, true) AS definicao
FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'relatorios' AND c.relname = 'vw_faturamento_itens';
```

```text
                         definicao                          
------------------------------------------------------------
  SELECT p.id AS pedido_id,                                +
     p.loja_id,                                            +
     l.nome AS loja,                                       +
     p.cliente,                                            +
     p.criado_em::date AS dia,                             +
     i.quantidade::numeric * i.preco_unitario AS valor_item+
    FROM erp.pedidos p                                     +
      JOIN erp.itens_pedido i ON i.pedido_id = p.id        +
      JOIN erp.lojas l ON l.id = p.loja_id                 +
   WHERE lower(TRIM(BOTH FROM p.status)) = 'pago'::text;
(1 row)
```

```text
ERROR:  permission denied for schema relatorios
```

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03: `bin/pg postgres monitor_lab lab -f /cenario/catalogo.sql` e `bin/pg postgres monitor_lab lab -c "SELECT count(*) FROM relatorios.vw_faturamento_itens;"`. Trechos de `lab/linhagem/saidas/pg_05_catalogo.txt`. Consulta em `lab/linhagem/postgres/catalogo.sql`.

Achamos a regra, e o mesmo papel foi recusado ao ler a view. Ler a definição não pediu acesso aos dados.

Agora a pergunta do começo tem resposta. Imagine que a sua planilha filtra `status = 'pago'`. Os pedidos gravados como `PAGO` e ` Pago ` contam no relatório e ficam fora da planilha. No cenário sintético do Lab 9, há um de cada, e os dois somam 180,00 em itens (`lab/linhagem/postgres/00_cenario.sql`).

Medir essa diferença no total pede ler os dados, então vem por último e com quem tem acesso:

```text
 status_igual_pago | status_normalizado 
-------------------+--------------------
            656.10 |             836.10
(1 row)

 pedido_id | status_como_veio | valor_itens 
-----------+------------------+-------------
       101 | [PAGO]           |      120.00
       109 | [ Pago ]         |       60.00
(2 rows)
```

> Verificação: nível 3, `postgres:16.15-alpine`, 2026-11-04: `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/78_fatos_da_carga.sql`, fim de `lab/saidas/lab9_fatos_da_carga.txt`. A medida foi feita no laboratório principal, que tem as mesmas 10 linhas de pedidos e 13 de itens do cenário do Lab 9. O Lab 9 não rodou para esta conta.

Os 180,00 não são erro de soma. São duas definições. Qual vale? Quem responde é o dono do número.

**Quando falta a consulta ou o valor**

O passo 3 pede captura curta. Um caminho estreito é o log por papel: `ALTER ROLE app_relatorio SET log_min_duration_statement = 0;`. Vale para as sessões novas desse papel, sem reiniciar, e sai com `RESET`. Quem faz é superusuário ou papel com privilégio além de `SET`. No laboratório, outro papel ficou de fora. A amostragem existe, mas é aleatória: 200 comandos com taxa 0,1 geraram cerca de 20 linhas, e o número muda a cada execução.

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03. Comandos e saídas em `lab/linhagem/saidas/pg_03_log.txt` e `lab/linhagem/saidas/pg_04_auto_explain.txt`.

**O custo**

A documentação não dá número geral de custo do `pg_stat_statements`. Diz que a memória é proporcional a `pg_stat_statements.max` e é consumida com o módulo carregado, mesmo com `track = none`, e que `track_planning` pode ter penalidade perceptível. Do `auto_explain`, avisa que `log_analyze` pode ter impacto extremamente negativo.

No laboratório, com `pgbench` somente leitura numa máquina compartilhada e o módulo carregado em todos os cenários, a base variou cerca de 30% entre rodadas. O `track = top` ficou dentro desse ruído, e registrar todo comando em log ficou abaixo da base da mesma rodada nas três. Isso não prevê a sua produção e não vira regra (`lab/linhagem/saidas/pg_08_custo_laboratorio.txt`).

##### 18.4 No SQL Server: Query Store, Extended Events e catálogo

"E se o sistema roda em SQL Server?"

**O que é**

| Fonte | O que mostra | Limite |
|---|---|---|
| Query Store | texto, plano e contagens, por banco | sem coluna de login, aplicação, usuário ou host; em queda, o texto ficou e os contadores voltaram atrás |
| Extended Events (eventos estendidos), com sessão filtrada | o SQL com os valores, inclusive comandos de dentro da procedure e SQL dinâmico montado | é preciso criar a sessão; módulo cifrado vem como `-- Encrypted text`; parar a sessão descarta o `ring_buffer` e mantém o arquivo |
| `sys.dm_exec_query_stats` | o que está no cache de planos | procedure `WITH RECOMPILE` não apareceu, cifrada vem com texto `NULL`, e as linhas do relatório sumiram depois de `DBCC FREEPROCCACHE` |
| `sys.dm_exec_requests` | o que está rodando no instante | terminou, sumiu |
| Catálogo: `OBJECT_DEFINITION`, `sys.sql_expression_dependencies`, `sys.dm_sql_referenced_entities` | definição, tabelas e, na última, colunas | a procedure para na view, e chegar às tabelas pede um segundo passo |

**Como inspecionar**

Primeira pergunta: o Query Store está ligado nesse banco? Ele vem desligado por padrão até o SQL Server 2019 e ligado em `READ_WRITE` para banco novo a partir do 2022. Num banco criado sem opção no 2022 CU27, o modo de captura observado foi `AUTO`, com retenção de 30 dias. A documentação se contradiz sobre esse modo, e a execução só resolve o conflito para esse caso. O 2019 não foi testado, e banco migrado ficou só na documentação.

O modo importa. Em `AUTO`, consulta avulsa (ad hoc) leve e pouco repetida fica de fora, e uma pesada entra na primeira execução. O limiar é interno e pode mudar. Então "não está no Query Store" não prova que não rodou. Com `QUERY_CAPTURE_MODE = ALL`, o relatório inteiro entrou, inclusive o SQL dinâmico. É mudança de configuração do banco: quem decide é o DBA.

```text
query_id|objeto|parametrizacao|cifrado|execucoes|texto
--------|------|--------------|-------|---------|-----
19|(ad hoc)|User|0|1|(@P1 date)SELECT dia, SUM(valor_item) AS total FROM relatorios.vw_faturamento_itens WHERE dia >= @P1 GROUP BY dia ORDER BY dia
20|(ad hoc)|None|0|1|SELECT pedido_id, valor_item FROM relatorios.vw_faturamento_itens WHERE TRIM(cliente) = N'Cliente A'
12|faturamento_cifrado|None|1|2|** Encrypted Text **
9|faturamento_por_loja|None|0|3|(@inicio date,@fim date)SELECT TRIM(v.loja) AS loja, CAST(SUM(v.valor_item) AS numeric(14, 2)) AS faturamento     FROM relatorios.vw_faturamento_itens AS v     WHERE
```

> Verificação: nível 3. `mcr.microsoft.com/mssql/server:2022-CU27-GDR1-ubuntu-22.04`, edição Developer, 2026-11-03, dentro de `lab/linhagem/`: `bin/ms sa -i /scripts/30_qs_ler.sql`, depois de `QUERY_CAPTURE_MODE = ALL`. Trecho de `lab/linhagem/saidas/mssql_04_query_store.txt`. Os scripts de SQL Server não selecionam duração nem CPU.

O plano guardado ajuda mais que o texto. Ele traz as tabelas de origem mesmo quando o comando só cita a view, porque o otimizador expande view não indexada antes de gerar o plano. View indexada aparece como tabela. No laboratório, os planos de `faturamento_por_loja` e até da `faturamento_cifrado`, cujo texto está oculto, trouxeram `erp.pedidos`, `erp.itens_pedido` e `erp.lojas` (`bin/ms sa -i /scripts/31_qs_planos.sql`, mesma saída).

O Query Store diz o que rodou, não quem rodou. Para isso existe o Extended Events. A sessão do laboratório, em `lab/linhagem/mssql/10_xe_criar.sql`, filtra por `client_app_name`, usa `sql_batch_completed`, `rpc_completed` e `sp_statement_completed`, e não tem evento de plano. Outra aplicação ficou de fora.

```text
evento|aplicacao|login|objeto|texto
------|---------|-----|------|-----
rpc_completed|erp_relatorios|app_relatorio|faturamento_por_loja|exec relatorios.faturamento_por_loja '2026-10-20','2026-10-22'
sql_batch_completed|erp_relatorios|app_relatorio|NULL|SELECT pedido_id, valor_item FROM relatorios.vw_faturamento_itens WHERE TRIM(cliente) = N'Cliente A'
```

> Verificação: nível 3. Mesma imagem e data, cliente python-tds 1.17.1: `bin/ms sa -i /scripts/11_xe_ler_arquivo.sql`. Trecho de `lab/linhagem/saidas/mssql_01_extended_events.txt`.

Três cuidados. O filtro é só o nome da aplicação, declarado pelo cliente: não separa login. Com `EXECUTE AS`, filtrar por `server_principal_name` perde eventos; para seguir quem conectou, use `session_server_principal_name`. E a atualização automática de estatísticas (`SELECT StatMan`) entrou como ruído, na primeira execução deste cenário.

E o Profiler? SQL Trace e SQL Server Profiler estão preteridos e serão removidos em versão futura. A Microsoft manda usar Extended Events, com exceção de cargas de Analysis Services. Não executamos.

Por fim, as dependências, lidas em `sys.sql_expression_dependencies`:

```text
objeto|esquema|referencia|depende_de_quem_chama
------|-------|----------|---------------------
faturamento_cifrado|relatorios|vw_faturamento_itens|0
faturamento_por_loja|relatorios|vw_faturamento_itens|0
vw_faturamento_itens|erp|itens_pedido|0
vw_faturamento_itens|erp|lojas|0
vw_faturamento_itens|erp|pedidos|0
```

> Verificação: nível 3. Mesma imagem e data: `bin/ms sa -i /scripts/40_catalogo.sql`. Trecho de `lab/linhagem/saidas/mssql_05_catalogo.txt`.

A `faturamento_dinamico` não aparece, nem nessa lista nem em `sys.dm_sql_referenced_entities`: o acesso dela mora em SQL dinâmico, e aí só a captura mostra. A `faturamento_cifrado` aparece: com `WITH ENCRYPTION`, a definição vem `NULL` em `sys.sql_modules` e em `OBJECT_DEFINITION`, mas as dependências seguem visíveis.

**O custo**

A Microsoft descreve o Extended Events como leve, com o `event_file` padrão devendo ter impacto mínimo ou nenhum. Avisa que `NO_EVENT_LOSS` pode causar problemas de desempenho detectáveis e que `query_post_execution_showplan` tem sobrecarga significativa. Não medimos. Pela seção 5 dos termos de 2022 e de 2025, vista na seção 17.1, os laboratórios de SQL Server não registram duração nem publicam comparação de desempenho.

##### 18.5 A réplica tem a própria memória

"Olhei na réplica e não achei nada. O relatório não roda?"

**O equívoco comum**

Talvez rode, em outro servidor. Na réplica física do Postgres, estatísticas de consulta, sessões e log são de cada servidor. O relatório que rodou no primário não apareceu no `pg_stat_statements` da réplica, e o que rodou na réplica não mudou o primário. O `queryid` foi igual nos dois, o que ajuda a comparar. A documentação avisa que replicação lógica não promete o mesmo.

A réplica também precisa do próprio `shared_preload_libraries`. Sem ele, consultar `pg_stat_statements` nela falha, enquanto o primário segue contando. Nela, `CREATE EXTENSION` e `ALTER ROLE` são recusados, e `ALTER SYSTEM` com reload funciona. O catálogo responde lá também: o papel sem `GRANT` leu a definição da view na réplica.

> Verificação: nível 3. `postgres:16.15-alpine`, 2026-11-03. Comandos e saídas em `lab/linhagem/saidas/pg_06_replica.txt`.

No SQL Server, não montamos grupo de disponibilidade. Que Extended Events e visões dinâmicas valem por instância é inferência da documentação. O Query Store em secundário legível é recurso à parte. No 2022, é prévia limitada, exige o trace flag 12606 (sinalizador de rastreamento), não é suportado em produção e aparece na tabela de edições só na Enterprise. No 2025, está disponível, desligado por padrão e por banco, e pede grupo de disponibilidade; a página diz que segue em prévia em todas as plataformas. Nada disso foi executado. Por isso o passo 1 vem primeiro: descubra qual é a tecnologia da sua réplica.

##### 18.6 O que pedir ao DBA ou ao fornecedor

"Não sou DBA. O que eu peço, exatamente?"

**Como funciona na prática**

Peça o mínimo, na ordem da tabela.

| Você quer | Postgres | SQL Server | O que isso abre |
|---|---|---|---|
| Ler definição e dependências | nada além de conectar | `VIEW DEFINITION` no schema lê a definição; `sys.sql_expression_dependencies` pediu `VIEW DEFINITION` no banco e `SELECT` nela | a regra, sem `SELECT` nos dados |
| Ler o que já foi guardado | `pg_read_all_stats`; sem ele, o texto de outro papel vem como `<insufficient privilege>` | `VIEW DATABASE PERFORMANCE STATE` para o Query Store; `VIEW SERVER PERFORMANCE STATE` para as visões dinâmicas | texto, literal e valor de parâmetro |
| Capturar por pouco tempo | superusuário faz `ALTER ROLE <papel> SET log_min_duration_statement = 0`, depois `RESET` | `CREATE ANY EVENT SESSION`, `ALTER ANY EVENT SESSION ENABLE` e `DISABLE`, `DROP ANY EVENT SESSION`; ler a sessão e o arquivo pede `VIEW SERVER PERFORMANCE STATE` | valores em log ou arquivo |
| Ver o comando de dentro da função | `pg_stat_statements.track = all` ou `auto_explain` | Query Store e `sp_statement_completed` | o comando interno e o plano |

> Verificação: nível 3. Imagens e data acima. `lab/linhagem/saidas/pg_02_statements.txt`, `lab/linhagem/saidas/pg_03_log.txt`, `lab/linhagem/saidas/pg_04_auto_explain.txt`, `lab/linhagem/saidas/pg_05_catalogo.txt`, `lab/linhagem/saidas/mssql_01_extended_events.txt`, `lab/linhagem/saidas/mssql_04_query_store.txt`, `lab/linhagem/saidas/mssql_05_catalogo.txt` e `lab/linhagem/saidas/mssql_06_permissoes.txt`.

Duas ressalvas. A matriz do SQL Server foi observada no 2022, e a da captura é cumulativa: o login já tinha as permissões anteriores. E a página de `query_store_query_text` pede a permissão de servidor; no teste, a de banco foi suficiente.

Se o sistema é de terceiro, critério da mentoria, leve três perguntas ao fornecedor:

- O relatório roda no primário ou na réplica, com qual login ou aplicação?
- O monitor mostra o comando inteiro, com valores? Quem mais pode ver?
- A regra mora em módulo cifrado ou em SQL dinâmico? Os dois fecham parte do caminho.

##### 18.7 Quem lê o texto lê valor

"Dei só permissão de monitoramento. Essa pessoa não vê dado nenhum, certo?"

**O equívoco comum**

Vê. Num teste à parte, sem arquivo publicado, um login só com `VIEW DATABASE PERFORMANCE STATE` e `SELECT` negado em `erp.pedidos` leu `N'Cliente A'` em `query_sql_text` e 2 planos com `ParameterCompiledValue` de 2026-10-20. O resto segue a mesma lógica:

- **Log do Postgres.** A documentação avisa que o comando registrado pode revelar dado sensível e até senha em texto puro. `log_parameter_max_length = 0` esconde o bind, não o literal.
- **`pg_stat_activity`.** Com `pg_read_all_stats`, o texto vem com o literal.
- **`pg_stat_statements`.** Em geral o valor não fica, mas isso não é garantia. A documentação avisa que ele pode aparecer, sobretudo com muita desalocação de entradas, e `COPY`, `DO` e `SET` ficam com o literal.
- **Query Store.** Guarda o texto como foi enviado quando o motor não parametriza. Comando parametrizado pelo cliente fica sem o valor. Consulta simples de uma tabela perde o literal e tem o texto reescrito, mesmo no padrão `SIMPLE`. A do relatório, com view e `TRIM`, guardou o literal; com `PARAMETERIZATION FORCED`, virou `@0`.
- **Extended Events.** Mostra os valores. A Microsoft avisa que os arquivos podem conter dado sensível e recomenda evitar sessão longa nesse caso.

Critério da mentoria: trate permissão de monitoramento como acesso a dado. Peça janela curta e filtro, e combine quem apaga o arquivo no fim.

##### 18.8 O registro mínimo

"Achei a regra. Onde eu guardo, para não refazer tudo daqui a seis meses?"

**Como funciona na prática**

Escreva junto do SQL. Um arquivo de texto ao lado do script já serve. Critério da mentoria: oito campos, aqui com o exemplo do Lab 9.

| Campo | Exemplo |
|---|---|
| Nome do número | Faturamento por loja |
| Pergunta que responde | Quanto cada loja faturou em pedidos pagos, por dia? |
| Regra em uma frase, com o que fica de fora | Soma de quantidade vezes preço unitário dos itens de pedidos com status pago, depois de limpar espaços e caixa do texto. Fica de fora: cancelado, pendente e status nulo. |
| Grão | Uma linha por loja e dia |
| De onde vem | `erp.pedidos`, `erp.itens_pedido`, `erp.lojas` |
| Onde é calculado hoje | `relatorios.vw_faturamento_itens` e `relatorios.faturamento_por_loja`, no sistema; `mart_faturamento_por_loja`, no projeto dbt |
| Dono, que arbitra quando dois relatórios divergem | Diretoria comercial (fictícia) |
| Última conferência | 2026-11-03: 419,90, 344,20 e 72,00 por loja, nos dois lados |

> Verificação: nível 3. `postgres:16.15-alpine`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03: a soma de `dw.mart_faturamento_por_loja` contra `relatorios.faturamento_por_loja('2026-10-20', '2026-10-22')`. Saída em `lab/linhagem/saidas/dbt_01_linhagem.txt`.

**O equívoco comum**

Fazer do registro uma segunda fonte de cálculo. O corte, também critério da mentoria: o registro descreve, a camada semântica calcula. O campo "grão" é a frase guia posta no papel. Se ninguém consegue preencher o campo "dono", você achou o problema de verdade.

##### 18.9 Linhagem no dbt e o seu limite

"Se eu adotar dbt, a linhagem vem pronta?"

**Como funciona na prática**

Vem a do que o projeto declara. O registro cabe no próprio modelo: `description`, `doc()` e `config.meta` entram no `manifest.json`.

```yaml
version: 2

models:
  - name: mart_faturamento_por_loja
    description: '{{ doc("faturamento_por_loja") }}'
    config:
      meta:
        dono_do_numero: Diretoria comercial
        reconferido_em: "2026-11-03"
    columns:
      - name: loja
        description: Nome da loja, sem espaços nas pontas.
      - name: dia
        description: Dia do pedido, como o sistema de origem registra.
      - name: faturamento
        description: Soma de quantidade vezes preço unitário dos itens de pedidos pagos.
```

> Verificação: nível 3 pela execução, nível 2 por `dbt parse --no-partial-parse`. `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03. Copiado de `lab/linhagem/dbt/models/gold/_gold.yml`; a descrição e o `meta` lidos do `manifest.json` estão em `lab/linhagem/saidas/dbt_01_linhagem.txt`.

O painel entra por uma exposição (exposure), declarada à mão em `lab/linhagem/dbt/models/exposures.yml`. A partir dela, `dbt ls --select +exposure:relatorio_faturamento_diretoria` lista do painel até as fontes.

**Como inspecionar**

Leia o `parent_map` do manifesto:

```text
pais de model.linhagem.mart_faturamento_por_loja: ['model.linhagem.stg_itens', 'model.linhagem.stg_lojas', 'model.linhagem.stg_pedidos']
pais de model.linhagem.copia_sem_ref: []
pais de model.linhagem.copia_da_view_do_sistema: ['source.linhagem.sistema.vw_faturamento_itens']
pais de source.linhagem.sistema.vw_faturamento_itens: []
pais de exposure.linhagem.relatorio_faturamento_diretoria: ['model.linhagem.mart_faturamento_por_loja']
```

> Verificação: nível 3 pela execução, nível 2 por `dbt parse --no-partial-parse`. `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, 2026-11-03: `docker compose --profile dbt run --rm -T --no-deps dbt python ler_manifesto.py`. Trecho de `lab/linhagem/saidas/dbt_01_linhagem.txt`.

`dbt docs generate` e `dbt docs serve` rodaram local e sem conta. O primeiro escreve `index.html`, `catalog.json` e `manifest.json` em `target/`. O site respondeu HTTP 200 de dentro do contêiner, e a página gráfica de linhagem não foi aberta em navegador. No Lab 5, os pais de `fct_vendas` são `dim_loja`, `dim_produto`, `stg_itens` e `stg_pedidos` (`lab/saidas/lab5_projeto_dbt.txt`).

**O equívoco comum**

Achar que o grafo enxerga tudo. Ele só vê o que o projeto declara com `ref`, `source`, `function` ou `metric`. O modelo com a tabela escrita à mão, `copia_sem_ref`, tem pais vazios. O que lê a view do sistema para na `source`, sem chegar às tabelas de dentro dela. Por isso os quatro passos continuam valendo depois do dbt.

Inferência: cálculo do ERP e Power Query só entram se alguém os declarar. Não testamos com esses produtos. A página de exposições automáticas lista só Tableau, em Enterprise.

Agora você sabe de onde o número vem e quem responde por ele. Falta a decisão de quem gerencia: onde essa regra deve morar daqui para a frente, e que sinal justifica subir de degrau. É o próximo capítulo.

#### 19. Onde a regra mora: a decisão de quem gerencia

"Preciso de dbt já?" A resposta curta é não. Você precisa de SQL versionado e de teste. Isso é **critério da mentoria**, não norma: não achamos norma que diga quando subir de degrau.

Este capítulo dá um caminho para decidir. Uma escada, o sinal que justifica cada subida, os casos em que ainda não é hora e as perguntas para levar ao time. Antes do SQL, você decide o que uma linha significa. Antes da ferramenta, decida onde a regra mora e quem responde por ela.

##### 19.1 A minha dor é falta de ferramenta?

"Se a gente comprar a ferramenta certa, o número para de divergir?"

**O que a pesquisa mostra**

Na pesquisa de comunidade de Joe Reis, publicada em 2026-02-20, com 1.101 respostas de múltipla escolha, 19% apontaram a ferramenta. A falta de dono claro teve 51%. A pressão por velocidade teve 59%, e a manutenção difícil, 39%. Só 11% marcaram "None / modeling is going well" (nenhuma, a modelagem vai bem).

Leia com cuidado. São respostas da própria comunidade, sem amostra representativa (leitura da mentoria). E o post agradece a um fornecedor de ferramenta de modelagem pela parceria. Serve de pista, não de prova.

**O equívoco comum**

"Todo mundo usa, então precisamos." Critério da mentoria: moda não é sinal. Sinal é um número que você consegue apontar.

##### 19.2 Que sinal justifica subir?

"O que eu mostro à diretoria para justificar a mudança?"

**Como funciona na prática**

Vamos ao BI por planilha. Um relatório filtra a receita paga de um jeito, o outro filtra de outro, sobre os mesmos dados. É o caso que o capítulo 6 apresentou:

| Regra | Soma |
|---|---|
| `status = 'pago'` | 130,00 |
| `lower(trim(status)) = 'pago'` | 170,00 |

Nenhuma das duas dá erro. As duas rodam. A primeira não enxerga o status escrito com maiúscula ou com espaço. A diferença de 40,00 não aparece em log nenhum: aparece quando alguém compara os dois números.

> Verificação: nível 3 como simulação, com `psql` em `postgres:16.15-alpine`, em 2026-11-03, fora dos scripts do laboratório. As duas regras estão em SQL. Não executamos Power Query.

Critério da mentoria: o sinal para subir é esse, não a moda. Um número divergente, com os dois relatórios na mão. E a primeira decisão que ele pede nem é de ferramenta: qual regra vale e quem arbitra. O capítulo 18 mostra como registrar isso.

**Como inspecionar**

Critério da mentoria: escolha o número que mais dói. Liste onde a regra dele está escrita. Se a lista tem mais de um lugar, você já tem o sinal.

##### 19.3 Em que degrau estou e qual é o próximo?

"Existe um caminho, ou é tudo ou nada?"

**A escada (critério da mentoria)**

São cinco degraus, e não há obrigação de passar por todos. Número de pessoas ou de modelos não é gatilho. O gatilho é o sinal da última coluna.

| Degrau | Onde a regra mora e para que serve | Risco | Sobe quando |
|---|---|---|---|
| 0. Planilha e Power Query | No arquivo de cada pessoa. Serve para explorar. | Regra copiada. Histórico impossível. | A mesma regra em dois modelos. O pedido do "valor de ontem". Carga perto dos limites. |
| 1. SQL solto | Em arquivos soltos. Serve para descobrir a origem. | Ninguém sabe que versão gerou o número. Erro passa batido. | A segunda pessoa precisa rodar. A entrega vira recorrente. |
| 2. Views e scripts versionados | No Git, rodando no banco. Serve a uma equipe pequena. | Ordem de execução à mão. Teste que só roda se alguém lembrar. | A ordem vira manutenção. Ninguém responde "se eu mudar esta coluna, o que quebra?". |
| 3. dbt local e agendador | No Git, compilado e rodado no banco. Serve a várias pessoas, com testes como rotina. | Adaptador, geração em transição, snapshot, incremental. | Você precisa de agendamento hospedado e catálogo, e o seu banco é atendido. |
| 4. Plataforma paga | Igual ao 3, hospedado. Serve para agendamento hospedado e catálogo. | Preço. Banco fora da lista. | É o último degrau. |

Pelo mesmo critério, começar com SQL à mão é caminho válido. É nele que você descobre de onde vem cada número. Ficar no degrau 2 também é resultado legítimo, se os sinais de cima não apareceram.

##### 19.4 Meu BI já funciona. O que a Microsoft diz sobre o degrau 0?

"Tudo roda no Power Query hoje. Por que mexer?"

**O que a documentação diz**

- **Volume e histórico.** Transformar e preparar o dado no Power Query pode ser difícil com grande volume ou com SCD. Nesse caso, a Microsoft recomenda desenvolver antes um armazém de dados (data warehouse) com carga periódica, e conectar o modelo semântico a ele.
- **O valor de ontem.** Uma atualização não incremental de uma tabela de dimensão produz o efeito de um SCD tipo 1. Quando a origem não guarda versões, é preciso um sistema intermediário, como um armazém, para detectar e guardar as mudanças. A fato busca a chave da versão vigente na data do fato. O modelo semântico usa Power Query e não consegue produzir esse resultado, o processo de carga do tipo 2 inteiro, inclusive a busca por data. Ele pode carregar uma dimensão tipo 2 já pronta.
- **Coluna.** A Microsoft prefere coluna criada no Power Query a coluna calculada em DAX. Quando a fonte é banco, a carga fica mais eficiente com o cálculo definido no SQL ou materializado como coluna na fonte. A exceção é fórmula que avalia medidas ou depende de função que só existe no DAX.
- **Dono.** O roteiro de adoção descreve três estratégias de dono do conteúdo: business-led self-service, managed self-service e enterprise (autoatendimento liderado pelo negócio, autoatendimento gerenciado e corporativo). Cada uma tem uma lista de quando é mais adequada. A do meio é "discipline at the core and flexibility at the edge" (disciplina no centro, flexibilidade na ponta).
- **Versão única.** O objetivo do autoatendimento gerenciado é ter poucos modelos compartilhados e uma versão única da verdade. A Microsoft descreve o outro extremo, um modelo novo por relatório, como coisa de criador menos experiente.

**Número real: os limites de atualização**

Em capacidade compartilhada do Power BI, o modelo tem no máximo oito atualizações agendadas por dia. Cada uma precisa terminar em menos de duas horas. Depois de quatro falhas seguidas, o agendamento é desativado, e esse limiar não é configurável. Carga perto desses números é um dos sinais da escada.

**Existe um degrau dentro do próprio BI?**

Existe. A Microsoft recomenda tirar a preparação do Power Query de cada arquivo do Desktop e centralizá-la num dataflow (fluxo de dados), em Power Query Online, para chegar a uma fonte única da verdade. Essa página trata do Dataflow Gen1, em estado legado, e indica o Gen2.

Isso ataca a regra copiada. Inferência: ainda não resolve o tipo 2, porque continua sendo Power Query e a documentação pede um sistema intermediário para guardar as versões.

**O limite do que testamos**

Nada deste capítulo rodou em Power Query nem em dataflow. Não há página do Microsoft Learn sobre regra duplicada entre Power Query e SQL: a divergência acima foi simulada em SQL.

##### 19.5 Meu script roda toda noite e nunca deu erro. Posso confiar?

"Se ninguém reclamou, deu certo, não é?"

**O equívoco comum**

Nunca ter visto erro não prova que não houve erro. Rodado à mão, o `psql` continua depois de um erro por padrão e sai com código 0.

**Como funciona na prática**

Testamos um script que recria a tabela e insere três linhas, com a do meio inválida. Antes de rodar, a tabela guardava a carga de ontem.

| Como rodou | Código de saída | O que ficou na tabela |
|---|---|---|
| Padrão | 0 | Linhas 1 e 3. A carga de ontem sumiu e a nova ficou pela metade. |
| `-v ON_ERROR_STOP=1` | 3 | Linha 1. O erro aparece, mas a tabela fica pela metade. |
| `--single-transaction`, sem a variável | 0 | A transação é desfeita, e o código de saída não mostra a falha. |
| `-v ON_ERROR_STOP=1 --single-transaction` | 3 | A carga de ontem, intacta. O erro aparece. |

A linha que você quer é a última:

```bash
psql -U dw -d dw -X -q -v ON_ERROR_STOP=1 --single-transaction -f /sql/79b_psql_erro_recarga.sql
```

> Verificação: nível 3, 2026-11-04, `postgres:16.15-alpine` e `psql` 16.15, com `lab/sql/79a_psql_erro_preparar.sql`, `79b_psql_erro_recarga.sql` e `79c_psql_erro_estado.sql`; saída em `lab/saidas/lab9_psql_erro.txt`.

No SQL Server, a proteção é outra e não equivale a esse par. `SET XACT_ABORT ON` com `sqlcmd -b` protege contra erro de execução do motor e contra `THROW`, mas com `RAISERROR` de severidade 16 a carga parcial fica. O capítulo 17 mostra as combinações.

> Verificação: nível 3, com `sqlcmd -b` nas versões 2022 e 2025, em 2026-11-03. Saídas em `lab/sqlserver/saidas/2022/lab10_merge_e_recarga.txt`, `lab/sqlserver/saidas/2022/lab14_erro_na_recarga.txt` e `lab/sqlserver/saidas/2025/lab14_erro_na_recarga.txt`.

**E o agendamento?**

A dbt Labs reconhece o cron como forma razoável de agendar comandos, mas avisa que escrever o que falta para produção costuma deixar esse caminho mais complexo que as alternativas. Leitura da mentoria: o aviso faz sentido, e quem escreve vende uma das alternativas. Confira o que falta no seu caso antes de aceitar ou descartar.

**Os limites das views**

O degrau 2 tem limites documentados. Vale conhecer antes de chamá-lo de solução final.

- No Postgres, `CREATE VIEW` não materializa e roda a consulta a cada uso.
- `CREATE OR REPLACE VIEW` exige as mesmas colunas, com os mesmos nomes, na mesma ordem e com os mesmos tipos. Pode acrescentar colunas no fim.
- `REFRESH MATERIALIZED VIEW` substitui todo o conteúdo.
- Em T-SQL, view criada sem `SCHEMABINDING` precisa de `sp_refreshview` quando a tabela de baixo muda de forma que afete a definição. Senão, pode devolver resultado inesperado. Leitura da mentoria: é o risco silencioso deste degrau.

##### 19.6 Subir para o dbt: o que eu perco e quanto custa?

"Joguei fora o SQL que já escrevi? E a conta, de quanto é?"

**O que muda**

A dbt Labs mostra que um `INSERT ... SELECT` vira modelo tirando o `SELECT` da procedure para o arquivo do modelo. Leitura da mentoria: o SQL escrito à mão não se perde. A mesma dbt Labs reconhece que migrar procedures é uma mudança grande de paradigma, do procedural para o declarativo. Leitura da mentoria: esse é o custo do degrau 3, o tempo do time mudando o modo de pensar. Não temos fonte de horas de adoção, então não damos número.

**O que decide é o adaptador**

Sobre escolher a geração v2 do dbt, a própria dbt Labs escreve: "Today, the main determinant is whether your adapter is fully supported for your use case" (hoje, o principal fator é o adaptador ter suporte completo para o seu caso de uso). E aí entra o seu banco:

- **Postgres.** Não aparece na tabela de adaptadores da v2. Postgres com dbt hoje quer dizer geração v1, com adaptador mantido pela dbt Labs.
- **SQL Server.** Também não aparece nessa tabela. O `dbt-sqlserver` tem licença MIT e é plugin de comunidade: "Some core functionality may be limited", "Maintained by: Community", "dbt support: Not Supported". Não executamos `dbt run` contra SQL Server. Se você escolher esse caminho, alguém precisa ser dono desse risco.

O capítulo 16 detalha geração, licença e adaptador.

**Número real: o que a tabela de preço diz**

| Opção | Custo público | O que vem |
|---|---|---|
| dbt local | O dbt v1 continua Apache 2.0. Sobre a v2, a dbt Labs responde "No" a "If I use dbt, do I have to pay dbt Labs anything?". | O projeto roda na sua máquina ou no seu agendador. |
| Plataforma, Developer | Grátis | 1 assento, 1 projeto, 3.000 modelos com sucesso por mês, sem linhagem listada. |
| Plataforma, Starter | US$ 100 por usuário por mês | 5 assentos, 15.000 modelos por mês, "Lineage with dbt Catalog". |
| Plataforma, Enterprise e Enterprise+ | Sob consulta | A linhagem por coluna no Catalog só aparece aqui. |
| dbt State | Cobrado por uso | Exige login. |

Preço público consultado em 2026-11-03. Preço muda: confira de novo antes de decidir. Conta da mentoria: cinco assentos ocupados no Starter dão US$ 500 por mês, pelo preço de tabela.

Antes de pedir orçamento, confira se o seu banco é atendido. Não verificado: se a plataforma atende SQL Server em servidor próprio na geração v1. A pergunta é para o fornecedor.

##### 19.7 Quando ainda não é hora de subir?

"Todo mundo aqui fala em dbt. Se eu não subir, fico para trás?"

**Critério da mentoria: não suba de degrau quando**

- **Há uma pessoa e poucos relatórios.** O custo de manter a ferramenta não se paga ainda.
- **Não existe banco analítico que aceite escrita.** Uma réplica Postgres em espera ativa (hot standby) não aceita escrita, nem tabela temporária. Logo, a silver não pode ser criada no banco replicado. No SQL Server, depende da tecnologia de réplica: veja o capítulo 4.
- **A dor é falta de dono ou de definição.** Ferramenta não arbitra número. Comece pelo capítulo 18.
- **Ninguém usa Git.** Sem revisão de mudança, o degrau 3 herda o mesmo problema. Suba primeiro para o 2.
- **O adaptador é de comunidade e ninguém é dono do risco.** Quando quebrar, quem responde?
- **O motivo é "todo mundo usa".** Sem um número divergente para apontar, volte à seção 19.2.

##### 19.8 O que eu pergunto ao time?

"Não escrevo o SQL. Como eu sei se está no caminho?"

Pergunte, e preste atenção na resposta. Cada pergunta abaixo, e cada resposta que preocupa, é **critério da mentoria**: nenhuma vem de norma. Uma resposta ruim não condena o time. Ela diz por onde começar.

**Antes do SQL (critério da mentoria)**

| Pergunta | Resposta que preocupa |
|---|---|
| O que uma linha desta tabela significa? | "Depende." |
| Onde esta regra está, e em quantos lugares? | Em dois relatórios. |
| Quem é dono deste número? | "Todo mundo." |
| Se o preço mudar hoje, perdemos o de ontem? | "Não sei." |
| Em que fuso a origem grava? | "Acho que é local." |
| Qual tecnologia é a réplica, e onde escrevemos? | "Na réplica." |

**Antes de confiar (critério da mentoria)**

| Pergunta | Resposta que preocupa |
|---|---|
| Se o script falhar no meio, o que fica? | Nunca testaram. |
| O que dá para refazer? | Histórico sem backup. |
| Como saberíamos que o número dobrou? | "O usuário reclama." |
| Se o teste falhar às 6h, a carga para ou segue, e quem é avisado? | Ninguém decidiu. |

**Antes do dbt (critério da mentoria)**

| Pergunta | Resposta que preocupa |
|---|---|
| O que dói hoje, com um exemplo? | "É o padrão." |
| Qual é o estado do adaptador, e quem responde por ele? | Ninguém olhou. |
| Qual geração, qual versão fixa e quando é o próximo upgrade? | `pip install` sem versão. |
| Para que serve a plataforma paga aqui? | Ninguém sabe que o local é gratuito. |
| Quem revisa a mudança? | Sem Git, ninguém. |
| Tem dado pessoal no histórico? | "Guardamos tudo." |

**A última pergunta tem lei por trás**

A LGPD prevê limitação do tratamento ao mínimo necessário (art. 6º, III), eliminação dos dados após o fim do tratamento, com exceções de conservação (art. 16), e direito do titular à eliminação de dados desnecessários ou excessivos (art. 18, IV). Inferência da mentoria, não parecer jurídico: histórico que não se apaga precisa nascer com a escolha de colunas.

Decidido o degrau, falta pôr a mão: no próximo capítulo, você roda o laboratório, do SQL à mão ao projeto dbt.

#### 20. Laboratório

"Li até aqui. Dá para ver isso acontecendo na minha máquina, sem servidor e sem nuvem?"

Dá. O laboratório leva a rede de lojas fictícia do dado cru ao número da diretoria. Você sobe o ambiente, roda a silver e a gold e vê a receita de 430,90 no dia 20. Depois dobra a carga de itens e vê o dbt parar onde o SQL à mão publica 741,80. O laboratório mostra o que acontece quando ninguém testa o que uma linha significa.

##### 20.1 O que preciso e o que pode dar errado?

"Preciso instalar o quê? Isso mexe em alguma coisa minha?"

**O que protege você**

- Todos os dados são sintéticos.
- Nenhuma porta é publicada na sua máquina. Todo comando entra pelo Docker.
- Nenhuma credencial aparece neste texto. O `./preparar.sh` gera o `.env` com segredos aleatórios, e o `.gitignore` deixa esse arquivo fora do Git.

**O que você precisa ter**

Docker com Compose, terminal com bash e internet na primeira vez. O capítulo 0 traz o comando que confere. Tudo rodou em Linux x86-64. Não testamos em Windows nem em máquina de 8 GB.

| O quê | Medido em 2026-11-03 |
|---|---|
| Imagem do Postgres | 294 MB |
| Imagem do dbt | 531 MB |
| Imagem do Airflow com dbt, só no Lab 7 | 2,65 GB |
| Volume do Postgres, depois de todos os Labs | cerca de 74 MB |
| Postgres em repouso | 31 a 41 MiB |
| Pico do processo do dbt, conforme o comando | 112 a 151 MiB |
| Pico do contêiner do Airflow com dbt | 370 a 435 MiB |

> Verificação: nível 3, num Linux de 14 CPUs e 31 GB, com `docker image ls`, `docker system df -v`, `docker stats` e o log de recursos do dbt. Saídas: `lab/saidas/recursos_medidos.txt` e `lab/saidas/lab0_subir_do_zero.txt`. A ordem de grandeza é firme; as faixas variam por rodada.

Os Labs 8 e 9 têm exigências próprias: a licença do SQL Server, lida antes do comando, e a memória que o `README.md` de cada pasta pede. Não publicamos medida de SQL Server, e o Lab 8 diz por quê.

Quer rodar sem Postgres? `lab/alternativa_duckdb/` traz um projeto menor, que não reproduz estes Labs e não saiu mais leve em memória que Postgres mais dbt.

**Onde está e como ler**

O laboratório fica em `engenharia_de_dados/modelagem/dbt/lab/`, no repositório clonado. A partir daqui, `lab/` é essa pasta. Rode tudo de dentro dela, salvo quando o Lab mandar entrar em subpasta.

Os comandos são as linhas `$` das capturas. A saída esperada é trecho dessas capturas, e `lab/saidas/` guarda o arquivo inteiro. Nas linhas do dbt e do Airflow, cortamos o carimbo de hora e o prefixo de log. O `[exit 0, 2026-11-03]` não vem do comando: o script de captura acrescenta o código de saída e a data. Na sua rodada, confira com `echo $?`.

**Por onde começar**

| Lab | O que você vê | Para quem é, critério da mentoria |
|---|---|---|
| Lab 0 | Subir o ambiente | todo mundo |
| Lab 1 | A silver à mão | todo mundo |
| Lab 2 | Fuso e datas | todo mundo |
| Lab 3 | Estrela, one big table e fan-out | todo mundo |
| Lab 4 | O preço, o `UPDATE` e o tipo 2 | todo mundo |
| Lab 5 | O mesmo fluxo em dbt | quem avalia uma ferramenta |
| Lab 6 | Testes que param | quem avalia uma ferramenta |
| Lab 7 | O dbt numa Dag | quem já usa orquestrador |
| Lab 8 | Silver e gold em T-SQL | quem tem SQL Server |
| Lab 9 | Que SQL um relatório roda | quem precisa achar de onde vem um número |

Os Labs 0 a 7 são uma sequência: cada um parte do estado do anterior. Os Labs 8 e 9 são projetos à parte. Parar no Lab 4 é caminho válido, critério da mentoria. Você já terá silver, estrela e histórico em SQL à mão.

##### Lab 0: Subir o ambiente

"O que é esse `.env`? E esse `down -v` não apaga nada meu?"

Pré-condição: Docker com Compose e a pasta `lab/` clonada.

```bash
./preparar.sh
docker compose --profile dbt down -v
docker compose --profile dbt config -q && echo compose ok
docker compose up -d --wait postgres
docker compose exec -T postgres psql -U dw -d dw -c "select version()" -c "\dn" -c "select count(*) as tabelas_na_replica from information_schema.foreign_tables"
docker compose --profile dbt build --no-cache --progress=plain dbt
docker image ls --format "{{.Repository}}:{{.Tag}} {{.Size}}" | grep -E "^(postgres:16.15-alpine|modelagem-lab-dbt:local|python:3.13.15-slim-bookworm) "
```

O `down -v` só alcança este projeto: contêiner, rede e volume do `modelagem-lab`. Na primeira vez, não há o que apagar. Nas seguintes, ele apaga as tabelas do laboratório, e é por isso que o começo fica limpo.

Saída esperada, em trechos:

```text
.env já existe, nada a fazer.
compose ok
 Container modelagem-lab-postgres-1  Healthy
 PostgreSQL 16.15 on x86_64-pc-linux-musl, compiled by gcc (Alpine 15.2.0) 15.2.0, 64-bit

       List of schemas
   Name   |       Owner       
----------+-------------------
 bronze   | dw
 controle | dw
 gold     | dw
 public   | pg_database_owner
 replica  | dw
 silver   | dw
(6 rows)

 tabelas_na_replica 
--------------------
                  7
(1 row)

 modelagem-lab-dbt:local  Built
modelagem-lab-dbt:local 531MB
postgres:16.15-alpine 294MB
python:3.13.15-slim-bookworm 121MB
```

Na captura, o `.env` já existia. Na sua primeira vez, o script cria o arquivo e avisa na tela. O aviso do Compose sobre `--progress` não é erro.

**Por que tudo tem versão fixa?**

Porque sem lock (arquivo que trava a versão de cada pacote) o ambiente muda em dias. Resolvendo `dbt-core` 1.12.6 em 2026-11-03, a dependência indireta `dbt-core-experimental-parser` saiu 2.0.11, e o lock de 2026-11-01 tem 2.0.8. Com o lock de 59 pacotes, a captura instala `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0, que declaram Python 3.10 a 3.14. O PostgreSQL 16 tem suporte até 2028-11-09.

**Se a imagem não construir**

A construção usa a rede bridge do Docker, e a captura terminou com saída 0 por ela. Mais cedo, no mesmo dia, essa rede ficou sem saída para a internet, por problema do host, não do laboratório. Se acontecer com você, a captura registra também a construção pela rede do host, com o mesmo `Dockerfile` e o mesmo lock:

```bash
docker build --network host --no-cache --progress=plain -t modelagem-lab-dbt:local runner
```

> Verificação: nível 3, em 2026-11-03, em Linux. Imagens `postgres:16.15-alpine` (digest `sha256:0cefaabd882e42bcb2a2f3dc56d3ce4770560ba62fd7f197f1a2e008fd5731ab`) e `python:3.13.15-slim-bookworm`. Saídas: `lab/saidas/lab0_subir_do_zero.txt` e `lab/saidas/lab0_construir_imagem_dbt.txt`. Resolução sem lock em nível 2, com `uv pip compile` e Python 3.13.

##### Lab 1: A silver à mão

"O tratamento que eu tenho medo de escrever cabe em SQL puro?"

Pré-condição: Lab 0 concluído, Postgres de pé.

```bash
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/10_bronze_carga.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -v dia=2026-10-20 -f /sql/11_bronze_foto_precos.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql
docker compose exec -T postgres psql -U dw -d dw -f /sql/21_silver_antes_depois.sql
```

Saída esperada, em trechos:

```text
     tabela      | linhas 
-----------------+--------
 bronze.pedidos  |     11
 replica.pedidos |     10
(2 rows)

          tabela          | linhas 
--------------------------+--------
 silver.pedidos           |     10
 silver.itens             |     13
 silver.lojas             |      3
 silver.produtos          |      5
 silver.produtos_vigencia |      5
 silver.atendimentos      |      4
(6 rows)

    status    | pedidos | valor  
--------------+---------+--------
 cancelado    |       1 |  45.00
 desconhecido |       1 |  80.50
 pago         |       7 | 836.10
 pendente     |       1 |  15.00
(4 rows)

 margem_soma_ignora_nulo | margem_com_zero | itens_sem_custo 
-------------------------+-----------------+-----------------
                  397.10 |          409.10 |               1
(1 row)
```

Confira três coisas. A bronze tem 11 pedidos, e a silver, 10: o pedido 103 chegou duas vezes, e ficou o último estado. O status nulo virou `desconhecido` e segue visível. O custo nulo segue nulo: com zero no lugar, a margem iria de 397,10 para 409,10.

Dois detalhes não são erro. Os `NOTICE` de tabela que não existe aparecem na primeira rodada. E a coluna `carregado_utc` do pedido 103 traz o dia em que você rodou; na captura, 2026-11-03.

> Verificação: nível 3, em 2026-11-03, em Linux, com `postgres:16.15-alpine`. Saída: `lab/saidas/lab1_silver_a_mao.txt`.

##### Lab 2: Fuso e datas

"Por que tem atendimento à meia-noite numa loja que fecha às 22h?"

Pré-condição: Lab 1 concluído.

```bash
docker compose exec -T postgres psql -U dw -d dw -f /sql/22_fuso.sql
```

Saída esperada, em trechos:

```text
== O atendimento da meia-noite. Loja fecha às 22h; a origem grava UTC em coluna sem fuso.
 id |     loja      | fecha_as |   lido_como_esta    |        certo        
----+---------------+----------+---------------------+---------------------
  1 | Loja Centro   | 22:00:00 | 2026-10-20 13:15:00 | 2026-10-20 10:15:00
  2 | Loja Centro   | 22:00:00 | 2026-10-21 00:25:00 | 2026-10-20 21:25:00
  3 | Loja Norte    | 22:00:00 | 2026-10-21 00:50:00 | 2026-10-20 21:50:00
  4 | Loja São João | 20:00:00 | 2026-10-21 12:00:00 | 2026-10-21 09:00:00
(4 rows)

psql:/sql/22_fuso.sql:43: ERROR:  date/time field value out of range: "31/02/2026"
[exit 0, 2026-11-03]
```

Os atendimentos 2 e 3 mudam de dia depois da conversão. O `ERROR` é de propósito: uma data impossível para o comando. Este script roda sem `ON_ERROR_STOP`, por isso segue até o fim e sai com 0. Guarde isso para o Lab 6: saída 0 não prova que deu certo.

> Verificação: nível 3, em 2026-11-03, em Linux, com `postgres:16.15-alpine`. Saída: `lab/saidas/lab2_fuso_e_datas.txt`.

##### Lab 3: Estrela, one big table e fan-out

"Onde aparece o número da diretoria? E como ele dobra sem dar erro?"

Pré-condição: Lab 1 concluído. Por enquanto, só existe a foto do dia 20.

```bash
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/30_gold.sql
docker compose exec -T postgres psql -U dw -d dw -f /sql/31_fan_out.sql
```

Saída esperada, em trechos:

```text
SELECT 92
SELECT 3
SELECT 6
SELECT 13
SELECT 3
CREATE VIEW
    dia     | pedidos | pedidos_pagos | receita_paga 
------------+---------+---------------+--------------
 2026-10-20 |       4 |             2 |       430.90
 2026-10-21 |       3 |             2 |       111.90
 2026-10-22 |       3 |             3 |       293.30
(3 rows)

 linhas_fct | chaves_fct | itens_silver | linhas_obt | receita_obt 
------------+------------+--------------+------------+-------------
         13 |         13 |           13 |         13 |      836.10
(1 row)

== Fan-out 1: dimensão com duas linhas para a mesma chave. Sem erro nenhum.
 linhas | receita_dobrada 
--------+-----------------
      9 |          850.90
(1 row)

== O teste do grão, em SQL puro: devolve linhas quando quebra.
        tabela        | chaves_repetidas 
----------------------+------------------
 fct_vendas           |                0
 itens com fornecedor |                5
(2 rows)
```

Aí está o 430,90. O mesmo dia dá 850,90 com um JOIN a mais, e nada avisa. Só o teste do grão acusa. No começo da saída, o `SELECT 6` é a dimensão de produto: 5 produtos e o membro `'-1'`. Cada rodada da gold acrescenta uma linha em `controle.carga`, então rodar de novo faz esse registro crescer. É o esperado.

> Verificação: nível 3, em 2026-11-03, em Linux, com `postgres:16.15-alpine`. Saída: `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

##### Lab 4: O preço, o `UPDATE` e o tipo 2

"O sistema troca o preço toda noite. O de ontem sumiu mesmo?"

Pré-condição: Lab 3 concluído. Os scripts `erp_noite` fazem o papel do ERP sobrescrevendo o preço.

```bash
docker compose exec -T postgres psql -U erp -d erp -v ON_ERROR_STOP=1 -f /sql/erp_noite_21.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -v dia=2026-10-21 -f /sql/11_bronze_foto_precos.sql
docker compose exec -T postgres psql -U erp -d erp -v ON_ERROR_STOP=1 -f /sql/erp_noite_22.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -v dia=2026-10-22 -f /sql/11_bronze_foto_precos.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/20_silver.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/30_gold.sql
docker compose exec -T postgres psql -U dw -d dw -f /sql/40_preco_update_apaga.sql
```

Saída esperada, em trechos:

```text
== SCD tipo 2 derivado das fotos, por vigência.
 produto_id | preco | valido_de  | valido_ate 
------------+-------+------------+------------
         10 | 60.00 | 2026-10-20 | 
         20 | 33.30 | 2026-10-20 | 
         30 | 15.00 | 2026-10-20 | 2026-10-22
         30 | 17.00 | 2026-10-22 | 
         40 | 20.50 | 2026-10-20 | 2026-10-22
         40 | 20.00 | 2026-10-22 | 
         50 | 12.00 | 2026-10-20 | 
(7 rows)

== Custo de cada caminho: linhas guardadas.
 linhas_nas_fotos | linhas_no_tipo_2 
------------------+------------------
               15 |                7
(1 row)

== BETWEEN com limites fechados: a venda no dia da troca casa com duas versões.
 pedido_id | item_seq | dia_local  | versoes_casadas | valor_somado 
-----------+----------+------------+-----------------+--------------
       108 |        2 | 2026-10-22 |               2 |       160.00
(1 row)
```

A origem guarda só o preço de hoje. As fotos guardam os três dias, e a silver monta a vigência. A receita segue em 430,90, 111,90 e 293,30.

> Verificação: nível 3, em 2026-11-03, em Linux, com `postgres:16.15-alpine`. Saída: `lab/saidas/lab4_preco_update_e_scd2.txt`.

##### Lab 5: O mesmo fluxo em dbt

"O dbt muda o número ou só muda quem roda?"

Pré-condição: Lab 4 concluído, porque o snapshot lê as três fotos, e imagem do dbt construída no Lab 0.

```bash
docker compose --profile dbt run --rm dbt dbt --version
docker compose --profile dbt run --rm dbt dbt debug
docker compose --profile dbt run --rm dbt dbt parse
docker compose --profile dbt run --rm dbt dbt seed
docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-20"}'
docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-21"}'
docker compose --profile dbt run --rm dbt dbt snapshot --vars '{dia_foto: "2026-10-22"}'
docker compose exec -T postgres psql -U dw -d dw -c "select id, preco, dbt_valid_from, dbt_valid_to from dbt_snapshots.snap_produtos_preco order by id, dbt_valid_from" -c "select (select count(*) from dbt_snapshots.snap_produtos_preco) as linhas_check, (select count(*) from dbt_snapshots.snap_produtos_por_timestamp) as linhas_timestamp"
docker compose --profile dbt run --rm dbt dbt build
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/50_comparar_a_mao_e_dbt.sql
cat projeto_dbt/target/compiled/rede_de_lojas/models/gold/fct_vendas.sql
docker compose --profile dbt run --rm dbt dbt docs generate
```

A captura guarda duas passadas de snapshot: a segunda apaga as tabelas e refaz, com o mesmo resultado. Você precisa de uma.

Saída esperada, em trechos:

```text
  - installed: 1.12.6
  - postgres: 1.11.0 - Up to date!
dbt v2 is available, and is the default for new installations. This is dbt Core v1.

All checks passed!

 linhas_check | linhas_timestamp 
--------------+------------------
            7 |               15
(1 row)

[WARNING]: in test assert_status_desconhecido (tests/assert_status_desconhecido.sql)
[WARNING]: Got 1 result, configured to warn if != 0
[WARNING]: in test not_null_stg_produtos_custo (models/silver/_silver.yml)
[WARNING]: Got 1 result, configured to warn if != 0
Done. PASS=44 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=46

         tabela         | so_a_mao | so_dbt 
------------------------+----------+--------
 vendas_por_dia         |        0 |      0
 fct_vendas             |        0 |      0
 dim_produto            |        0 |      0
 pedidos da silver      |        0 |      0
 atendimentos da silver |        0 |      0
(5 rows)

 lado  | linhas | chaves 
-------+--------+--------
 a_mao |      8 |      8
 dbt   |      8 |      8
(2 rows)
```

Vamos ler. São 46 nós: 1 seed, 2 snapshots, 5 modelos de tabela, 6 de view e 32 testes de dado. Os dois avisos são de propósito: contam o status desconhecido e o custo nulo. A tabela de zeros compara as duas execuções nos dois sentidos, já com a chave `produto_sk`. O dbt não mudou o número. A dimensão tem 8 linhas, 7 versões e o membro `'-1'`. O snapshot `check` tem 7 linhas; o de `timestamp` tem 15, porque o ERP carimba o produto toda noite, mesmo sem mudar o preço.

Quer ver de onde `fct_vendas` lê? Este comando usa o `python3` da sua máquina. Sem ele, pule: nada adiante depende disso.

```bash
ls -la projeto_dbt/target/index.html projeto_dbt/target/catalog.json projeto_dbt/target/manifest.json | awk "{print \$5, \$9}" && python3 -c "import json; m = json.load(open(\"projeto_dbt/target/manifest.json\")); print(\"pais de fct_vendas:\", sorted(m[\"parent_map\"][\"model.rede_de_lojas.fct_vendas\"]))"
```

```text
pais de fct_vendas: ['model.rede_de_lojas.dim_loja', 'model.rede_de_lojas.dim_produto', 'model.rede_de_lojas.stg_itens', 'model.rede_de_lojas.stg_pedidos']
```

> Verificação: nível 3 pela execução e nível 2 por `dbt parse` e pelo SQL compilado, em 2026-11-03, em Linux, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`. Saída: `lab/saidas/lab5_projeto_dbt.txt`.

##### Lab 6: Testes que param

"Se a carga vier duplicada, quem me avisa antes da diretoria?"

Pré-condição: Lab 5 concluído. Aqui `exit 1` é o resultado certo em três comandos.

Primeiro, dois defeitos de propósito, nos modelos `experimentos`:

```bash
docker compose --profile dbt run --rm dbt dbt build --select tag:experimento --vars '{experimentos: true}'
docker compose --profile dbt run --rm dbt dbt build --select exp_inc_sem_chave exp_inc_com_chave --vars '{experimentos: true}'
docker compose exec -T postgres psql -U dw -d dw -c "select 'sem_chave' as modelo, count(*) as linhas, count(distinct atendimento_id) as atendimentos from dbt_experimentos.exp_inc_sem_chave union all select 'com_chave', count(*), count(distinct atendimento_id) from dbt_experimentos.exp_inc_com_chave"
docker compose --profile dbt run --rm dbt dbt build --select exp_inc_sem_chave --full-refresh --vars '{experimentos: true}'
```

```text
[ERROR]: in test unique_exp_fct_fan_out_venda_sk (models/experimentos/_experimentos.yml)
  Got 5 results, configured to fail if != 0
Done. PASS=5 WARN=0 ERROR=1 SKIP=0 NO-OP=0 REUSED=0 TOTAL=6
[exit 1, 2026-11-03]

[ERROR]: in test unique_exp_inc_sem_chave_atendimento_id (models/experimentos/_experimentos.yml)
  Got 1 result, configured to fail if != 0
Done. PASS=3 WARN=0 ERROR=1 SKIP=0 NO-OP=0 REUSED=0 TOTAL=4
[exit 1, 2026-11-03]

  modelo   | linhas | atendimentos 
-----------+--------+--------------
 sem_chave |      5 |            4
 com_chave |      4 |            4
(2 rows)

Done. PASS=2 WARN=0 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=2
```

O teste de grão pega o fan-out. O incremental sem chave duplica no reprocesso, e o `--full-refresh` refaz. Agora o caso principal. Dobre a carga de itens e rode os dois executores:

```bash
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/12_bronze_itens_carga_dupla.sql
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/20_silver.sql -f /sql/30_gold.sql
docker compose --profile dbt run --rm dbt dbt build
docker compose exec -T postgres psql -U dw -d dw -c "select g.dia, g.receita_paga as gold_a_mao, d.receita_paga as gold_dbt from gold.vendas_por_dia g join dbt_gold.vendas_por_dia d using (dia) order by dia"
```

Saída esperada, em trechos:

```text
    dia     | pedidos | pedidos_pagos | receita_paga 
------------+---------+---------------+--------------
 2026-10-20 |       4 |             2 |       741.80
 2026-10-21 |       3 |             2 |       111.90
 2026-10-22 |       3 |             3 |       293.30
(3 rows)

[exit 0, 2026-11-03]

[ERROR]: in test unique_stg_itens__pedido_id_item_seq_ (models/silver/_silver.yml)
  Got 2 results, configured to fail if != 0
[ERROR]: in test assert_itens_batem_com_pedido (tests/assert_itens_batem_com_pedido.sql)
  Got 1 result, configured to fail if != 0
Done. PASS=27 WARN=2 ERROR=2 SKIP=15 NO-OP=0 REUSED=0 TOTAL=46
[exit 1, 2026-11-03]

    dia     | gold_a_mao | gold_dbt 
------------+------------+----------
 2026-10-20 |     741.80 |   430.90
 2026-10-21 |     111.90 |   111.90
 2026-10-22 |     293.30 |   293.30
(3 rows)
```

Vamos ver por que dobrou e quem parou. O SQL à mão saiu com 0 e publicou 741,80. O dbt achou a chave repetida, saiu com 1 e pulou 15 nós, e a gold dele manteve 430,90. O teste não melhora o dado: impede que o dado ruim chegue ao número.

O SQL à mão não está errado por ser à mão. Faltou a ele o teste, e os testes do capítulo 13 cabem em SQL puro.

Agora conserte. Refaça a bronze e rode os dois de novo:

```bash
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/10_bronze_carga.sql -f /sql/20_silver.sql -f /sql/30_gold.sql
docker compose --profile dbt run --rm dbt dbt build
```

```text
 executor | linhas_bronze | linhas_silver | receita_paga 
----------+---------------+---------------+--------------
 a_mao    |            11 |            10 |       836.10
 a_mao    |            11 |            10 |       836.10
 a_mao    |            11 |            10 |      1147.00
 a_mao    |            11 |            10 |       836.10
(4 rows)

Done. PASS=44 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=46
[exit 0, 2026-11-03]
```

O registro de carga guarda o 1147,00 da rodada ruim. É assim que você descobre depois quando o número mudou.

> Verificação: nível 3 pela execução e nível 2 por `dbt parse`, em 2026-11-03, em Linux, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`. Saída: `lab/saidas/lab6_testes_que_param.txt`.

##### Lab 7: O dbt numa Dag

"O que o orquestrador faz quando o dbt para?"

Pré-condição: Lab 6 concluído e consertado, com espaço para a imagem de 2,65 GB. O código de limpeza continua no projeto dbt, fora do arquivo da Dag: o orquestrador não é o código de limpeza, é quem roda o código.

```bash
docker build --network host --progress=plain -f orquestrador/Dockerfile -t modelagem-lab-airflow-dbt:local .
docker compose --profile orquestrador run --rm airflow-teste bash -c "airflow db migrate > /tmp/migrate.log 2>&1 && airflow dags test dbt_rede_de_lojas 2026-10-22"
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/12_bronze_itens_carga_dupla.sql
docker compose --profile orquestrador run --rm airflow-teste bash -c "airflow db migrate > /tmp/migrate.log 2>&1 && airflow dags test dbt_rede_de_lojas 2026-10-22"
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -q -f /sql/10_bronze_carga.sql -f /sql/20_silver.sql -f /sql/30_gold.sql
docker compose --profile orquestrador run --rm airflow-teste bash -c "airflow db migrate > /tmp/migrate.log 2>&1 && airflow dags test dbt_rede_de_lojas 2026-10-22"
```

Saída esperada, em trechos, sem o prefixo de log do Airflow:

```text
Done. PASS=44 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=46
[exit 0, 2026-11-03]

Done. PASS=27 WARN=2 ERROR=2 SKIP=15 NO-OP=0 REUSED=0 TOTAL=46
airflow.sdk.exceptions.AirflowException: Bash command failed. The command returned a non-zero exit code 1.
DagRun failed
[exit 1, 2026-11-03]

Done. PASS=44 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=46
[exit 0, 2026-11-03]
```

A Dag tem uma tarefa só, com `BashOperator`. O código de saída 1 do dbt vira `AirflowException`, e tarefa e execução falham. A mesma Dag volta ao sucesso depois do conserto do dado. Na captura, a imagem já estava em cache; na sua primeira vez, ela constrói o ambiente virtual do Python (virtualenv) do dbt.

> Verificação: nível 3, em 2026-11-03, em Linux, com `apache/airflow:3.3.2-python3.13`, `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0. Saídas: `lab/saidas/lab7_orquestrador_construir_imagem.txt` e `lab/saidas/lab7_orquestrador_roda_dbt.txt`.

##### Lab 8: Silver e gold em T-SQL

"Meu banco é SQL Server. Os mesmos tratamentos dão o mesmo número?"

**Antes do comando: a licença**

Este Lab roda o SQL Server na edição Developer. Leia os termos da versão que vai usar:

- SQL Server 2022: https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2022-developer-express-evaluation/retail-packaged/SQLServer2022_SQLServer2022DeveloperExpressEvaluation_English.pdf
- SQL Server 2025: https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2025-developer,-express,-evaluation/retail/SQL_Server_2025_Developer_Express_and_Evaluation_Edition_English.pdf

Os links de licença das páginas da imagem não levam ao termo da versão, então use estes. O que lemos, sem ser parecer jurídico:

- A Developer da 2022 pode ser instalada e usada em qualquer dispositivo para projetar, desenvolver, testar e demonstrar programas, e não pode ser usada em produção (seção 1.a.i).
- Os termos não citam contêiner. A Microsoft publica a imagem com Developer no registro e documenta como rodá-la.
- Os termos da 2025 mantêm o uso e dividem a edição em Enterprise Developer e Standard Developer.
- A seção 5 exige aprovação prévia por escrito da Microsoft para divulgar resultado de benchmark. Por isso as capturas têm só a data, e aqui não há tempo nem comparação de desempenho. Se você medir, não publique sem essa aprovação.

`ACCEPT_EULA=Y` é ato seu, de quem leu. Por isso o `docker-compose.yaml` não traz o aceite. Ao passar `Y` com uma edição em `MSSQL_PID`, você declara ter licença válida para aquela edição e versão.

Não confie na trava. O `${ACCEPT_EULA:?}` só barra a variável vazia ou ausente. A imagem 2022 subiu e ficou saudável com `N`, com um texto qualquer e com `1`. Nem a trava nem o contêiner de pé provam que alguém leu.

**Rodar**

Pré-condição: termos lidos, Docker com Compose e a memória que o `README.md` da pasta pede. O projeto é à parte e não depende dos outros Labs.

```bash
cd sqlserver
./preparar.sh
ACCEPT_EULA=Y ./roteiro.sh 2022
```

O roteiro parte de um volume vazio, roda cada etapa, grava a saída e derruba tudo com `docker compose down -v`. Ele reescreve `saidas/2022`: para guardar a sua rodada à parte, passe `SAIDA=<pasta>`. Um passo usa o `python3` da máquina. As etapas que criam os bancos, espelham os Labs 1 a 4 e conferem o resultado contra o Postgres são estas, nesta ordem:

```bash
./sq.sh master 00_erp_e_dw.sql -b
./sq.sh dw 10_bronze_carga.sql -b
./sq.sh dw 11_bronze_foto_precos.sql -b -v dia=2026-10-20
./sq.sh dw 20_silver.sql -b
./sq.sh dw 21_silver_antes_depois.sql
./sq.sh dw 22_fuso.sql
./sq.sh dw 30_gold.sql -b
./sq.sh dw 31_fan_out.sql
./sq.sh erp erp_noite_21.sql -b
./sq.sh dw 11_bronze_foto_precos.sql -b -v dia=2026-10-21
./sq.sh erp erp_noite_22.sql -b
./sq.sh dw 11_bronze_foto_precos.sql -b -v dia=2026-10-22
./sq.sh dw 20_silver.sql -b
./sq.sh dw 30_gold.sql -b
./sq.sh dw 40_preco_update_apaga.sql
./sq.sh dw 70_conferencia_postgres.sql
```

Depois vêm as etapas próprias do T-SQL: a etapa de texto e collation, datas em texto, nulos, deduplicação, `MERGE` e recarga, chave substituta, versões, sintaxe do Postgres que não passa, erro na recarga e texto só com tab. Cada uma tem arquivo em `lab/sqlserver/saidas/2022/`, e o capítulo 17 as lê.

Saída esperada, em trechos. Primeiro, a trava e o certificado, em `lab/sqlserver/saidas/2022/lab0_ambiente.txt`:

```text
$ env -u ACCEPT_EULA docker compose config --quiet
error while interpolating services.mssql.environment.ACCEPT_EULA: required variable ACCEPT_EULA is missing a value: read the SQL Server license terms linked in README.md, then rerun with ACCEPT_EULA=Y to accept them
[exit 1, 2026-11-03]

Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : SSL Provider: [error:0A000086:SSL routines::certificate verify failed:self-signed certificate].
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Client unable to establish connection. For solutions related to encryption errors, see https://go.microsoft.com/fwlink/?linkid=2226722.
[exit 1, 2026-11-03]
```

O segundo erro também é de propósito: sem `-C`, o `sqlcmd` recusa o certificado autoassinado do contêiner. Ele fica em `/opt/mssql-tools18/bin`; o caminho antigo, `/opt/mssql-tools/bin`, não existe nas imagens testadas. O `sq.sh` passa `-C` e usa a senha em `SQLCMDPASSWORD`, porque a documentação chama `-P` de inseguro.

Depois, a conferência contra o Postgres, em `lab/sqlserver/saidas/2022/lab5_conferencia_postgres.txt`:

```text
item|postgres|sql_server|resultado
----|--------|----------|---------
gold.dim_produto, linhas|8.00|8.00|bate
gold.dim_produto, membro -1|1.00|1.00|bate
gold.fct_vendas, vendas no membro -1|.00|.00|bate
receita paga, dia 20|430.90|430.90|bate
receita paga, total|836.10|836.10|bate
fan-out 1, receita dobrada|850.90|850.90|bate

(32 rows affected)
```

As 32 linhas dão `bate`, nenhuma `DIVERGE`. O mesmo vale na 2025 Enterprise Developer e na 2025 Standard Developer. A conferência não exercita a collation: quem testa isso é a etapa de texto e collation.

Na 2025, o `MSSQL_PID` decide a edição. A tabela da documentação lista `EnterpriseDeveloper` e `StandardDeveloper`, sem `Developer`, e o exemplo de Docker da mesma página passa `Developer`. Veja o que sobe de fato:

```bash
ACCEPT_EULA=Y ./roteiro.sh 2025
ACCEPT_EULA=Y ./edicoes_2025.sh
ACCEPT_EULA=Y MSSQL_PID=StandardDeveloper SAIDA=/tmp/standard ./roteiro.sh 2025
```

```text
MSSQL_PID=Developer
Enterprise Developer Edition (64-bit) 3
MSSQL_PID=EnterpriseDeveloper
Enterprise Developer Edition (64-bit) 3
MSSQL_PID=StandardDeveloper
Standard Developer Edition (64-bit) 2
```

O número é o `EngineEdition`. Essa saída está em `lab/sqlserver/saidas/2025/lab0_edicoes.txt`.

**O limite**

Rodou em Linux, em contêiner, com uma instância só. A réplica é um banco comum lido por sinônimos, sem grupo de disponibilidade. Não sabemos a versão, a edição, a collation nem a tecnologia de réplica do seu banco. Confira antes de copiar.

> Verificação: nível 3, em 2026-11-03, em Linux, com `mcr.microsoft.com/mssql/server:2022-CU27-GDR1-ubuntu-22.04` e `2025-CU10-ubuntu-24.04`. Comando: `ACCEPT_EULA=Y ./roteiro.sh 2022`, e os da 2025 acima. Termos em nível 1. O teste com outros valores de `ACCEPT_EULA` não está nas capturas. Saídas: `lab/sqlserver/saidas/2022/`, `lab/sqlserver/saidas/2025/` e `lab/sqlserver/saidas/diferencas_2025_enterprise_standard.txt`.

##### Lab 9: Que SQL um relatório roda

"Como descubro de onde vem o número que o sistema mostra?"

**Antes do comando: a licença.** Este Lab também sobe o SQL Server 2022 Developer. Valem os termos e os avisos do Lab 8. Leia antes de passar `ACCEPT_EULA=Y`.

Pré-condição: termos lidos e a memória que o `README.md` da pasta pede. O projeto é à parte. Um sistema fictício gera um relatório de faturamento, e você descobre o que ele rodou.

```bash
cd linhagem
./preparar.sh
ACCEPT_EULA=Y ./rodar.sh
```

O `rodar.sh` roda do zero, reescreve `saidas/`, remove contêineres e volumes no fim e mantém as imagens. Depois, leia as capturas em `lab/linhagem/saidas/`. Comece por estas três.

No Postgres, em `lab/linhagem/saidas/pg_02_statements.txt`, o relatório rodou duas vezes com valores diferentes e virou uma linha, com `calls` igual a 2 e `trim(cliente) = $1`. Em geral o valor não fica ali, e isso não é garantia: veja o capítulo 18.

No SQL Server, em `lab/linhagem/saidas/mssql_01_extended_events.txt`, a sessão filtrada pelo nome da aplicação mostra a chamada com os valores:

```text
$ bin/ms sa -i /scripts/11_xe_ler_arquivo.sql
evento|aplicacao|login|objeto|texto
------|---------|-----|------|-----
rpc_completed|erp_relatorios|app_relatorio|faturamento_por_loja|exec relatorios.faturamento_por_loja '2026-10-20','2026-10-22'
```

No dbt, em `lab/linhagem/saidas/dbt_01_linhagem.txt`, a exposição (exposure) declarada à mão lista tudo o que alimenta o painel, até as fontes:

```text
$ # The exposure selects what feeds it, up to the sources.
docker compose --profile dbt run --rm -T --no-deps dbt dbt ls --select +exposure:relatorio_faturamento_diretoria --output name 2>&1 | grep -vE 'Running with|Registered adapter|Found ' || true
relatorio_faturamento_diretoria
mart_faturamento_por_loja
stg_itens
stg_lojas
stg_pedidos
erp.itens_pedido
erp.lojas
erp.pedidos
```

A mesma captura mostra `dbt docs serve` respondendo sem conta:

```text
/ 200 text/html
/manifest.json 200 application/json
/catalog.json 200 application/json
```

**O limite**

Rodou em Linux, em contêiner, contra uma aplicação fictícia. Nada foi testado em Windows, em Power Query nem no monitor de um ERP. A página gráfica de linhagem não foi aberta em navegador: a prova é o HTTP 200 de dentro do contêiner e o manifesto. Antes de ligar qualquer captura num banco de verdade, leia o capítulo 18.

> Verificação: nível 3, em 2026-11-03, em Linux. Comando: `ACCEPT_EULA=Y ./rodar.sh`, com `postgres:16.15-alpine`, `mcr.microsoft.com/mssql/server:2022-CU27-GDR1-ubuntu-22.04`, `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0. Saídas: `lab/linhagem/saidas/`.

##### 20.2 Como deixo a máquina como estava?

"Terminei. O que sobra aqui?"

Pare e pense no que apaga. Este comando remove o contêiner, a rede e o volume do projeto. Todas as tabelas do laboratório vão junto: bronze, silver, gold, snapshots e registro de carga.

```bash
docker compose --profile dbt down -v
```

```text
 Container modelagem-lab-postgres-1  Removed
 Volume modelagem-lab_postgres-db-volume  Removed
 Network modelagem-lab_default  Removed
```

Ficam as imagens, o `.env` e os arquivos da pasta. Para refazer, volte ao Lab 0. Os Labs 8 e 9 já derrubam o próprio projeto no fim do roteiro. Se você subiu o Lab 8 à mão, o `README.md` da pasta traz o comando.

> Verificação: nível 3, em 2026-11-03, em Linux. Saída: `lab/saidas/lab0_subir_do_zero.txt`, em que as imagens seguem listadas depois do `down -v`.

Com roteiro, você viu o número certo, o número dobrado e quem parou. No próximo capítulo, o roteiro some: exercícios com entregável e critério de correção, e um mini-desafio para achar sozinho a causa de cada número. O gabarito comentado fica com o mentor.

#### 21. Exercícios, entregáveis e mini-desafio

"Li tudo e rodei o laboratório. Como sei que consigo fazer sozinho?"

Fazendo, sem roteiro. São três níveis. O conceitual pede uma decisão, o cenário pede um diagnóstico e o prático pede prova na tela. O mini-desafio leva três números a uma reunião, e você descobre qual está certo e por que os outros erram.

Cada exercício traz objetivo, contexto, entregável e critério de correção. O critério diz o que o mentor confere, não a resposta. O gabarito comentado existe, foi executado no mesmo laboratório e fica com o mentor: ele abre na call, depois de ver o seu entregável. Tente sem ele. Leve o entregável: o mentor vai pedir para ver, não para ouvir.

Tudo roda no laboratório do capítulo 20, com o estado dos Labs 1 a 4. O Exercício 6 e o mini-desafio têm uma parte opcional em dbt, que pede o Lab 5. Os arquivos de entrada novos estão em `lab/sql/`, do `60` ao `63`.

##### 21.1 Nível conceitual

"Antes de abrir o editor, sei decidir?"

**Exercício 1: Qual é o grão?**

Objetivo: escrever o que uma linha significa e provar a frase com uma consulta.

Contexto: oito tabelas do laboratório, depois do Lab 4: `bronze.pedidos`, `silver.pedidos`, `bronze.pagamentos`, `bronze.produtos_foto`, `silver.produtos_vigencia`, `gold.fct_vendas`, `gold.dim_produto` e `gold.vendas_por_dia`.

Entregável:

1. Para cada tabela, a frase "uma linha é..." e a chave que essa frase promete.
2. Para cada chave, a consulta `GROUP BY chave HAVING count(*) > 1`, com o resultado.
3. Para toda tabela em que a chave mais óbvia repete, a explicação de por que ela repete sem que o dado esteja errado.

Critério de correção:

- A frase vem antes da consulta. Quem roda a consulta primeiro e escreve a frase para caber no resultado inverteu o caminho.
- A chave é a menor que torna a frase verdadeira, e a consulta volta vazia para ela.
- Quando a chave natural repete, a resposta diz o que mais entra na chave e o que a repetição significa no negócio.
- Grãos diferentes não aparecem misturados numa mesma fato. O capítulo 5 explica por quê.

**Exercício 2: Silver ou gold?**

Objetivo: aplicar o critério da mentoria do capítulo 4 a regras que você ainda não viu classificadas.

Contexto: oito regras. Algumas são da tabela nova do Exercício 10.

1. Converter para hora local a data de registro de cada devolução, gravada em UTC.
2. Ficar com a última carga de cada devolução que chegou duas vezes.
3. Traduzir o motivo da devolução para uma lista fechada, com um valor para o que ninguém mapeou.
4. Somar o valor devolvido por dia.
5. Pôr, na linha de cada venda, o preço de tabela que valia no dia.
6. Trocar por zero o custo que veio nulo.
7. Mostrar o fornecedor ao lado de cada venda, para um relatório de compras.
8. Montar o período de cada preço a partir das fotos diárias.

Entregável: uma tabela com a regra, a camada e a resposta às duas perguntas do capítulo 4. A regra resume várias linhas num número de negócio? Ela traz para a linha outro assunto do negócio? Para cada regra que você acha que não deveria existir do jeito que está escrita, diga por quê.

Critério de correção:

- Cada regra tem um lugar só, e a resposta chega a ele pelas duas perguntas, não pela intuição.
- Se uma regra muda o grão e mesmo assim fica na silver, a resposta diz por que fica.
- Pelo menos uma regra pede mais do que uma camada: um cuidado de modelagem antes do JOIN, ou um teste. A resposta aponta qual.
- A resposta diz o que fazer com a regra que esconde falha de origem, em vez de só escolher a camada dela.

**Exercício 3: Qual degrau?**

Objetivo: escolher o degrau pelo sinal, não pela ferramenta.

Contexto: a escada do capítulo 19, do degrau 0 (planilha e Power Query) ao 4 (plataforma paga). Cinco situações:

1. Você está descobrindo, sozinho, de onde vem o número de faturamento do ERP.
2. Dois painéis mostram receita paga diferente para o mesmo mês. Cada um tem a regra no próprio Power Query.
3. Um script SQL guardado no Git roda toda noite. A segunda pessoa do time vai começar a rodá-lo, e a diretoria recebe o número toda segunda.
4. Há views encadeadas no banco. A ordem de execução vive num documento, e ninguém responde o que quebra se uma coluna mudar.
5. O diretor pede o preço de ontem de um produto, e a origem sobrescreve o preço toda noite.

Entregável: uma tabela com a situação, o degrau em que ela está, o degrau que você indicaria e o sinal que decidiu. Em uma linha, diga o que faria você não subir.

Critério de correção:

- O sinal citado está na situação descrita, não no nome de uma ferramenta.
- Ficar no mesmo degrau é resposta aceita, quando o sinal não apareceu.
- Pelo menos uma situação pede uma mudança de modelagem antes de qualquer troca de degrau. A resposta diz qual e que mudança.

##### 21.2 Nível cenário

"Deu número errado e ninguém viu erro. Por onde começo?"

Os seis cenários aconteceram no laboratório, com dados sintéticos. A pergunta é sempre a mesma: o que o SQL fez, e o que ninguém testou.

**Exercício 4: O número subiu, e o conserto do colega**

Objetivo: reconhecer o fan-out entre dois lados "muitos" do mesmo pedido e recusar o `DISTINCT` como conserto.

Contexto: para mostrar a forma de pagamento ao lado da receita, um colega juntou a fato de vendas aos pagamentos. O total saiu acima dos 836,10 da gold. Ele trocou a soma por `SUM(DISTINCT)`, e o total caiu para 716,10. A consulta dele é a do Lab 3:

```sql
SELECT sum(f.valor_item) AS receita_com_join,
       sum(DISTINCT f.valor_item) AS receita_com_sum_distinct
FROM gold.fct_vendas f
JOIN bronze.pagamentos pg USING (pedido_id)
WHERE f.status = 'pago';
```

> Verificação: nível 3. `docker compose exec -T postgres psql -U dw -d dw -f /sql/31_fan_out.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Trecho de `lab/sql/31_fan_out.sql`. Saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`.

Entregável:

1. Por que o total subiu, com a consulta que mostra quantas linhas cada pedido ganhou no JOIN.
2. Que venda legítima o `SUM(DISTINCT)` descartou, com a consulta que prova.
3. A consulta certa, que devolve a receita e o valor pago lado a lado, e as duas somas.
4. Um teste que volta vazio na consulta certa e com linhas na do colega.

Critério de correção:

- A causa é dita em termos de grão: itens e pagamentos são dois lados "muitos" do mesmo pedido.
- A venda descartada aparece por chave, com pedido e item, não por palpite.
- A consulta certa não multiplica linha nenhuma, e as duas somas batem com a gold.
- O teste aparece com o resultado nas duas consultas. Nenhuma parte da resposta usa `DISTINCT` para fechar o número.
- Excelente: a resposta liga o caso à recomendação do Kimball de não juntar duas fatos pelas chaves, e sim responder cada lado numa passada separada e juntar pelos atributos comuns.

**Exercício 5: O atendimento depois do fechamento**

Objetivo: provar o sentido da conversão de fuso e escrever o teste que pega o erro.

Contexto: o painel de atendimentos mostra um atendimento à 00h25 numa loja que fecha às 22h. O sistema de atendimento grava UTC numa coluna sem fuso, `bronze.atendimentos.criado_em_utc`. O horário de fechamento de cada loja está em `silver.lojas.fecha_as`. Alguém propõe um teste: "nenhum atendimento depois do horário de fechamento", comparando a hora do atendimento com `fecha_as`.

Entregável:

1. A explicação do 00h25, em duas frases.
2. A conversão certa, escrita num lugar só.
3. A contagem de atendimentos por dia, lida como está e convertida.
4. O teste proposto, rodado sobre a hora lida como está e sobre a hora convertida, com o resultado dos dois.
5. Se o teste proposto não pegar o erro, um teste que pegue, com toda suposição que ele faz escrita ao lado.

Critério de correção:

- A conversão declara a origem em UTC antes de levar para `America/Sao_Paulo`, e acontece uma vez só.
- A resposta diz quantas horas separam a leitura errada da certa e em que sentido.
- O teste final volta com linhas na leitura errada e vazio na certa.
- Toda informação que não está no dado aparece escrita como suposição, com quem pode confirmá-la.

**Exercício 6: Um valor novo de status**

Objetivo: decidir o que fazer com o valor que ninguém mapeou.

Contexto: a silver de pedidos traduz o status assim, no Lab 1:

```sql
       lower(trim(status)) AS status_origem,
       CASE lower(trim(status))
           WHEN 'pago' THEN 'pago'
           WHEN 'cancelado' THEN 'cancelado'
           WHEN 'pendente' THEN 'pendente'
           ELSE 'desconhecido'
       END AS status,
```

> Verificação: nível 3. `docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/20_silver.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Trecho de `lab/sql/20_silver.sql`. Saída em `lab/saidas/lab1_silver_a_mao.txt`.

Na semana que vem, a origem começa a mandar `estornado`. No projeto dbt, o teste `assert_status_desconhecido` já avisa uma linha em todo `dbt build`.

> Verificação: nível 3, em 2026-11-03, com `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `postgres:16.15-alpine`: `docker compose --profile dbt run --rm dbt dbt build`, com `WARN 1 assert_status_desconhecido` e `WARN=2` no resumo. Saída em `lab/saidas/lab5_projeto_dbt.txt`.

Entregável:

1. O que acontece com `estornado` com esse `CASE`, e o que aconteceria sem o `ELSE`, com a consulta que mostra os dois.
2. O pedido que hoje cai em `desconhecido` e o valor que veio da origem.
3. A decisão: o teste para a carga ou só avisa? E quem decide para onde vai `estornado`?
4. O que muda na receita paga em cada escolha.

Critério de correção:

- A resposta não apaga o `ELSE` nem traduz `estornado` por conta própria para outro valor.
- O pedido em `desconhecido` aparece com o valor de origem ao lado.
- A decisão de parar ou avisar usa a pergunta do capítulo 13: publicar com essa linha deixa o número errado para quem decide?
- O aviso tem dono, com nome do papel e quando ele olha.
- Opcional, com o Lab 5: a resposta mostra o mesmo valor novo no modelo `stg_pedidos` e o teste que pega.

**Exercício 7: O preço de ontem**

Objetivo: responder a pergunta de histórico pela vigência, não pela origem.

Contexto: o diretor pergunta por quanto estava o caderno no dia 20. A origem, hoje, mostra 20,00. Depois dos Labs 1 e 4, a silver tem `silver.produtos_vigencia`, montada a partir das fotos diárias da bronze.

Entregável:

1. A consulta que devolve o preço de tabela do caderno no dia 20, com o filtro de vigência que você escolheu.
2. A mesma consulta para o dia 22, o dia da troca, e a prova de que ela devolve uma versão só.
3. A resposta para o dia 19, e por quê.
4. Em uma frase, por que a origem não responde essa pergunta.

Critério de correção:

- O filtro devolve uma versão só em qualquer dia, inclusive no dia da troca, e trata a versão sem fim.
- A resposta do dia 22 mostra a contagem de versões casadas, não só o preço.
- A resposta do dia 19 sai da consulta, não de suposição, e explica o resultado.
- A origem aparece como fonte do preço de hoje, nunca do de ontem.

**Exercício 8: O script que saiu com 0**

Objetivo: fazer a falha aparecer e proteger a carga anterior.

Contexto: a recarga noturna apaga a tabela e insere a carga nova. A carga de ontem deixou uma linha, de id 0. Hoje, o segundo `INSERT` manda texto onde vai número. O arquivo `lab/sql/62_exercicio_recarga_que_falha.sql`:

```sql
-- Exercise input: a reload that breaks in the middle, the second insert sends text where a number belongs.
DELETE FROM silver.recarga_exemplo;
INSERT INTO silver.recarga_exemplo VALUES (1, 10.00);
INSERT INTO silver.recarga_exemplo VALUES (2, 'dez');
INSERT INTO silver.recarga_exemplo VALUES (3, 30.00);
```

O `61` prepara a carga de ontem. Rode-o antes de cada tentativa:

```bash
docker compose exec -T postgres psql -U dw -d dw -q -v ON_ERROR_STOP=1 -f /sql/61_exercicio_recarga_preparar.sql
```

O `63` mostra que ids a tabela guarda. Logo depois do `61`, só o da carga de ontem:

```bash
docker compose exec -T postgres psql -U dw -d dw -At -f /sql/63_exercicio_recarga_estado.sql
```

```text
0
[exit 0, 2026-11-04]
```

Do jeito padrão, sem opção nenhuma:

```bash
docker compose exec -T postgres psql -U dw -d dw -f /sql/62_exercicio_recarga_que_falha.sql
```

```text
DELETE 1
INSERT 0 1
psql:/sql/62_exercicio_recarga_que_falha.sql:4: ERROR:  invalid input syntax for type numeric: "dez"
LINE 1: INSERT INTO silver.recarga_exemplo VALUES (2, 'dez');
                                                      ^
INSERT 0 1
[exit 0, 2026-11-04]
```

E o `63`, depois:

```text
1,3
[exit 0, 2026-11-04]
```

> Verificação: nível 3. `postgres:16.15-alpine`, com `psql` 16.15, executado em 2026-11-04, em Linux. Saída em `lab/saidas/exercicios_enunciados.txt`, que roda o `60` do Exercício 10 e depois o `61`, o `63`, o `62` e o `63` de novo, nessa ordem.

Entregável:

1. O que a tabela guarda depois, e o que sumiu.
2. O comando que sai com código diferente de zero e deixa a carga de ontem intacta, provado pelo `63`.
3. Uma tabela com cada combinação de opções que você testou, o código de saída e o que ficou na tabela.
4. Em duas frases, por que o código de saída importa quando quem roda o script é um orquestrador.
5. Opcional, se o seu banco é SQL Server: por que `SET XACT_ABORT ON` com `sqlcmd -b` não é o mesmo par, com o caso do capítulo 17 em que a carga parcial fica.

Critério de correção:

- Cada linha da tabela vem de uma rodada capturada, depois do `61`, e não da lembrança do capítulo 19.
- A resposta separa duas coisas: o erro aparecer e o estado ficar protegido. Uma opção dá a primeira, outra dá a segunda.
- A frase sobre o orquestrador diz o que ele faz com a tarefa quando o código de saída não é zero.

**Exercício 9: Dois relatórios, três números**

Objetivo: achar onde a regra diverge, dar nome a cada número e registrar qual vale.

Contexto: o relatório A soma a receita paga com `status = 'pago'`. O relatório B soma com `lower(trim(status)) = 'pago'`. Os dois leem `replica.pedidos`, nos mesmos dias. Na mesma reunião, aparecem mais três números com o mesmo nome. Sobre os dados do laboratório, três consultas chamadas "receita paga" devolveram 836,10, 840,20 e 842,20, somados os três dias.

> Verificação: nível 3, com `postgres:16.15-alpine`, em 2026-11-04, sobre a gold do laboratório. Os três números valem como resultado esperado. A consulta de cada um é parte do exercício.

Entregável:

1. Os totais de A e de B e os pedidos que explicam a diferença, com o status como veio da origem.
2. Que pergunta cada um dos três números responde, com a consulta de cada um sobre a gold e a silver.
3. O motivo da diferença entre o primeiro e o segundo, ou a frase que diz por que o dado não traz esse motivo.
4. O registro mínimo do capítulo 18 para "receita paga", com dono.

Critério de correção:

- A diferença entre A e B aparece pedido a pedido.
- A resposta não escolhe sozinha a regra que vale: diz quem arbitra e onde a regra passa a morar.
- Os três números ganham três nomes diferentes, cada um com a sua pergunta.
- Se o dado não explica uma diferença, a resposta diz isso e não inventa o motivo.
- Excelente: a resposta diz onde a regra deixa de morar. Do lado do Power BI, a Microsoft recomenda tirar a preparação do Power Query de cada arquivo e centralizá-la num dataflow, para chegar a uma fonte única da verdade. A página trata do Dataflow Gen1, legado, e indica o Gen2.

##### 21.3 Nível prático

"Consigo levar uma tabela nova do cru até o número, sozinho?"

**Exercício 10: A silver das devoluções**

Objetivo: levar uma tabela nova da bronze à silver, com o grão declarado, testes e o número registrado.

Contexto: a rede de lojas passou a receber devoluções. O arquivo `lab/sql/60_exercicio_devolucoes_bronze.sql` cria `bronze.devolucoes` do jeito que a origem entregou e mostra o conteúdo:

```bash
docker compose exec -T postgres psql -U dw -d dw -v ON_ERROR_STOP=1 -f /sql/60_exercicio_devolucoes_bronze.sql
```

```text
 id | pedido_id | item_seq |     motivo      | valor_devolvido | valor_texto |  registrada_em_utc  |   carregado_local   
----+-----------+----------+-----------------+-----------------+-------------+---------------------+---------------------
  1 |       101 |        1 |  DEFEITO        |           60.00 | 60,00       | 2026-10-21 14:10:00 | 2026-10-22 06:00:00
  2 |       104 |        2 | troca           |           10.90 | 10,90       | 2026-10-21 00:30:00 | 2026-10-22 06:00:00
  3 |       106 |        1 | em analise      |           33.30 | 33,30       | 2026-10-22 00:40:00 | 2026-10-22 06:00:00
  3 |       106 |        1 | Defeito         |           33.30 | 33,30       | 2026-10-22 00:40:00 | 2026-10-23 06:00:00
  4 |       108 |        2 | arrependimento  |                 |             | 2026-10-22 16:00:00 | 2026-10-23 06:00:00
  5 |       109 |        1 | Extraviado      |           60.00 | 60,00       | 2026-10-22 18:20:00 | 2026-10-23 06:00:00
(6 rows)
```

> Verificação: nível 3. O comando acima, com `postgres:16.15-alpine`, executado em 2026-11-04, em Linux. Trecho da saída em `lab/saidas/exercicios_enunciados.txt`: só a consulta final, sem o aviso do `DROP` e as linhas de `CREATE` e `INSERT`.

A coluna `registrada_em_utc` é UTC gravado numa coluna sem fuso, como nos atendimentos. A `_carregado_em`, que a consulta mostra em hora local como `carregado_local`, diz quando cada linha chegou à bronze.

Entregável, levado à call:

1. A frase do grão, escrita antes do SQL, e a chave que ela promete.
2. O SQL que cria `silver.devolucoes`, com um comentário em inglês em cada decisão que não é óbvia.
3. Pelo menos três testes que precisam voltar vazios. Um deles na chave do grão e um na ligação com `silver.itens`.
4. Dois avisos que voltam linha de propósito, cada um com o que conta, por que avisa em vez de parar e quem olha.
5. O número: valor devolvido por dia local, com o registro mínimo do capítulo 18.
6. O mesmo número calculado direto da bronze, sem os tratamentos, e a diferença explicada linha a linha.

Critério de correção:

- O grão vem antes do SQL, e a diferença de contagem entre bronze e silver está explicada.
- Fica uma linha por devolução, escolhida por uma regra escrita sobre qual carga vale. Nada de `DISTINCT`.
- O texto do motivo é padronizado, o `CASE` tem `ELSE` e o valor original continua visível numa coluna.
- O valor que não veio fica nulo, não vira zero, e um aviso conta quantos são.
- A hora é convertida de UTC uma vez, e o dia local sai da hora convertida.
- A coluna redundante sai, com o motivo escrito.
- Os testes voltam vazios, e os avisos voltam exatamente o que você previu antes de rodar.
- O registro tem os oito campos, e o campo dono está preenchido.

Esse é o entregável que a rubrica do próximo capítulo usa na call.

##### 21.4 Mini-desafio: três números, uma reunião

"Três números para a mesma receita. Qual está certo, e por que os outros erram?"

**Enunciado**

Segunda de manhã. Três números chegam à reunião, todos de consultas que rodaram sem erro sobre os dados do laboratório:

1. Receita paga do dia 20: 430,90, no painel da gold.
2. Receita paga do dia 20: 850,90, numa planilha que mostra o fornecedor de cada venda.
3. Valor do item 2 do pedido 108, vendido no dia 22: 160,00, numa conferência que liga cada item ao preço de tabela vigente. O item vale 80,00.

> Verificação: nível 3. Os três números saem de `docker compose exec -T postgres psql -U dw -d dw -f /sql/31_fan_out.sql` e de `docker compose exec -T postgres psql -U dw -d dw -f /sql/40_preco_update_apaga.sql`. Postgres 16.15, executado em 2026-11-03, em Linux. Saídas em `lab/saidas/lab3_gold_estrela_e_fan_out.txt` e `lab/saidas/lab4_preco_update_e_scd2.txt`.

Tente sem abrir esses dois scripts. A verificação está aqui para você saber de onde os números vieram, não para servir de cola. Faça o mini-desafio antes de abrir o capítulo 23.

Entregável:

1. A causa de cada número, em uma frase.
2. A consulta que prova cada causa. Para o 430,90, a prova de que ele está certo por pelo menos dois caminhos independentes.
3. A correção de cada consulta errada, com o número que ela devolve depois.
4. Um teste, em SQL puro, que volta com linhas nas duas consultas erradas e vazio nas duas corrigidas.
5. Opcional, com o Lab 5: repita o erro do número 3 no modelo `fct_vendas` do projeto dbt e rode `dbt build`. Anote que teste parou, se algum parou, e o que aconteceu com `vendas_por_dia`. Guarde uma cópia do modelo antes de editar e volte o arquivo ao original no fim.

**Dicas**

1. Comece pelo grão. Uma linha da fato é um item de pedido. Conte quantas linhas cada consulta devolve por item.
2. Para o 430,90, some o mesmo dia por um caminho que não passe pela fato.
3. O número 3 envolve o dia em que o preço trocou. Olhe os limites do filtro de vigência.
4. Um mesmo tipo de teste pega os dois erros.

**Como o mentor confere**

- Cada causa é dita em termos de grão ou de intervalo, não de ferramenta.
- A prova do 430,90 não depende da fato.
- As correções devolvem 430,90 no dia 20 e 80,00 no item.
- O teste é um só, e você mostra o resultado dele nas quatro consultas.
- Na parte em dbt, a resposta separa o que parou do que continuou publicado, e diz se o número da gold mudou.

A solução comentada fica com o mentor. Leve o mini-desafio resolvido para a call, junto do Exercício 10.

##### 21.5 Como o código deste capítulo foi verificado

- Entradas dos Exercícios 8 e 10: nível 3. Arquivos `lab/sql/60_exercicio_devolucoes_bronze.sql` a `lab/sql/63_exercicio_recarga_estado.sql`, executados em 2026-11-04, em Linux, com `postgres:16.15-alpine` e `psql` 16.15, pelos comandos citados nos exercícios. Saída em `lab/saidas/exercicios_enunciados.txt`.
- Trechos e números dos Exercícios 4 e 6 e do mini-desafio: nível 3, em 2026-11-03, com os mesmos comandos dos Labs 1, 3, 4 e 5. Saídas em `lab/saidas/lab1_silver_a_mao.txt`, `lab/saidas/lab3_gold_estrela_e_fan_out.txt`, `lab/saidas/lab4_preco_update_e_scd2.txt` e `lab/saidas/lab5_projeto_dbt.txt`.
- Números do Exercício 9: nível 3, em 2026-11-04, sobre a gold do laboratório, citados como resultado esperado.
- Gabaritos: todo exercício que pede consulta tem gabarito executado em nível 3, em 2026-11-04, num projeto Docker isolado com o mesmo laboratório, `postgres:16.15-alpine`, `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0. Os Exercícios 2 e 3 têm gabarito em prosa. Os gabaritos ficam com o mentor.
- Nada deste capítulo rodou em Windows, em Power Query ou em SQL Server. A parte opcional de SQL Server do Exercício 8 se apoia no Lab 8, do capítulo 17.

Com o entregável na mão, falta saber como o mentor vai ler o que você trouxe. O próximo capítulo é a rubrica da call.

#### 22. Rubrica de validação da aprendizagem

"Como sei que aprendi, e não só que acompanhei?" A rubrica responde. Ela é o que o mentor usa na call. Sem ela, a avaliação vira impressão. Os níveis abaixo são critério da mentoria.

##### 22.1 Como aplicar na call

**O que levar.** Leve o entregável do capítulo 21: a silver da tabela nova, com grão declarado, teste e registro do número. Leve também o mini-desafio resolvido.

**Como funciona na prática.** O mentor escolhe uma regra do seu entregável e pergunta por que ela está ali. Depois pede para você rodar a consulta que prova. Vale o que você mostra e explica, não o que você diz que sabe.

**Como ler o resultado.** Cada critério recebe um nível pela evidência vista na call. Insuficiente não é reprovação. Ele aponta o capítulo que você vai rever. Suficiente em todos os critérios já sustenta o trabalho do dia a dia. Excelente é o que se espera de quem revisa o SQL de outra pessoa.

##### 22.2 Os critérios

Vamos ao exemplo que serve de régua. No critério "declara o grão", o insuficiente descreve a tabela pelo relatório: "é a tabela de faturamento". O suficiente escreve a frase antes do SQL: "uma linha é um item de pedido". O excelente prova com consulta e diz o que a frase impede: somar a uma fato de item um valor que está no grão do pedido.

| Critério | Insuficiente | Suficiente | Excelente |
|---|---|---|---|
| Declara o grão (cap. 5) | Descreve a tabela pelo relatório. | Escreve a frase antes do SQL. | Prova com consulta e diz o que a frase impede. |
| Usa critério no nulo e no `CASE` (cap. 7) | Troca todo nulo por zero. Escreve `CASE` sem `ELSE`. | Decide nulo por coluna, com motivo. O `ELSE` trata o valor novo. | Separa o nulo que deve alertar do que tem valor padrão, e escreve o teste que conta. |
| Converte fuso (cap. 8) | Lê o dado em UTC como hora local, ou converte sem saber a origem. | Converte de UTC para `America/Sao_Paulo` uma vez, num lugar só. | Usa um caso como o atendimento depois do fechamento para provar o sentido da conversão. |
| Deduplica por chave (cap. 6) | Esconde a duplicata com `DISTINCT`. | Define a chave e a regra de qual linha fica. | Mostra as duplicatas antes, conta as que saíram e explica de onde vieram. |
| Monta estrela sem fan-out (cap. 9 e 10) | Faz o JOIN e confia no resultado porque não deu erro. | Confere o grão de cada lado antes do JOIN e prova que o resultado não multiplicou linha. | Reconcilia o total da fato com a origem e acha a causa de um número dobrado. |
| Escolhe a forma do histórico (cap. 11 e 12) | Usa `UPDATE` sem perceber o que foi apagado. | Escolhe entre tipo 1 e tipo 2 pela pergunta do negócio, com um filtro de vigência que devolve uma versão só em qualquer dia. | Liga a venda à versão certa, conta o que caiu no membro desconhecido e explica o custo da chave escolhida. |
| Testa grão e chaves (cap. 13) | Não testa, ou olha o resultado a olho. | Tem teste de unicidade, de nulo e de relação, cada um procurando as linhas que desmentem a regra. | Mostra um teste falhando de propósito e diz quem é avisado quando ele falha. |
| Decide o degrau por um sinal (cap. 19) | Escolhe a ferramenta porque ouviu falar dela. | Cita um sinal observado no próprio cenário e decide manter ou subir. | Compara custo e risco dos dois degraus e diz o que faria mudar a decisão. |
| Registra o número (cap. 18) | O número só existe no relatório. | Escreve regra, grão e dono junto do SQL. | Refaz o caminho do número até a origem e explica uma divergência entre dois relatórios. |

**O equívoco comum.** Tratar a tabela como lista de ferramentas decoradas. Nenhum critério pede dbt. Você pode chegar a excelente com SQL à mão, se a evidência estiver lá.

**Como inspecionar.** Antes da call, percorra a tabela sozinho. Para cada critério, separe a consulta ou o trecho que mostra o nível. Onde nada aparecer, comece por lá.

Quando um critério ficar abaixo do esperado, o capítulo seguinte ajuda a achar o erro pelo sintoma.

#### 23. Erros comuns e como corrigir

"O número saiu errado e nada deu erro. Por onde começo?" Pelo sintoma. Cada tabela é um momento do trabalho e vai do que você vê até o capítulo que explica.

Vamos ao exemplo que serve de régua:

- **Sintoma:** a receita dobrou e nenhum erro apareceu.
- **Causa:** JOIN no grão errado.
- **Correção:** agregue antes do JOIN e teste o grão.

**O equívoco comum**

"Não deu erro, então está certo." O banco confere a sintaxe. Ele não sabe o que uma linha deveria significar. Por isso a frase guia vem antes de qualquer correção: antes do SQL, decida o que uma linha significa.

**Como ler as tabelas**

A prova de cada causa está na verificação da seção. A coluna de correção é critério da mentoria. Fora das linhas do dbt, nada aqui pede ferramenta.

##### 23.1 Ao subir o ambiente

"Nem subiu. O que eu errei?" Estes dois dão erro, e esse é o caso bom: você descobre na hora.

| Sintoma | Causa | Correção | Capítulo |
|---|---|---|---|
| `dbt debug` falha com `Required var 'experimentos' not found in config`, mesmo com a variável no bloco `vars`. | `var()` usado no `dbt_project.yml` não enxerga o bloco `vars` do próprio arquivo. | Dê um valor padrão: `var('experimentos', false)`. | 15 |
| `sqlcmd` termina com `certificate verify failed` e saída 1. | Sem `-C`, ele recusa o certificado autoassinado do contêiner. | No contêiner do laboratório, use `-C`, com a senha em `SQLCMDPASSWORD`. A doc chama `-P` de inseguro. | 17 |

> Verificação: nível 3. `var()`: em 2026-11-04, `dbt debug`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, numa cópia que só tira o valor padrão (`lab/checagens/var_sem_padrao/dbt_project.yml`), saída em `lab/saidas/lab9_dbt_var_e_full_refresh.txt`; `lab/saidas/lab5_projeto_dbt.txt` mostra o projeto com o valor padrão. `sqlcmd`: em 2026-11-03, com e sem `-C`, SQL Server 2022 Developer, saída em `lab/sqlserver/saidas/2022/lab0_ambiente.txt`.

##### 23.2 Na silver

"A carga rodou sem erro. O dado está limpo?" O log não responde. Estes são os que passam em silêncio.

| Sintoma | Causa | Correção | Capítulo |
|---|---|---|---|
| Usou `DISTINCT` e a duplicata continua: 11 linhas seguem 11. | `DISTINCT` só remove linha idêntica. As duas versões do pedido 103 diferem no status e nas datas. | Deduplique por chave, com desempate explícito: `row_number() OVER (PARTITION BY id ORDER BY _carregado_em DESC)`. Ficam 10. | 6 |
| A soma não mudou, mas a média caiu de 44,00 para 36,67. | `COALESCE(valor, 0)` escondeu a falha de origem: `count(valor)` dá 5 e `count(*)` dá 6. | Deixe a medida nula. Conte os nulos e avise. | 7 |
| Um status novo vira nulo, sem aviso. | `CASE` sem `ELSE` devolve nulo quando nenhuma condição casa: `estornado` saiu nulo. | Escreva `ELSE` com nome, como `'desconhecido'`, e um teste que conta esse valor. | 7 |
| O horário fica 3 horas fora, e o dia pode mudar. | Sentido errado ou conversão dupla. Para `2026-10-21 00:30` em UTC, o certo é 21:30 do dia 20. Só `AT TIME ZONE 'America/Sao_Paulo'` dá o instante 03:30 UTC, 3 horas depois. Duas conversões dão 18:30, 3 horas antes. | Converta uma vez, na silver: `x AT TIME ZONE 'UTC' AT TIME ZONE 'America/Sao_Paulo'`. | 8 |
| Escreveu `AT TIME ZONE '-03'` e veio 03:30 em vez de 21:30. | Em texto, `'-03'` é especificação POSIX, positiva a oeste, e dá UTC+3. | Use o nome `America/Sao_Paulo`, ou `interval '-03:00'`. | 8 |
| Data de 1900 no SQL Server, ou zero onde não havia número. | Em `TRY_CONVERT`, texto vazio não vira `NULL` em `date` nem em `int`: dá 1900-01-01 e 0. | `NULLIF(TRIM(x), N'')` cobre vazio e espaços. Para tab, passe ao `TRIM` a lista de caracteres. | 17 |
| Rótulo cortado no SQL Server: `'de'` no lugar de `'desconhecido'`. | `ISNULL` usa o tipo do primeiro argumento e trunca, aqui `varchar(2)`. | Use `COALESCE`, que usa o tipo de maior precedência. | 7 e 17 |

> Verificação: nível 3, em 2026-11-03. Postgres 16.15 (`postgres:16.15-alpine`), com `docker compose exec -T postgres psql -U dw -d dw -f /sql/<arquivo>`: `21_silver_antes_depois.sql` para `DISTINCT` e `CASE`, saída em `lab/saidas/lab1_silver_a_mao.txt`; `22_fuso.sql` para fuso e `'-03'`, saída em `lab/saidas/lab2_fuso_e_datas.txt`. Média do `COALESCE`: conta avulsa, fora dos scripts do laboratório. SQL Server 2022: `./sq.sh dw 61_datas_em_texto.sql` e `./sq.sh dw 62_nulos.sql`, saídas em `lab/sqlserver/saidas/2022/lab7_datas_em_texto.txt` e `lab/sqlserver/saidas/2022/lab8_nulos.txt`; o tab com `./sq.sh dw 69_datas_com_tab.sql`, na 2022 e na 2025, em `lab/sqlserver/saidas/2022/lab15_datas_com_tab.txt` e `lab/sqlserver/saidas/2025/lab15_datas_com_tab.txt`. A doc registra o texto vazio só para `numeric` e `decimal`: em `date` e `int`, é comportamento observado.

##### 23.3 Na gold

"O total parece errado, e a consulta roda. Onde olho?" Primeiro no grão. Vamos ver por que o número mudou sem que nada reclamasse.

| Sintoma | Causa | Correção | Capítulo |
|---|---|---|---|
| A receita do dia 20 foi de 430,90 para 850,90, e nenhum erro apareceu. 6 linhas viraram 9. | Fan-out, o JOIN que multiplica linhas: um produto com dois fornecedores repete os itens dele. | Agregue antes do JOIN e teste o grão: `GROUP BY chave HAVING count(*) > 1`. | 5 e 10 |
| Trocou por `SUM(DISTINCT)` e agora falta dinheiro: 716,10 contra 836,10. | `SUM(DISTINCT)` descarta venda legítima de mesmo valor: 120,00 aparece em dois itens. | Agregue cada lado no próprio grão antes do JOIN: 836,10 contra 836,10. | 10 |
| A venda do dia da troca de preço conta em dobro: o item de 80,00 soma 160,00. | `BETWEEN` usa intervalo fechado, e o fim de uma versão é o início da seguinte. | Use intervalo meio aberto: `dia >= valido_de AND dia < valido_ate`. | 11 |
| Teste verde, e há venda sem versão do produto na dimensão. | `relationships` ignora nulo, como `unique` e `accepted_values`. Num teste à parte, sem arquivo publicado, com duas vendas sem versão, `not_null` falhou com 2 e `relationships` passou. | Ponha `not_null` ao lado. Com o membro `'-1'`, os dois passam, então acrescente um teste que conta: ele acusou `WARN 2`. | 12 e 13 |

> Verificação: nível 3, em 2026-11-03. Postgres 16.15, com o mesmo comando: `31_fan_out.sql` para fan-out e `SUM(DISTINCT)`, saída em `lab/saidas/lab3_gold_estrela_e_fan_out.txt`; `40_preco_update_apaga.sql` para `BETWEEN`, saída em `lab/saidas/lab4_preco_update_e_scd2.txt`. `relationships`: num teste à parte, sem arquivo publicado, com `dbt build`, `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0. O `WARN 2`, em 2026-11-04, em `lab/saidas/lab9_dbt_venda_sem_versao.txt`. Vale para o dbt v1: a implementação no v2 não foi conferida.

##### 23.4 Na carga

"Rodei de novo. O que mudou na tabela?" Aqui o erro aparece na segunda execução, ou no código de saída que ninguém leu.

| Sintoma | Causa | Correção | Capítulo |
|---|---|---|---|
| O modelo rodou de novo, sobre a janela de reprocessamento, e ficou com 5 linhas para 4 atendimentos. | Incremental sem `unique_key` só acrescenta, na maioria dos adaptadores. | Declare `unique_key`: no laboratório, o adaptador usou `delete+insert` e ficou com 4. Regra alterada pede `--full-refresh`. | 14 |
| Reprocessou com `ON CONFLICT` e duplicou assim mesmo. | No Postgres, por padrão, dois nulos não colidem em `UNIQUE`, e o `ON CONFLICT` não vê o conflito: 2 linhas. | Não aceite nulo na chave, ou use `UNIQUE NULLS NOT DISTINCT`: 1 linha. | 14 |
| O lote traz a mesma chave duas vezes, e o resultado depende do comando. | No Postgres, `ON CONFLICT DO UPDATE` recusa com `cannot affect row a second time`. `DELETE ... USING` e `INSERT` gravam as duas, sem erro. `MERGE`: cardinalidade se a chave já existe no alvo; unicidade se é nova e há `UNIQUE`; duas linhas se é nova e não há. | Deduplique o lote no próprio grão antes de gravar, e mantenha `UNIQUE` no destino. | 14 |
| O script falhou no meio, apagou a carga anterior, gravou metade da nova e devolveu 0. | Por padrão, o `psql` continua depois do erro e sai com 0. | `psql -v ON_ERROR_STOP=1 --single-transaction`: sai com 3 e preserva o estado anterior. Só a variável deixa a tabela pela metade. Só `--single-transaction` desfaz, mas sai com 0. | 19 |
| No `sqlcmd`, a recarga com erro sai com 0 e a carga parcial fica. | Sem `-b`, o código de saída não muda. Sem `SET XACT_ABORT ON`, a carga parcial é gravada. | Use os dois: saída 1 e estado preservado. O par protege contra erro do motor e contra `THROW`, e não equivale ao do `psql`: com `RAISERROR`, o `COMMIT` roda e a carga parcial fica. `TRY/CATCH` que engole o erro sai com 0 mesmo com `-b`. | 17 |
| A origem só mostra 20,00 para um item vendido a 20,50 dois dias antes. | O `UPDATE` noturno apagou o preço anterior. | Se o negócio pergunta pelo preço da data, guarde a foto diária crua na bronze e monte a vigência na silver: 15 linhas de foto viram 7 versões. | 11 |

> Verificação: nível 3, em 2026-11-03. Incremental: `docker compose --profile dbt run --rm dbt dbt build --select exp_inc_sem_chave exp_inc_com_chave --vars '{experimentos: true}'`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0, saída em `lab/saidas/lab6_testes_que_param.txt`. `UPDATE`: `40_preco_update_apaga.sql`, saída em `lab/saidas/lab4_preco_update_e_scd2.txt`. Chave com nulo e lote: `76_reprocesso_sintetico.sql`, saída em `lab/saidas/lab9_reprocesso_sintetico.txt`, 2026-11-04. `psql`: `79a` a `79c`, saída em `lab/saidas/lab9_psql_erro.txt`, 2026-11-04. `sqlcmd`: SQL Server 2022 e 2025, `./sq.sh dw 64c_recarga_sem_xact_abort.sql` e `./sq.sh dw 64d_recarga_com_xact_abort.sql`, com e sem `-b`, saída em `lab/sqlserver/saidas/2022/lab10_merge_e_recarga.txt`; `RAISERROR`, `THROW` e `TRY/CATCH` com `./sq.sh dw 68a_recarga_raiserror.sql -b`, `68b_recarga_throw.sql -b` e `68c_recarga_try_catch.sql -b`, saídas em `lab/sqlserver/saidas/2022/lab14_erro_na_recarga.txt` e `lab/sqlserver/saidas/2025/lab14_erro_na_recarga.txt`.

No `dbt-postgres`, a macro do `delete+insert` insere o lote inteiro, sem deduplicar. Lemos isso no código (nível 1) e não executamos.

##### 23.5 Na organização

"Dois relatórios, dois números. Qual está certo?" Antes de escolher um, descubra quantas vezes a regra foi escrita.

| Sintoma | Causa | Correção | Capítulo |
|---|---|---|---|
| Mesmos dados, dois números: 130,00 e 170,00. | A mesma regra em dois lugares: `status = 'pago'` num, `lower(trim(status)) = 'pago'` no outro. | Cada regra num lugar só: em SQL no banco, na silver. O relatório lê pronto. | 6 e 19 |

> Verificação: nível 3 como simulação, `postgres:16.15-alpine`, em 2026-11-03, fora dos scripts do laboratório. As duas regras estão em SQL. Não executamos Power Query.

Não achamos página do Microsoft Learn sobre regra duplicada entre Power Query e SQL. A recomendação mais próxima, centralizar a preparação do Power Query num dataflow para chegar a uma fonte única da verdade, está na seção 6.6.

##### 23.6 E quando o sintoma não está aqui?

"O meu erro não aparece em nenhuma tabela. E agora?" Critério da mentoria: três perguntas, nesta ordem.

1. **O que uma linha significa?** Escreva o grão do resultado e rode o teste da chave repetida.
2. **Onde o número mudou?** Compare `count(*)` e a soma antes e depois de cada etapa. Numa etapa que não filtra, não deduplica e não agrega, `count(*)` não deveria mudar. Se mudou, ache a linha que entrou ou saiu.
3. **O que acontece quando falha?** Provoque a falha de propósito. Confira o código de saída e o estado da tabela.

**O limite destas tabelas.** Tudo rodou em Linux, em contêiner. Nada rodou em Windows nem em Power Query. Não conhecemos a versão, a edição e a collation do seu banco. Confirme o sintoma no seu ambiente antes de aplicar a correção.

Achar o erro pelo sintoma resolve o que está na sua frente. O capítulo seguinte olha para o próximo passo, por perfil.

#### 24. Plano de continuidade

"Terminei. E agora?" Depende de onde você está. Aqui há um próximo passo por perfil e o que vem depois na trilha. Falamos de conceito, não de módulo: nada aqui promete material com data.

##### 24.1 Qual é o meu próximo passo?

"Tenho pouco tempo. Por onde sigo?" Escolha a sua linha. O caminho é critério da mentoria.

| Se você | Próximo passo |
|---|---|
| quer só entender do que se trata | Guarde a frase guia. Na próxima tabela que aparecer, pergunte o que uma linha significa. |
| gerencia e quer decidir | Leve ao time as perguntas do capítulo 19. |
| está começando na área | Refaça os Labs 0 a 6 sem olhar a saída. Depois, o exercício prático do capítulo 21. |
| já trabalha com dados | Refaça a silver com uma tabela da própria empresa, em ambiente seu. |
| é engenheiro e mira o próximo nível | Rode o Lab 7 e deixe escrita a decisão sobre a geração do dbt, na seção 24.4. |

##### 24.2 Como levo isso para a minha empresa?

"O meu cenário não é a rede de lojas. Como começo?"

**Quem gerencia** começa, por critério da mentoria, pelas perguntas que vêm antes do SQL: o que uma linha significa e quem é dono do número. Se ouvir "depende" ou "todo mundo", você achou o próximo passo.

**Quem é da área** refaz a silver. O roteiro é critério da mentoria:

1. Traga uma tabela só para um banco seu, descartável. Nunca escreva na produção nem na réplica.
2. Confirme se a empresa permite a cópia. Sem permissão, ou com dado pessoal, use a mesma estrutura com dado inventado.
3. Escreva o grão antes do SQL.
4. Trate nulo, texto, data e fuso (capítulos 6 a 8; no SQL Server, também o 17), com um teste de dado para cada regra (capítulo 13).
5. Compare contagem e total com a origem.

Não conhecemos a versão, a edição nem a collation do seu banco, e o laboratório só rodou em Linux. Confira cada receita no seu ambiente.

**O equívoco comum.** Esperar a ferramenta para começar. SQL à mão serve, e nenhum critério da rubrica do capítulo 22 pede dbt.

##### 24.3 O que fica para os próximos conceitos?

"Sobrou assunto. Quem cuida do resto?" Quatro vizinhos. Confira na trilha o que já está disponível.

| Conceito | O que ele responde | O que você leva daqui |
|---|---|---|
| Orquestração | Quem roda o código, em que ordem e a que horas. | O SQL que você validou vira tarefa. |
| Ingestão e captura de mudanças (CDC, change data capture) | Como o dado chega da origem. | A bronze que recebe e a pergunta: a foto diária ainda atende? |
| Qualidade e governança | Contratos, integração contínua (CI, continuous integration) e testes a fundo. | Os testes do capítulo 13 e o registro do número do capítulo 18. |
| Entrega e IA | Como o número chega a quem pergunta, com a camada semântica. | A estrela e a definição do número. |

**A ponte com a Orquestração.** No Lab 7, a Dag chama o `dbt build` por `BashOperator`, com o dbt num ambiente virtual do Python (virtualenv) criado na construção da imagem. Vamos ver o que acontece quando o dado quebra. Com itens duplicados, o dbt sai com código 1. Isso vira `AirflowException`, e a tarefa e a execução da Dag falham. Refeita a bronze, a mesma Dag volta ao sucesso.

> Verificação: nível 3. Executado em 2026-11-03, em Linux, com Airflow 3.3.2 (imagem `apache/airflow:3.3.2-python3.13`), `dbt-core` 1.12.6 e `dbt-postgres` 1.11.0, contra Postgres 16.15. Comando: `docker compose --profile orquestrador run --rm airflow-teste bash -c "airflow db migrate > /tmp/migrate.log 2>&1 && airflow dags test dbt_rede_de_lojas 2026-10-22"`. Três execuções em `lab/saidas/lab7_orquestrador_roda_dbt.txt`: `success`, `failed` (`ERROR=2`) e `success`.

**A ponte com a entrega.** Com camada semântica, o guia de marts do dbt muda a recomendação: em vez de tabela larga, o mart fica o mais normalizado possível. A terminologia do dbt descreve essa camada como motor de desnormalização (denormalization engine). Inferência: quando ela entrar, reabra a escolha do capítulo 9. Critério da mentoria: pergunta feita a uma IA pede a mesma definição do número do capítulo 18.

##### 24.4 Engenheiro: o dbt v1 vai acabar?

"Fico no v1 ou já migro?"

**O que é.** A dbt Labs já anunciou qual será a última versão menor da linha 1.x (número no capítulo 16). O suporte crítico, de segurança e instalação, vai além da janela normal de um ano, sem data de corte definida e com expectativa de 3 a 5 anos. Ficar no v1 é caminho suportado ("remains fully supported"), mas recursos novos chegam só no v2.

**Como funciona na prática.** Para migrar, a documentação pede quatro coisas: resolver os avisos de depreciação, com o `dbt-autofix` para os que se corrigem automaticamente; testar o projeto com a flag opcional (opt-in) `--use-v2-parser`, na versão indicada no post das distribuições; ter adaptador e autenticação suportados; rodar na última versão do v1 sem avisos de depreciação nem erros. Não verificado: nada disso foi executado aqui.

Sem data de corte, a data precisa ser sua. Critério da mentoria: marque no calendário o dia de reabrir a decisão, com um dono. Nesse dia, responda:

1. O adaptador do seu banco é suportado no v2? Comece pelo capítulo 16.
2. O projeto roda na última versão do v1 sem aviso?
3. Que recurso novo faz falta hoje, com um exemplo?

Inferência: se a primeira resposta for não, a migração espera. Registre o motivo.

**O equívoco comum.** Ler "última versão menor" como fim do suporte. A fonte diz o contrário.

##### 24.5 E o Data Vault?

"Devia ter visto Data Vault?" Não aprofundamos, de propósito. Data Vault é um padrão de modelagem para armazém corporativo, com hubs (chaves de negócio), links (relações) e satellites (atributos descritivos e histórico), que a Databricks coloca na silver do medalhão. A fonte é um post de fornecedor; o livro e o padrão de Linstedt não foram abertos.

##### 24.6 O que guardar?

"Se eu esquecer tudo, o que fica?" Uma frase: antes do SQL, decida o que uma linha significa. Quando um termo travar no caminho, o capítulo seguinte tem a definição em uma frase.

#### 25. Glossário

"Esqueci o que esse termo quer dizer. Onde confiro sem reler o capítulo?" Aqui. Cada termo tem uma definição curta, na mesma grafia dos capítulos. Use a lista para consultar e para alinhar a conversa com o time. Quando duas pessoas usam a mesma palavra com sentidos diferentes, o número também diverge.

Antes do SQL, decida o que uma linha significa. Por isso, se for ler só um termo, leia **Grão**, em 25.2.

##### 25.1 Camadas

"Em que camada isto fica?"

- **Arquitetura medalhão:** Organização do dado em camadas de qualidade crescente: bronze, silver e gold. Prática recomendada, não requisito.
- **Bronze:** Camada do dado cru, como chegou da origem, com validação mínima.
- **Silver:** Camada do dado limpo e validado. Na mentoria, onde mora a regra que conserta registro a registro sem mudar o grão.
- **Gold:** Camada pronta para o negócio. Na mentoria, onde mora o que junta ou agrega, como a estrela.

##### 25.2 Modelo

"O que uma linha significa, e como as tabelas se ligam?"

- **Grão:** O que uma linha da tabela significa. Na fato de vendas, um item de pedido.
- **Fato:** Medição de um evento de negócio, quase sempre numérica.
- **Dimensão:** Contexto do evento, com os atributos usados para filtrar e agrupar.
- **Medida:** Coluna numérica da fato que se resume.
- **Chave natural:** Identificador que vem do sistema de origem.
- **Chave substituta:** Chave própria da dimensão, sem significado de negócio, que identifica uma versão da linha.
- **Esquema estrela:** Modelo dimensional em banco relacional: fatos ligadas às dimensões por chave.
- **One big table:** Uso de mercado para uma tabela só, com todas as colunas de um conceito. Aqui, camada de consumo sobre a estrela.
- **Fan-out:** Nome de uso corrente para o JOIN que multiplica linhas porque uma das tabelas tem mais de uma linha por chave.
- **Drilling across:** Técnica do Kimball que busca respostas separadas em cada fato e as junta pelos atributos comuns.

##### 25.3 Histórico

"O valor mudou. Como guardo o que ele era antes?"

- **SCD:** Dimensão de mudança lenta (slowly changing dimension): técnica para tratar o atributo que muda.
- **SCD tipo 1:** Sobrescreve o valor e perde o histórico.
- **SCD tipo 2:** Cria uma linha nova a cada mudança, com início e fim de vigência.
- **Vigência:** Período em que uma versão vale.
- **Intervalo meio aberto:** Vale do início, inclusive, até o fim, exclusive: `>=` e `<`.
- **Foto:** Cópia agendada do estado de uma tabela num dia. Fica crua na bronze.
- **Snapshot:** Palavra com três sentidos: fato periódica no Kimball, SCD tipo 2 no dbt, carga inicial no CDC.
- **Membro desconhecido:** Linha da dimensão, aqui com chave `'-1'`, que recebe o fato sem versão correspondente.

##### 25.4 Transformação

"Como o SQL vira objeto no banco, e o que acontece quando roda de novo?"

- **Modelo:** No dbt, um `SELECT` salvo em arquivo, que vira objeto no banco ao rodar.
- **Materialização:** Estratégia para guardar o resultado do modelo no banco: view, table, incremental.
- **View:** Consulta salva: não guarda dado e roda a cada uso.
- **Table:** Resultado gravado em tabela, refeito a cada execução.
- **Incremental:** Modelo que processa só parte dos dados a cada execução, sobre o que já existe.
- **Idempotência:** Rodar de novo dá o mesmo resultado de rodar uma vez.
- **ELT:** Extrair, carregar e transformar no destino, com o processamento dele.

##### 25.5 Testes

"Como provo que o número está certo, e de onde ele veio?"

- **Teste de dado:** Consulta que busca as linhas que desmentem uma regra; zero linhas, passou.
- **Linhagem:** Como o dado se move, onde é transformado e onde é consumido.
- **Definição do número:** O que o número significa, com regra, grão e dono, escrita junto do SQL.

##### 25.6 Ferramenta e banco

"Esse nome é do dbt, do Postgres ou do SQL Server?"

- **OLTP:** Banco que grava transações, muito normalizado para isso.
- **Réplica:** Cópia do banco mantida pela replicação; aceitar leitura depende da tecnologia. Em hot standby no Postgres, não aceita escrita nenhuma.
- **Adaptador:** Pacote que liga o dbt a um banco específico.
- **dbt v1 e dbt v2:** As duas gerações do dbt. A v1 é a linha 1.x; a v2 é a geração nova, com as distribuições `dbt` e `dbt-oss`.
- **T-SQL:** O dialeto SQL do SQL Server.
- **Collation:** Regra do banco para ordenar e comparar texto: caixa, acento, página de código.
- **Query Store:** Recurso do SQL Server que guarda, por banco, consultas, planos e contagens.
- **Extended Events:** Recurso do SQL Server para capturar eventos, com filtro, por uma sessão criada para isso.

Com os termos à mão, a seção seguinte reúne as referências e as fontes para você conferir cada afirmação na origem.

#### Referências

"Quero ir à fonte. Por onde começo?" Comece por estas páginas. São a documentação principal do que vimos, abertas em 2026-11-03. A lista completa, por grupo, vem na seção seguinte.

Critério da mentoria: leia primeiro o grão e os quatro passos. A ferramenta vem depois.

**Modelagem dimensional**

- Kimball Group, grão. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/grain/ (consulta em 2026-11-03)
- Kimball Group, quatro passos. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/four-4-step-design-process/ (consulta em 2026-11-03)
- Kimball Group, tipo 2. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-2/ (consulta em 2026-11-03)
- Microsoft Learn, estrela no Power BI. https://learn.microsoft.com/en-us/power-bi/guidance/star-schema (consulta em 2026-11-03)

**Camadas**

- Databricks, medalhão. https://docs.databricks.com/aws/en/lakehouse/medallion (consulta em 2026-11-03)

**dbt**

- Modelos. https://docs.getdbt.com/docs/build/models (consulta em 2026-11-03)
- Materializações. https://docs.getdbt.com/docs/build/materializations (consulta em 2026-11-03)
- Testes de dado. https://docs.getdbt.com/docs/build/data-tests (consulta em 2026-11-03)
- Snapshots. https://docs.getdbt.com/docs/build/snapshots (consulta em 2026-11-03)
- Versões. https://docs.getdbt.com/docs/dbt-versions (consulta em 2026-11-03)

**Bancos**

- PostgreSQL 16, data e hora. https://www.postgresql.org/docs/16/functions-datetime.html (consulta em 2026-11-03)
- PostgreSQL 16, `pg_stat_statements`. https://www.postgresql.org/docs/16/pgstatstatements.html (consulta em 2026-11-03)
- SQL Server, `MERGE`. https://learn.microsoft.com/en-us/sql/t-sql/statements/merge-transact-sql (consulta em 2026-11-03)
- SQL Server, Query Store. https://learn.microsoft.com/en-us/sql/relational-databases/performance/monitoring-performance-by-using-the-query-store?view=sql-server-ver16 (consulta em 2026-11-03)

Documentação muda. Antes de decidir por uma versão ou um preço, abra a página de novo e confira a data.

#### Fontes verificadas (2026-11-04)

"Como confiro de onde veio cada afirmação?" Uma linha por afirmação factual que sustenta os capítulos, agrupadas por fonte. As páginas foram abertas em 2026-11-03. Em 2026-11-04, abrimos de novo as de `COALESCE` e `NULLIF`, de `pg_input_is_valid`, de horário corrente, do `psql` e de snapshot do dbt, e pela primeira vez as de schema customizado e de teste unitário do dbt e as duas da apostila de Orquestração. As definições do glossário são resumos da mentoria. Abra a página que sustenta o ponto que você vai levar ao time.

##### Modelagem dimensional (Kimball Group)

- O `UPDATE` noturno apaga o preço anterior; as fotos guardam 15 linhas, e o tipo 2 derivado delas, 7. Saída `lab/saidas/lab4_preco_update_e_scd2.txt`. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-2/
- SCD tipo 2 cria linha nova com chave substituta nova e pede início, fim e indicador de vigência. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-2/
- SCD tipo 2 e o preço que o `UPDATE` apaga. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-2/
- Tipo 2, linha nova a cada mudança. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-2/
- Grão como passo central do desenho dimensional, declarado antes de dimensões e fatos. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/grain/
- O grão diz o que uma linha da fato representa, vem antes de dimensões e fatos, grãos diferentes não se misturam e o grão atômico resiste a consultas imprevisíveis. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/grain/
- Declarar o grão é o passo central do desenho dimensional e vem antes de dimensões e fatos. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/grain/
- Fato como medição de um evento de negócio. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/facts-for-measurement/
- Fato como medição, ligada a um evento físico observável, com medidas coerentes com o grão. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/facts-for-measurement/
- Fato como medição de um evento físico, coerente com o grão. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/facts-for-measurement/
- Dimensão como contexto para filtrar e agrupar. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimensions-for-context/
- Dimensão como contexto, com um único valor para cada linha da fato sempre que possível. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimensions-for-context/
- Dimensão como contexto, com valor único por linha da fato. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimensions-for-context/
- A dimensão deve ter, sempre que possível, um único valor para cada linha da fato. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimensions-for-context/
- As quatro decisões do desenho dimensional, nesta ordem. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/four-4-step-design-process/
- Medida nula na fato, funções de agregação e chave estrangeira com linha padrão. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/fact-table-null/
- Linha padrão para chave estrangeira nula. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/fact-table-null/
- Atributo descritivo nulo vira texto, porque bancos agrupam e filtram nulo de forma inconsistente. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/null-dimension-attribute/
- Chave primária da dimensão, inteiro sem significado e isenção da dimensão de data. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimension-surrogate-key/
- Chave natural não é chave primária da dimensão; inteiros sem significado, em sequência a partir de 1; dimensão de data isenta. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimension-surrogate-key/
- Chave natural e chave substituta. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/dimension-surrogate-key/
- Esquema estrela como modelo dimensional em banco relacional. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/star-schema-olap-cube/
- O BI nunca deve juntar duas fatos pelas chaves estrangeiras; drilling across. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/multipass-sql/
- Juntar dois lados "muitos" e responder em passadas separadas (drilling across). https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/multipass-sql/
- Respostas separadas, juntadas pelos atributos comuns, em vez de juntar duas fatos. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/multipass-sql/
- SCD tipo 1 sobrescreve e destrói o histórico, com recálculo de agregados. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-1/
- Snapshot como fato periódica no Kimball. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/periodic-snapshot-fact-table/
- Snapshot no Kimball. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/periodic-snapshot-fact-table/
- Largura e suspeita sobre o join. https://www.kimballgroup.com/1998/05/surrogate-keys/
- Melhora por fatos e índices menores. https://www.kimballgroup.com/2003/10/fistful-of-flaws/
- Linha provisória para fato que chega antes. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/late-arriving-dimension/
- "You don't need to store the unit price". https://www.kimballgroup.com/2003/01/fact-tables-and-dimension-tables/

##### Microsoft: Power BI, Fabric e arquitetura

- A estrela com o grão escrito devolve 430,90, 111,90 e 293,30, e a one big table como view sobre ela tem 13 linhas e 836,10. Saída `lab/saidas/lab3_gold_estrela_e_fan_out.txt`. https://learn.microsoft.com/en-us/power-bi/guidance/star-schema
- Power BI: classificar cada tabela como dimensão ou fato, grão consistente, e valores das chaves que determinam o grão, com o exemplo da meta mensal. https://learn.microsoft.com/en-us/power-bi/guidance/star-schema
- Visual que filtra, agrupa e resume, lados "um" e "muitos", não misturar os tipos e grão consistente. https://learn.microsoft.com/en-us/power-bi/guidance/star-schema (página datada de 2024-12-30, metadados de atualização de 2026-04-01)
- Atributo que muda muito como medida na fato; atualização não incremental como tipo 1; sistema intermediário, busca da versão vigente na data do fato e limite do Power Query; dificuldade com SCD e recomendação de armazém. https://learn.microsoft.com/en-us/power-bi/guidance/star-schema
- Busca por tempo relevante à data do fato, "It should never be summed". https://learn.microsoft.com/en-us/power-bi/guidance/star-schema
- Power Query difícil com grande volume ou SCD; atualização não incremental com efeito de tipo 1; sistema intermediário e busca da versão vigente na data do fato; modelo semântico carrega dimensão tipo 2 pronta. https://learn.microsoft.com/en-us/power-bi/guidance/star-schema
- A Microsoft recomenda centralizar a preparação do Power Query num dataflow, para chegar a uma fonte única da verdade; a página, de 2024-12-30, trata do Dataflow Gen1, legado, e indica o Gen2. A divergência de 130,00 e 170,00 é simulação em SQL da mentoria e não vem dessa página. https://learn.microsoft.com/en-us/power-bi/guidance/powerbi-implementation-planning-usage-scenario-self-service-data-preparation
- Tirar a preparação do Power Query de cada arquivo do Desktop e centralizá-la num dataflow; a página trata do Dataflow Gen1, em estado legado, e indica o Gen2 (ms.date 2024-12-30). https://learn.microsoft.com/en-us/power-bi/guidance/powerbi-implementation-planning-usage-scenario-self-service-data-preparation
- Centralizar a preparação do Power Query num dataflow, fonte única da verdade; a página trata do Dataflow Gen1, legado, e indica o Gen2 (ms.date 2024-12-30). A divergência de 130,00 e 170,00 é simulação em SQL. https://learn.microsoft.com/en-us/power-bi/guidance/powerbi-implementation-planning-usage-scenario-self-service-data-preparation
- Centralizar a preparação do Power Query num dataflow, para uma fonte única da verdade; a página trata do Dataflow Gen1 e indica o Gen2. https://learn.microsoft.com/en-us/power-bi/guidance/powerbi-implementation-planning-usage-scenario-self-service-data-preparation
- Preparação centralizada em dataflow, fonte única da verdade (ms.date 2024-12-30). https://learn.microsoft.com/en-us/power-bi/guidance/powerbi-implementation-planning-usage-scenario-self-service-data-preparation
- Banco transacional muito normalizado para gravar; análise em cima dele pede consultas complexas; "aren't always ideal"; exceção com esquema bem planejado; histórico em data mart ou armazém. https://learn.microsoft.com/en-us/azure/architecture/data-guide/relational-data/online-transaction-processing
- ELT e ETL diferem no lugar da transformação; quando ETL ainda é a escolha. https://learn.microsoft.com/en-us/azure/architecture/data-guide/relational-data/etl
- `DateTime.LocalNow` no Desktop e no Power Query Online (ms.date 2025-09-16). https://learn.microsoft.com/en-us/powerquery-m/datetime-localnow
- Duplicata no lado "um" faz a atualização inteira falhar. A leitura sobre a tabela já juntada é inferência. https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-relationships-understand (página datada de 2025-09-05)
- Duplicata no lado "um" de uma relação faz a atualização inteira falhar ("the entire data refresh will fail"). https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-relationships-understand
- Nunca truncar e recarregar dimensão com chave substituta gerada automaticamente; versões do tipo 2 podem não se regenerar; não sincronizar exclusão com a dimensão. https://learn.microsoft.com/en-us/fabric/data-warehouse/dimensional-modeling-load-tables (atualizada em 2026-07-06)
- Nunca truncar dimensão com chave gerada, tipicamente `IDENTITY`, busca da versão, falha da busca, inferred member, recarga de fato como último recurso. https://learn.microsoft.com/en-us/fabric/data-warehouse/dimensional-modeling-load-tables
- Carga de tabelas dimensionais, referência da prova das três receitas pagas. https://learn.microsoft.com/en-us/fabric/data-warehouse/dimensional-modeling-load-tables
- Menor inteiro, membro especial com -1, menor data no início da primeira versão, atributo numérico levado à fato. https://learn.microsoft.com/en-us/fabric/data-warehouse/dimensional-modeling-dimension-tables
- Chave `NOT NULL` e preço unitário não aditivo. https://learn.microsoft.com/en-us/fabric/data-warehouse/dimensional-modeling-fact-tables
- Value encoding e hash encoding no Power BI. https://learn.microsoft.com/en-us/power-bi/guidance/import-modeling-data-reduction
- Coluna no Power Query, no DAX e no SQL. https://learn.microsoft.com/en-us/power-bi/guidance/import-modeling-data-reduction
- Três estratégias de dono do conteúdo. https://learn.microsoft.com/en-us/power-bi/guidance/fabric-adoption-roadmap-content-ownership-and-management
- Autoatendimento gerenciado: poucos modelos compartilhados e versão única da verdade. https://learn.microsoft.com/en-us/power-bi/guidance/powerbi-implementation-planning-usage-scenario-managed-self-service-bi
- Limites de atualização em capacidade compartilhada (ms.date 2026-09-18). https://learn.microsoft.com/en-us/power-bi/connect-data/refresh-data

##### SQL Server (Microsoft)

- Secundário legível do Always On e escrita em outros bancos da instância. https://learn.microsoft.com/en-us/sql/database-engine/availability-groups/windows/active-secondaries-readable-secondary-replicas-always-on-availability-groups
- Grupo de disponibilidade básico sem leitura no secundário. https://learn.microsoft.com/en-us/sql/database-engine/availability-groups/windows/basic-availability-groups-always-on-availability-groups
- `ROW_NUMBER` não determinístico quando o `ORDER BY` empata (ms.date 2026-06-15). https://learn.microsoft.com/en-us/sql/t-sql/functions/row-number-transact-sql
- `DISTINCT ON` não existe em T-SQL: a tentativa dá erro. https://learn.microsoft.com/en-us/sql/t-sql/queries/select-transact-sql (ms.date 2026-09-16), saída `lab/sqlserver/saidas/2022/lab9_dedup.txt`
- `SELECT` e `QUALIFY`. https://learn.microsoft.com/en-us/sql/t-sql/queries/select-transact-sql
- `ISNULL` converte para o tipo do primeiro argumento e pode truncar a substituição. https://learn.microsoft.com/en-us/sql/t-sql/functions/isnull-transact-sql
- Tabela temporal: uma linha no histórico por modificação, sem `TRUNCATE` com versionamento ligado, vigência em UTC, presente em todas as edições nas páginas das versões 2022 e 2025. https://learn.microsoft.com/en-us/sql/relational-databases/tables/temporal/overview (ms.date 2026-08-18)
- `IDENTITY` no SQL Server. https://learn.microsoft.com/en-us/sql/t-sql/statements/create-table-transact-sql-identity-property
- `HASHBYTES` no SQL Server. https://learn.microsoft.com/en-us/sql/t-sql/functions/hashbytes-transact-sql
- Termos da Developer na 2022, uso e seção 5. https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2022-developer-express-evaluation/retail-packaged/SQLServer2022_SQLServer2022DeveloperExpressEvaluation_English.pdf
- Termos do SQL Server 2022 Developer, seções 1.a.i e 5. https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2022-developer-express-evaluation/retail-packaged/SQLServer2022_SQLServer2022DeveloperExpressEvaluation_English.pdf
- Termos da Developer na 2025, uso e seção 5. https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2025-developer,-express,-evaluation/retail/SQL_Server_2025_Developer_Express_and_Evaluation_Edition_English.pdf
- Termos do SQL Server 2025 Developer. https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2025-developer,-express,-evaluation/retail/SQL_Server_2025_Developer_Express_and_Evaluation_Edition_English.pdf
- Edições, Express e Developer. https://learn.microsoft.com/en-us/sql/sql-server/editions-and-components-of-sql-server-2022
- Imagem em contêiner e `ACCEPT_EULA`. https://learn.microsoft.com/en-us/sql/linux/containers/deploy
- Imagem do SQL Server em contêiner. https://learn.microsoft.com/en-us/sql/linux/containers/deploy
- `MSSQL_PID` e `ACCEPT_EULA`. https://learn.microsoft.com/en-us/sql/linux/configure/environment-variables?view=sql-server-ver17
- `sqlcmd`, `-C`, `-b` e `-P`. https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility
- `sqlcmd -b`. https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility
- `sqlcmd`, `-C` e `-P`. https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility
- `sqlcmd`: `-C`, `-P` inseguro, `-b`. https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility
- `TRIM`. https://learn.microsoft.com/en-us/sql/t-sql/functions/trim-transact-sql
- Collation. https://learn.microsoft.com/en-us/sql/relational-databases/collations/collation-and-unicode-support
- Cláusula `COLLATE`. https://learn.microsoft.com/en-us/sql/t-sql/statements/collations
- Comparação de texto e espaço à direita. https://learn.microsoft.com/en-us/sql/t-sql/language-elements/string-comparison-assignment
- `varchar`. https://learn.microsoft.com/en-us/sql/t-sql/data-types/char-and-varchar-transact-sql
- `nvarchar`. https://learn.microsoft.com/en-us/sql/t-sql/data-types/nchar-and-nvarchar-transact-sql
- `TRANSLATE`. https://learn.microsoft.com/en-us/sql/t-sql/functions/translate-transact-sql
- Sumário de funções do T-SQL, sem `INITCAP` nem `UNACCENT`. https://learn.microsoft.com/en-us/sql/t-sql/functions/functions
- `TRY_CONVERT`. https://learn.microsoft.com/en-us/sql/t-sql/functions/try-convert-transact-sql
- `CAST` e `CONVERT`, estilos e texto vazio. https://learn.microsoft.com/en-us/sql/t-sql/functions/cast-and-convert-transact-sql
- `TRY_CONVERT` e texto vazio em `numeric` e `decimal` (ms.date 2026-10-13). https://learn.microsoft.com/en-us/sql/t-sql/functions/cast-and-convert-transact-sql
- `SET DATEFORMAT`. https://learn.microsoft.com/en-us/sql/t-sql/statements/set-dateformat-transact-sql
- `AT TIME ZONE`. https://learn.microsoft.com/en-us/sql/t-sql/queries/at-time-zone-transact-sql
- Fuso no Linux. https://learn.microsoft.com/en-us/sql/linux/configure/time-zone
- `COALESCE`. https://learn.microsoft.com/en-us/sql/t-sql/language-elements/coalesce-transact-sql
- `CASE`. https://learn.microsoft.com/en-us/sql/t-sql/language-elements/case-transact-sql
- `UNIQUE` e nulo. https://learn.microsoft.com/en-us/sql/relational-databases/tables/unique-constraints-and-check-constraints
- `MERGE`. https://learn.microsoft.com/en-us/sql/t-sql/statements/merge-transact-sql
- `THROW`. https://learn.microsoft.com/en-us/sql/t-sql/language-elements/throw-transact-sql
- Transações e o que não cabe nelas. https://learn.microsoft.com/en-us/sql/relational-databases/sql-server-transaction-locking-and-row-versioning-guide
- `CREATE VIEW` e `SCHEMABINDING`. https://learn.microsoft.com/en-us/sql/t-sql/statements/create-view-transact-sql
- View sem `SCHEMABINDING` e `sp_refreshview`. https://learn.microsoft.com/en-us/sql/t-sql/statements/create-view-transact-sql
- `DROP TABLE`. https://learn.microsoft.com/en-us/sql/t-sql/statements/drop-table-transact-sql
- `SEQUENCE`. https://learn.microsoft.com/en-us/sql/t-sql/statements/create-sequence-transact-sql
- `CONCAT`. https://learn.microsoft.com/en-us/sql/t-sql/functions/concat-transact-sql
- Novidades da 2025. https://learn.microsoft.com/en-us/sql/sql-server/what-s-new-in-sql-server-2025
- Query Store: padrão por versão e modo de captura. https://learn.microsoft.com/en-us/sql/relational-databases/performance/monitoring-performance-by-using-the-query-store?view=sql-server-ver16, https://learn.microsoft.com/en-us/sql/relational-databases/performance/manage-the-query-store?view=sql-server-ver16 e https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-database-query-store-options-transact-sql?view=sql-server-ver16
- Query Store: texto ("as provided by the user", que não vale quando o motor parametriza), `query_parameterization_type`, view expandida no plano. https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-query-store-query-text-transact-sql?view=sql-server-ver16 e https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-query-store-query-transact-sql?view=sql-server-ver16
- Query Store: gravação de texto, plano e contadores. https://learn.microsoft.com/en-us/sql/relational-databases/performance/how-query-store-collects-data?view=sql-server-ver16
- Query Store em secundário, nível 1. https://learn.microsoft.com/en-us/sql/relational-databases/performance/query-store-for-secondary-replicas?view=sql-server-ver16
- Visões dinâmicas e texto de módulo cifrado. https://learn.microsoft.com/en-us/sql/relational-databases/system-dynamic-management-views/sys-dm-exec-query-stats-transact-sql?view=sql-server-ver16 e https://learn.microsoft.com/en-us/sql/relational-databases/system-dynamic-management-views/sys-dm-exec-sql-text-transact-sql
- Extended Events: início rápido, permissões, alvos e `NO_EVENT_LOSS`. https://learn.microsoft.com/en-us/sql/relational-databases/extended-events/quick-start-extended-events-in-sql-server?view=sql-server-ver16, https://learn.microsoft.com/en-us/sql/relational-databases/extended-events/extended-events?view=sql-server-ver16, https://learn.microsoft.com/en-us/sql/relational-databases/extended-events/targets-for-extended-events-in-sql-server?view=sql-server-ver16 e https://learn.microsoft.com/en-us/sql/t-sql/statements/create-event-session-transact-sql?view=sql-server-ver16
- SQL Trace e Profiler preteridos, nível 1. https://learn.microsoft.com/en-us/sql/tools/sql-server-profiler/sql-server-profiler?view=sql-server-ver16
- Catálogo do SQL Server. https://learn.microsoft.com/en-us/sql/relational-databases/system-dynamic-management-views/sys-dm-sql-referenced-entities-transact-sql?view=sql-server-ver16, https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-sql-expression-dependencies-transact-sql?view=sql-server-ver16 e https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-sql-modules-transact-sql
- Termos da edição Developer, seção 5, leitura factual, sem interpretação jurídica. https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2022-developer-express-evaluation/retail-packaged/SQLServer2022_SQLServer2022DeveloperExpressEvaluation_English.pdf e https://www.microsoft.com/content/dam/microsoft/usetm/documents/sql-server/sql-server-2025-developer,-express,-evaluation/retail/SQL_Server_2025_Developer_Express_and_Evaluation_Edition_English.pdf
- `SET XACT_ABORT` (ms.date 2019-10-03). https://learn.microsoft.com/en-us/sql/t-sql/statements/set-xact-abort-transact-sql
- `RAISERROR` não obedece a `SET XACT_ABORT`. https://learn.microsoft.com/en-us/sql/t-sql/language-elements/raiserror-transact-sql
- `ACCEPT_EULA` e `MSSQL_PID`. https://learn.microsoft.com/en-us/sql/linux/configure/environment-variables e https://learn.microsoft.com/en-us/sql/linux/configure/environment-variables?view=sql-server-ver17
- `SELECT INTO` no T-SQL, usado na silver e na gold. https://learn.microsoft.com/en-us/sql/t-sql/queries/select-into-clause-transact-sql
- Extended Events. https://learn.microsoft.com/en-us/sql/relational-databases/extended-events/quick-start-extended-events-in-sql-server?view=sql-server-ver16
- `SET XACT_ABORT` e `sqlcmd -b`. https://learn.microsoft.com/en-us/sql/t-sql/statements/set-xact-abort-transact-sql e https://learn.microsoft.com/en-us/sql/tools/sqlcmd/sqlcmd-utility
- `ISNULL` e `COALESCE` no SQL Server. https://learn.microsoft.com/en-us/sql/t-sql/functions/isnull-transact-sql e https://learn.microsoft.com/en-us/sql/t-sql/language-elements/coalesce-transact-sql (ms.date 2025-01-28)
- `SET XACT_ABORT`, `RAISERROR` e `THROW`. https://learn.microsoft.com/en-us/sql/t-sql/statements/set-xact-abort-transact-sql (ms.date 2019-10-03), https://learn.microsoft.com/en-us/sql/t-sql/language-elements/raiserror-transact-sql e https://learn.microsoft.com/en-us/sql/t-sql/language-elements/throw-transact-sql
- `LIKE`. https://learn.microsoft.com/en-us/sql/t-sql/language-elements/like-transact-sql

##### Databricks, Fivetran e textos de mercado

- A arquitetura medalhão organiza o dado em bronze (cru), silver (validado) e gold (enriquecido), e é prática recomendada, não requisito ("a recommended best practice but not a requirement"). https://docs.databricks.com/aws/en/lakehouse/medallion
- Medalhão como camadas que indicam qualidade. https://docs.databricks.com/aws/en/lakehouse/medallion
- Medalhão como prática recomendada, papel de bronze, silver e gold, validação mínima na bronze, início da modelagem na silver. https://docs.databricks.com/aws/en/lakehouse/medallion
- Bronze com validação mínima; silver que limpa e valida (nulos, duplicatas, conversão de tipo, junções) e guarda ao menos uma representação validada e não agregada de cada registro. https://docs.databricks.com/aws/en/lakehouse/medallion
- Arquitetura medalhão, prática recomendada e não requisito; bronze, silver e gold. https://docs.databricks.com/aws/en/lakehouse/medallion
- Pesquisa de comunidade de Joe Reis, publicada em 2026-02-20: 1.101 respostas, múltipla escolha; 11% marcaram "None / modeling is going well"; pressão por velocidade 59%, falta de dono claro 51%, manutenção difícil 39%, ferramenta 19%; o post agradece a um fornecedor de ferramenta de modelagem. https://practicaldatamodeling.substack.com/p/the-organizational-crisis-in-data
- Pesquisa de comunidade de Joe Reis, 2026-02-20. https://practicaldatamodeling.substack.com/p/the-organizational-crisis-in-data
- Pesquisa de comunidade de Joe Reis, publicada em 2026-02-20: 1.101 respostas, múltipla escolha; ferramenta 19%, falta de dono claro 51%, pressão por velocidade 59%, manutenção difícil 39%, "None / modeling is going well" 11%. https://practicaldatamodeling.substack.com/p/the-organizational-crisis-in-data
- Silver "just-enough", regras de negócio complexas na passagem para a gold, estrela na gold. https://www.databricks.com/blog/what-is-medallion-architecture
- Benchmark de estrela contra tabela desnormalizada, com escopo e resultados. Fonte de fornecedor. https://www.fivetran.com/blog/star-schema-vs-obt
- Postmortem da consulta de metadados, 2025-11-18. https://blog.cloudflare.com/18-november-2025-outage/
- Conclusão da fusão. https://www.fivetran.com/press/fivetran-dbt-labs-complete-merger-to-create-the-data-infrastructure-for-trusted-ai-agents
- Data Vault, post de fornecedor. https://www.databricks.com/blog/what-is-data-vault (Databricks Staff, 2022-04-21)

##### dbt

- `dbt-core` 1.12.6, de 2026-10-14, Apache-2.0. https://pypi.org/pypi/dbt-core/json
- `dbt-core` 1.12.6, Apache-2.0. https://pypi.org/pypi/dbt-core/json
- `dbt-postgres` 1.11.0, de 2026-07-16, exige `dbt-core<2.0,>=1.8.0rc1`. https://pypi.org/project/dbt-postgres/
- Postgres com dbt na geração v1. https://docs.getdbt.com/docs/local/connect-data-platform/postgres-setup
- Postgres com dbt é geração v1, adaptador mantido pela dbt Labs. https://docs.getdbt.com/docs/local/connect-data-platform/postgres-setup
- Modelo do dbt é principalmente um `select` em arquivo `.sql`, e rodar transforma sem tirar o dado do armazém. https://docs.getdbt.com/docs/build/models
- Modelo como `select` em arquivo `.sql`, o T do ELT. https://docs.getdbt.com/docs/build/models
- Modelo Python roda na plataforma de dados, e só em plataformas específicas. https://docs.getdbt.com/docs/build/python-models
- De `INSERT ... SELECT` para modelo, e a mudança de paradigma do procedural para o declarativo. https://docs.getdbt.com/guides/migrate-from-stored-procedures
- `INSERT ... SELECT` vira modelo; migrar procedures é mudança grande de paradigma. https://docs.getdbt.com/guides/migrate-from-stored-procedures
- `INSERT ... SELECT` vira modelo; mudança de paradigma do procedural para o declarativo. https://docs.getdbt.com/guides/migrate-from-stored-procedures
- Mart, one big table e camada semântica na terminologia do dbt. https://docs.getdbt.com/best-practices/how-we-build-our-metrics/semantic-layer-6-terminology
- One big table, mart e camada semântica na terminologia do dbt. https://docs.getdbt.com/best-practices/how-we-build-our-metrics/semantic-layer-6-terminology (atualizada em 2025-04-16)
- Camada semântica como "denormalization engine". https://docs.getdbt.com/best-practices/how-we-build-our-metrics/semantic-layer-6-terminology (atualizada em 2025-04-16)
- One big table, na terminologia do dbt. https://docs.getdbt.com/best-practices/how-we-build-our-metrics/semantic-layer-6-terminology
- Mart largo e desnormalizado no guia de marts do dbt, com exceção quando há camada semântica. https://docs.getdbt.com/best-practices/how-we-structure/4-marts
- Tabela larga, exceção com camada semântica e materialização do mart. https://docs.getdbt.com/best-practices/how-we-structure/4-marts (atualizada em 2026-07-07)
- Tabela larga e exceção com camada semântica no guia de marts do dbt. https://docs.getdbt.com/best-practices/how-we-structure/4-marts (atualizada em 2026-07-07)
- Staging com lógica condicional, veto à agregação e junção como "almost always a bad idea". https://docs.getdbt.com/best-practices/how-we-structure/2-staging
- Arco do dado moldado pela origem ao moldado pelo negócio, cada transformação num lugar só, guia sem o termo medalhão. https://docs.getdbt.com/best-practices/how-we-structure/1-guide-overview
- Snapshots ignoram o full refresh. https://docs.getdbt.com/docs/build/snapshots
- Snapshot do dbt implementa tipo 2, não se reconstrói, roda em agenda, com schema separado e chave realmente única. https://docs.getdbt.com/docs/build/snapshots (atualizada em 2026-09-29)
- `dbt_scd_id` de uso interno e `updated_at` no snapshot. https://docs.getdbt.com/docs/build/snapshots
- Snapshot em YAML, estratégias, colunas, "can't be rebuilt", `--full-refresh` ignorado. https://docs.getdbt.com/docs/build/snapshots
- Snapshots do dbt. https://docs.getdbt.com/docs/build/snapshots
- Snapshot no dbt. https://docs.getdbt.com/docs/build/snapshots
- `unique` sobre uma expressão de duas colunas. https://docs.getdbt.com/faqs/Tests/uniqueness-two-columns
- Teste de dado: a consulta que busca as linhas que desmentem a regra, e os testes genéricos do dbt. https://docs.getdbt.com/docs/build/data-tests
- Teste de dado como `select` que busca as linhas que desmentem a afirmação, e os quatro genéricos. https://docs.getdbt.com/docs/build/data-tests
- Comando `dbt build`, usado na execução do laboratório. https://docs.getdbt.com/reference/commands/build
- No `dbt build`, falha de teste faz os dependentes serem pulados; para não pular, ajusta-se a severidade ou os limites. https://docs.getdbt.com/reference/commands/build
- `dbt build` e resumo da execução. https://docs.getdbt.com/reference/commands/build
- Referência do comando `dbt build`, usado no Exercício 6 e na parte opcional do mini-desafio. https://docs.getdbt.com/reference/commands/build
- Defesa do hash e custos admitidos, em blog de fornecedor. https://docs.getdbt.com/blog/managing-surrogate-keys
- Argumento de dispensar o join, em texto sem versão na dimensão. https://docs.getdbt.com/blog/kimball-dimensional-model
- Pacote lido para a fórmula do `dbt_scd_id`. https://pypi.org/pypi/dbt-adapters/1.24.5/json
- Exemplo de fórmula e frase sobre `check`. https://docs.getdbt.com/reference/resource-configs/snapshot_meta_column_names
- Fim da versão aberta em 9999-12-31. https://docs.getdbt.com/reference/resource-configs/dbt_valid_to_current
- `generate_surrogate_key`. https://raw.githubusercontent.com/dbt-labs/dbt-utils/refs/tags/1.4.1/macros/sql/generate_surrogate_key.sql
- `relationships` exclui nulo. https://docs.getdbt.com/reference/resource-properties/data-tests
- Argumentos de teste sob `arguments:`. https://docs.getdbt.com/reference/resource-properties/data-tests
- `unique`, `relationships` e `accepted_values` ignoram nulo na forma do código do dbt v1. https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-adapters/src/dbt/include/global_project/macros/generic_test_sql/unique.sql
- Testes genéricos ignoram nulo, no código do dbt v1. https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-adapters/src/dbt/include/global_project/macros/generic_test_sql/unique.sql
- View sobre o dado de origem traz sempre os registros mais recentes. https://docs.getdbt.com/docs/build/materializations
- Materialização, tipos embutidos, view como padrão, table para o BI, "don't start with incremental models". https://docs.getdbt.com/docs/build/materializations
- Materializações, view como padrão, table para o BI. https://docs.getdbt.com/docs/build/materializations
- Materialização, view, table e incremental. https://docs.getdbt.com/docs/build/materializations
- Sem `unique_key`, só acréscimo na maioria dos adaptadores; nulo em `unique_key`; `--full-refresh`. https://docs.getdbt.com/docs/build/incremental-models
- Incremental sem `unique_key`, `--full-refresh` e nulo na chave. https://docs.getdbt.com/docs/build/incremental-models
- Estratégias de incremental no `dbt-postgres` e seus padrões. https://docs.getdbt.com/reference/resource-configs/postgres-configs
- "For SCD2, use dbt snapshots, not delete+insert". https://docs.getdbt.com/docs/build/incremental-strategy.md
- Fato atrasado, janela de volta e afastamento da origem. https://docs.getdbt.com/best-practices/materializations/4-incremental-models
- `var()` e variáveis do projeto. https://docs.getdbt.com/docs/build/project-variables
- `var()` no `dbt_project.yml`. https://docs.getdbt.com/docs/build/project-variables
- `dbt docs generate`; a página de hoje descreve o v2, e o comportamento do v1 é o observado. https://docs.getdbt.com/reference/commands/cmd-docs
- `dbt docs` (a página de hoje descreve o v2; o comportamento da linha 1.x é o observado). https://docs.getdbt.com/reference/commands/cmd-docs
- `dbt docs`, com o comportamento da linha 1.x observado no laboratório. https://docs.getdbt.com/reference/commands/cmd-docs
- O grafo só vê o que o projeto declara. https://docs.getdbt.com/reference/exposure-properties e https://docs.getdbt.com/docs/build/udfs
- Snapshot em bloco SQL segue disponível, YAML recomendado. https://docs.getdbt.com/reference/resource-configs/snapshots-jinja-legacy
- Configurações de snapshot e `schema`. https://docs.getdbt.com/reference/snapshot-configs
- `tests:` renomeado para `data_tests:`. https://docs.getdbt.com/docs/dbt-versions/dbt-upgrade/upgrading-to-v1.8
- Avisos de sintaxe antiga e a restrição por banco. https://docs.getdbt.com/reference/deprecations
- Nome do schema customizado, `<target_schema>_<custom_schema>`. https://docs.getdbt.com/docs/build/custom-schemas
- Teste unitário só em desenvolvimento ou CI. https://docs.getdbt.com/docs/build/unit-tests
- Situação de cada versão do dbt. https://docs.getdbt.com/docs/dbt-versions
- Versões do v2. https://docs.getdbt.com/docs/dbt/dbt-releases
- Distribuições, licenças, condições de uso, 1.13 como última menor, expectativa de 3 a 5 anos, compromisso com o `dbt-oss` e histórico de nomes. https://www.getdbt.com/licenses-faq
- dbt v1 sob Apache 2.0. https://www.getdbt.com/licenses-faq
- Última versão menor da linha 1.x, suporte crítico e expectativa de 3 a 5 anos, sem data de corte. https://www.getdbt.com/licenses-faq
- O adaptador como principal fator, "No" à pergunta de pagamento, `pip install dbt-core` e `--use-v2-parser`. https://docs.getdbt.com/blog/comparing-dbt-and-dbt-oss
- O adaptador como principal fator da geração, e "No" à pergunta sobre pagar à dbt Labs (2026-09-16). https://docs.getdbt.com/blog/comparing-dbt-and-dbt-oss
- Subir de versão e testar com a flag opt-in. https://docs.getdbt.com/blog/comparing-dbt-and-dbt-oss
- Aviso sobre o nome `dbt-core` no README da 2.0.0rc10. https://pypi.org/project/dbt-core/
- O que o `dbt-oss` não inclui. https://docs.getdbt.com/docs/local/install-dbt-v2
- Docs v2, lite e full. https://docs.getdbt.com/docs/dbt/dbt-availability
- Tabela de adaptadores do v2. https://docs.getdbt.com/docs/supported-data-platforms
- Tabela de adaptadores da v2, sem Postgres e sem SQL Server. https://docs.getdbt.com/docs/supported-data-platforms
- Pedido do adaptador de Postgres. https://api.github.com/repos/dbt-labs/dbt/issues/13123
- `dbt-postgres`. https://docs.getdbt.com/docs/local/connect-data-platform/postgres-setup e https://pypi.org/project/dbt-postgres/
- Preço da plataforma, a reconferir na publicação. https://www.getdbt.com/pricing
- Preço público da plataforma em 2026-11-03; reconferir na data de decidir. https://www.getdbt.com/pricing
- Migração para o v2. https://docs.getdbt.com/docs/dbt-versions/dbt-upgrade/upgrading-to-v2, https://docs.getdbt.com/docs/dbt/supported-features e https://docs.getdbt.com/reference/global-configs/parsing
- DuckDB: adaptador no v2, `dbt-duckdb` no v1, versão 2.0.0, suporte e arquivo. https://docs.getdbt.com/docs/local/connect-data-platform/duckdb-setup, https://pypi.org/pypi/dbt-duckdb/json e https://duckdb.org/2026/10/21/announcing-duckdb-200.html
- `dbt-sqlserver`. https://pypi.org/project/dbt-sqlserver/, https://pypi.org/pypi/dbt-sqlserver/json e https://docs.getdbt.com/docs/local/connect-data-platform/mssql-setup
- Limites do adaptador no SQL Server. https://docs.getdbt.com/reference/resource-configs/mssql-configs
- Configurações do adaptador. https://docs.getdbt.com/reference/resource-configs/mssql-configs
- `dbt-sqlserver`, versão, licença e dependências. https://pypi.org/project/dbt-sqlserver/ e https://pypi.org/pypi/dbt-sqlserver/json
- Adaptador do dbt para SQL Server, suporte e versão mínima. https://docs.getdbt.com/docs/local/connect-data-platform/mssql-setup
- Definição de linhagem, fonte de fornecedor. https://www.getdbt.com/blog/getting-started-with-data-lineage
- Linhagem, em fonte de fornecedor. https://www.getdbt.com/blog/getting-started-with-data-lineage
- Exposições e o que o grafo declara. https://docs.getdbt.com/docs/build/exposures, https://docs.getdbt.com/reference/exposure-properties e https://docs.getdbt.com/docs/build/udfs
- Cron como forma razoável de agendar, e o aviso sobre o que falta para produção. https://docs.getdbt.com/docs/deploy/deployment-tools
- `dbt-sqlserver`: licença MIT e plugin de comunidade. https://pypi.org/project/dbt-sqlserver/ e https://docs.getdbt.com/docs/local/connect-data-platform/mssql-setup
- dbt State exige login e é cobrado por uso. https://docs.getdbt.com/docs/deploy/dbt-state-about
- `dbt-postgres` 1.11.0 e versões declaradas de Python. https://pypi.org/pypi/dbt-postgres/1.11.0/json
- Exposições do dbt. https://docs.getdbt.com/docs/build/exposures e https://docs.getdbt.com/reference/exposure-properties
- Avisos de depreciação e `dbt-autofix`, v1 com suporte e recursos novos só no v2. https://docs.getdbt.com/docs/dbt-versions/dbt-upgrade/upgrading-to-v2
- Adaptador e autenticação suportados, última versão do v1 sem avisos nem erros. https://docs.getdbt.com/docs/dbt/supported-features
- A flag `--use-v2-parser`. https://docs.getdbt.com/reference/global-configs/parsing
- PyPI: https://pypi.org/project/dbt-core/ ; https://pypi.org/pypi/dbt-core/json ; https://pypi.org/project/dbt-postgres/ ; https://pypi.org/pypi/dbt-postgres/1.11.0/json ; https://pypi.org/project/dbt-duckdb/ ; https://pypi.org/pypi/dbt-duckdb/json ; https://pypi.org/project/dbt-sqlserver/ ; https://pypi.org/project/duckdb/ ; https://pypi.org/pypi/duckdb/2.0.0/json
- dbt Labs, guia de chave substituta. https://www.getdbt.com/blog/guide-to-surrogate-key

##### PostgreSQL

- PostgreSQL 16.15, com suporte até 2028-11-09. https://www.postgresql.org/support/versioning/
- PostgreSQL 16 com suporte até 2028-11-09. https://www.postgresql.org/support/versioning/
- Uma réplica Postgres em hot standby não aceita escrita, nem tabela temporária ("not even temporary tables may be written"). https://www.postgresql.org/docs/16/hot-standby.html
- Hot standby sem escrita, cancelamento de consulta por conflito e `hot_standby_feedback`. https://www.postgresql.org/docs/16/hot-standby.html
- Réplica física e o aviso sobre replicação lógica. https://www.postgresql.org/docs/16/hot-standby.html
- Réplica em espera ativa não aceita escrita, nem tabela temporária. https://www.postgresql.org/docs/16/hot-standby.html
- O atendimento das 00h25 em UTC é 21h25 do dia anterior depois da conversão, e 2 de 4 atendimentos mudam de dia. Saída `lab/saidas/lab2_fuso_e_datas.txt`. https://www.postgresql.org/docs/16/functions-datetime.html
- Funções de horário corrente devolvem o início da transação. https://www.postgresql.org/docs/16/functions-datetime.html
- Regra do `AT TIME ZONE` sobre `timestamp` sem fuso e `to_date`. https://www.postgresql.org/docs/16/functions-datetime.html
- `timestamp` sem fuso `AT TIME ZONE` supõe que o valor já está no fuso indicado. https://www.postgresql.org/docs/16/functions-datetime.html
- O JOIN tem uma linha para cada linha da outra tabela que satisfaz a condição ("the joined table has a row for each row in T2 that satisfies the join condition with R1"); no dia 20, 6 linhas viram 9 e a receita vai de 430,90 para 850,90. Saída `lab/saidas/lab3_gold_estrela_e_fan_out.txt`. https://www.postgresql.org/docs/16/queries-table-expressions.html
- O `JOIN` gera uma linha para cada combinação que satisfaz a condição, o que explica a multiplicação de linhas sem erro. https://www.postgresql.org/docs/16/queries-table-expressions.html
- O JOIN gera uma linha para cada linha da segunda tabela que atende à condição. https://www.postgresql.org/docs/16/queries-table-expressions.html
- `unaccent` e o limite de `TRIM`, caixa e acento diante de erro de digitação. https://www.postgresql.org/docs/16/unaccent.html
- `unaccent` marcada como "trusted", instalável por quem tem `CREATE` no banco. https://www.postgresql.org/docs/16/unaccent.html
- `DISTINCT ON`: "the 'first row' of each set is unpredictable unless ORDER BY is used". https://www.postgresql.org/docs/16/sql-select.html
- `SELECT DISTINCT` só remove linhas idênticas. https://www.postgresql.org/docs/16/sql-select.html
- `DISTINCT` e a primeira linha de `DISTINCT ON`. https://www.postgresql.org/docs/16/sql-select.html
- Soma de zero linhas é nulo, não zero. https://www.postgresql.org/docs/16/functions-aggregate.html
- Funções de agregação e nulo. https://www.postgresql.org/docs/16/functions-aggregate.html
- `CASE` sem `ELSE` devolve nulo; comportamento de `COALESCE` e `NULLIF`. https://www.postgresql.org/docs/16/functions-conditional.html
- `CASE` sem `ELSE` devolve nulo quando nenhuma condição é verdadeira. https://www.postgresql.org/docs/16/functions-conditional.html
- `pg_input_is_valid` e `pg_input_error_info`. https://www.postgresql.org/docs/16/functions-info.html
- Sinal da especificação POSIX, oposto da ISO-8601. https://www.postgresql.org/docs/16/datetime-posix-timezone-specs.html
- Especificação POSIX de fuso, positiva a oeste. https://www.postgresql.org/docs/16/datetime-posix-timezone-specs.html
- Literal com tipo sem fuso, `timestamptz` e sessão. https://www.postgresql.org/docs/16/datatype-datetime.html
- `DateStyle` e formato de data. https://www.postgresql.org/docs/16/datatype-datetime.html
- `BETWEEN` e timestamps: seção "Don't use BETWEEN (especially with timestamps)". https://wiki.postgresql.org/wiki/Don%27t_Do_This (editada em 2024-11-21)
- `BETWEEN` e timestamps (editada em 2024-11-21). https://wiki.postgresql.org/wiki/Don%27t_Do_This
- `daterange` e limites de intervalo. https://www.postgresql.org/docs/16/rangetypes.html
- `TRUNCATE`, `CONTINUE IDENTITY` e `RESTART IDENTITY`. https://www.postgresql.org/docs/16/sql-truncate.html
- Sequência queima números e não garante ausência de buraco. https://www.postgresql.org/docs/16/functions-sequence.html
- Identidade como coluna com sequência implícita. https://www.postgresql.org/docs/16/sql-createtable.html
- Funções de tamanho de objeto. https://www.postgresql.org/docs/16/functions-admin.html
- Deduplicação do B-tree. https://www.postgresql.org/docs/16/btree-implementation.html
- `md5`, `concat` e `concat_ws` diante de nulo. https://www.postgresql.org/docs/16/functions-string.html
- `REFRESH MATERIALIZED VIEW` substitui o conteúdo. https://www.postgresql.org/docs/16/sql-refreshmaterializedview.html
- Dois nulos não são iguais numa restrição `UNIQUE`; `NULLS NOT DISTINCT`. https://www.postgresql.org/docs/16/ddl-constraints.html
- Nulos em `UNIQUE` e `NULLS NOT DISTINCT`. https://www.postgresql.org/docs/16/ddl-constraints.html
- `ON CONFLICT DO UPDATE` e violação de cardinalidade. https://www.postgresql.org/docs/16/sql-insert.html
- `MERGE`, violação de unicidade e de cardinalidade. https://www.postgresql.org/docs/16/sql-merge.html
- `psql`: continuar depois de erro, `ON_ERROR_STOP` e `--single-transaction`. https://www.postgresql.org/docs/16/app-psql.html
- `psql`, `ON_ERROR_STOP` e `--single-transaction`. https://www.postgresql.org/docs/16/app-psql.html
- `psql`, as opções de linha de comando usadas nos exercícios. https://www.postgresql.org/docs/16/app-psql.html
- `psql`: `ON_ERROR_STOP` e `--single-transaction`. https://www.postgresql.org/docs/16/app-psql.html
- `pg_stat_statements`: carga, memória, normalização, colunas, `track`, permissão. https://www.postgresql.org/docs/16/pgstatstatements.html
- Log de consultas, permissão por parâmetro e aviso de dado sensível ("Logged statements might reveal sensitive data and even contain plaintext passwords"). https://www.postgresql.org/docs/16/runtime-config-logging.html
- `pg_stat_activity`, `pg_read_all_stats` e `track_activity_query_size`. https://www.postgresql.org/docs/16/monitoring-stats.html e https://www.postgresql.org/docs/16/runtime-config-statistics.html
- `auto_explain` e o aviso sobre `log_analyze`. https://www.postgresql.org/docs/16/auto-explain.html
- Dependências e `view_table_usage`. https://www.postgresql.org/docs/16/ddl-depend.html e https://www.postgresql.org/docs/16/infoschema-view-table-usage.html
- Limites de `CREATE VIEW` e `CREATE OR REPLACE VIEW`. https://www.postgresql.org/docs/16/sql-createview.html
- `ON CONFLICT` e `MERGE` com chave repetida. https://www.postgresql.org/docs/16/sql-insert.html e https://www.postgresql.org/docs/16/sql-merge.html

##### Apache Airflow, Debezium, DuckDB, SQLMesh e Docker

- Imagem `postgres:16.15-alpine`. https://hub.docker.com/_/postgres
- Memória por contêiner com `docker stats`. https://docs.docker.com/reference/cli/docker/container/stats/
- Medição de memória. https://docs.docker.com/reference/cli/docker/container/stats/
- `docker stats`, usado nas medidas. https://docs.docker.com/reference/cli/docker/container/stats/
- Construção da imagem do dbt. https://docs.docker.com/reference/cli/docker/compose/build/
- `docker compose build`. https://docs.docker.com/reference/cli/docker/compose/build/
- Snapshot inicial do Debezium, modo `initial`. https://debezium.io/documentation/reference/stable/connectors/postgresql.html (Debezium 3.7)
- Snapshot no CDC, no Debezium. https://debezium.io/documentation/reference/stable/connectors/postgresql.html
- Orquestrador rodando o `dbt build` por um comando de shell. https://airflow.apache.org/docs/apache-airflow-providers-standard/stable/operators/bash.html
- `BashOperator` e código de saída. https://airflow.apache.org/docs/apache-airflow-providers-standard/stable/operators/bash.html
- `BashOperator`: "a non-zero exit code produces an AirflowException and thus a task failure". https://airflow.apache.org/docs/apache-airflow-providers-standard/stable/operators/bash.html
- Código de saída diferente de zero vira `AirflowException` no `BashOperator`. https://airflow.apache.org/docs/apache-airflow-providers-standard/stable/operators/bash.html
- A tarefa deve dar o mesmo resultado a cada tentativa; trocar `INSERT` por `UPSERT`. https://airflow.apache.org/docs/apache-airflow/stable/best-practices.html
- A tarefa deve dar o mesmo resultado a cada tentativa; `UPSERT` no lugar de `INSERT`. https://airflow.apache.org/docs/apache-airflow/stable/best-practices.html
- SQLMesh. https://github.com/SQLMesh/sqlmesh e https://sqlmesh.readthedocs.io/en/stable/integrations/overview/
- Resolução de pacotes sem lock, nível 2, com `uv pip compile` e Python 3.13; páginas de pacote consultadas. https://pypi.org/project/duckdb/ e https://pypi.org/project/dbt-duckdb/

##### Fuso, lei e energia

- Fim do horário de verão na base da IANA (versão 2019b) e versão mais recente. https://data.iana.org/time-zones/tzdb/NEWS
- Os 16 identificadores do Brasil e as UFs de `America/Sao_Paulo`. https://data.iana.org/time-zones/tzdb/zone1970.tab
- Decreto nº 9.772/2019, art. 1º. A página avisa que o texto não substitui o publicado no DOU de 26.4.2019, edição extra, retificado em 29.4.2019. https://www.planalto.gov.br/ccivil_03/_ato2019-2022/2019/decreto/D9772.htm
- Relatório do MME sobre 2026/2027. https://www.gov.br/mme/pt-br/assuntos/secretarias/secretaria-nacional-energia-eletrica/agenda-estrategica-eletroenergetica-2026/RELATRIODEMONITORAMENTO_AGENDA__2TRIM_MINv310826vf2.pdf
- LGPD, arts. 6º, III, 16 e 18, IV. https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm

##### Apostilas da mentoria

- Apostila de Orquestração, seção 10.3, a foto agendada. https://github.com/carreiradadosia/apostilas/blob/main/engenharia_de_dados/orquestracao/fundamentos/capitulos/10-proteger-a-origem-e-guardar-o-que-some.md
- Apostila de Orquestração, seção 6.1, idempotência. https://github.com/carreiradadosia/apostilas/blob/main/engenharia_de_dados/orquestracao/fundamentos/capitulos/06-nova-tentativa-e-idempotencia.md

##### Do laboratório, por afirmação

- Tabela de origem de cada coluna, igualdade do `SELECT` com o modelo dbt e o item 101/1 com 2 `Camiseta básica` a 60,00: nível 3, `lab/saidas/lab9_fatos_da_carga.txt`.
- Bancos `erp` e `dw`, papel `replica_leitura` e `postgres_fdw`: nível 3, `lab/postgres-init/01_erp_e_dw.sh` e `lab/saidas/lab9_fatos_da_carga.txt`.
- Composição do pedido 104 (uma linha em pedidos, dois itens, duas parcelas, os três somando 310,90): nível 3, `lab/saidas/lab9_fatos_da_carga.txt`, 2026-11-04, carga do laboratório em `lab/postgres-init/01_erp_e_dw.sh`.
- Antes e depois, contagem 11 e 10, pedido 103 e coluna redundante: nível 3, `lab/saidas/lab1_silver_a_mao.txt`.
- `DISTINCT` em dados sintéticos: nível 3, `lab/sql/77_provas_curtas_do_join.sql` e `lab/saidas/lab9_provas_curtas_do_join.txt`.
- Receita de 430,90, 111,90 e 293,30, total de 836,10, e 13 linhas na fato e na view. Nível 3, `postgres:16.15-alpine`. `lab/saidas/lab3_gold_estrela_e_fan_out.txt`
- Dimensão de produto com 6 linhas no Lab 3 e 8 linhas com as fotos dos três dias. Nível 3, `postgres:16.15-alpine`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0. `lab/saidas/lab3_gold_estrela_e_fan_out.txt` e `lab/saidas/lab5_projeto_dbt.txt`
- Provas com dados sintéticos, nível 3. `lab/sql/76_reprocesso_sintetico.sql` e `lab/saidas/lab9_reprocesso_sintetico.txt`.
- `var()` sem valor padrão e `--full-refresh` no snapshot, nível 3. `lab/saidas/lab9_dbt_var_e_full_refresh.txt`.
- `psql` diante de erro, nível 3. `lab/saidas/lab9_psql_erro.txt`.
- Dag que roda o dbt, com falha e volta ao sucesso. Saídas `lab/saidas/lab7_orquestrador_construir_imagem.txt` e `lab/saidas/lab7_orquestrador_roda_dbt.txt`.

##### Saídas capturadas do laboratório

"O que rodou de verdade?" Estas capturas ficam com o laboratório. Caminho relativo ao módulo `modelagem/dbt/`. Execução em Linux, em contêineres descartáveis. Nada rodou em Windows.

**Laboratório principal, em `lab/saidas/`**

- `lab/saidas/lab0_subir_do_zero.txt`
- `lab/saidas/lab0_construir_imagem_dbt.txt`
- `lab/saidas/lab1_silver_a_mao.txt`
- `lab/saidas/lab2_fuso_e_datas.txt`
- `lab/saidas/lab3_gold_estrela_e_fan_out.txt`
- `lab/saidas/lab4_preco_update_e_scd2.txt`
- `lab/saidas/lab5_projeto_dbt.txt`
- `lab/saidas/lab6_testes_que_param.txt`
- `lab/saidas/lab7_orquestrador_construir_imagem.txt`
- `lab/saidas/lab7_orquestrador_roda_dbt.txt`
- `lab/saidas/produto_fora_da_ultima_foto.txt`
- `lab/saidas/sonda_dbt_v2_com_postgres.txt`
- `lab/saidas/recursos_medidos.txt`
- `lab/saidas/alternativa_duckdb.txt`
- `lab/saidas/exercicios_enunciados.txt`
- `lab/saidas/cap00_docker_versoes.txt`
- `lab/saidas/cap16_resolucao_sem_lock.txt`

As capturas `lab9_*` reúnem as provas curtas que os capítulos citam, cada uma com o estado do banco no cabeçalho. O prefixo é só nome de arquivo: o Lab 9 mora em `lab/linhagem/`.

- `lab/saidas/lab9_preparo.txt`
- `lab/saidas/lab9_chave_identidade.txt`
- `lab/saidas/lab9_dbt_var_e_full_refresh.txt`
- `lab/saidas/lab9_dbt_venda_sem_versao.txt`
- `lab/saidas/lab9_fatos_da_carga.txt`
- `lab/saidas/lab9_fuso_por_sessao.txt`
- `lab/saidas/lab9_ligacao_com_a_versao.txt`
- `lab/saidas/lab9_provas_curtas_do_join.txt`
- `lab/saidas/lab9_psql_erro.txt`
- `lab/saidas/lab9_receita_tres_precos.txt`
- `lab/saidas/lab9_reprocesso_sintetico.txt`
- `lab/saidas/lab9_tzdata_da_imagem.txt`
- `lab/saidas/lab9_venda_sem_versao.txt`

**T-SQL, em `lab/sqlserver/saidas/`**

A pasta `2022/` e a pasta `2025/` trazem os mesmos arquivos. A `2025/` traz também `lab0_edicoes.txt`.

- `lab/sqlserver/saidas/2022/lab0_ambiente.txt`
- `lab/sqlserver/saidas/2022/lab1_silver_a_mao.txt`
- `lab/sqlserver/saidas/2022/lab2_fuso_e_datas.txt`
- `lab/sqlserver/saidas/2022/lab3_gold_estrela_e_fan_out.txt`
- `lab/sqlserver/saidas/2022/lab4_preco_update_e_scd2.txt`
- `lab/sqlserver/saidas/2022/lab5_conferencia_postgres.txt`
- `lab/sqlserver/saidas/2022/lab6_texto_e_collation.txt`
- `lab/sqlserver/saidas/2022/lab7_datas_em_texto.txt`
- `lab/sqlserver/saidas/2022/lab8_nulos.txt`
- `lab/sqlserver/saidas/2022/lab9_dedup.txt`
- `lab/sqlserver/saidas/2022/lab10_merge_e_recarga.txt`
- `lab/sqlserver/saidas/2022/lab11_chave_substituta.txt`
- `lab/sqlserver/saidas/2022/lab12_versoes.txt`
- `lab/sqlserver/saidas/2022/lab13_sintaxe_do_postgres.txt`
- `lab/sqlserver/saidas/2022/lab14_erro_na_recarga.txt`
- `lab/sqlserver/saidas/2022/lab15_datas_com_tab.txt`
- `lab/sqlserver/saidas/2025/lab0_edicoes.txt`
- `lab/sqlserver/saidas/dbt_sqlserver_resolucao.txt`
- `lab/sqlserver/saidas/diferencas_2022_2025.txt`
- `lab/sqlserver/saidas/diferencas_2025_enterprise_standard.txt`
- `lab/sqlserver/saidas/postgres_contraprova.txt`

**Linhagem, em `lab/linhagem/saidas/`**

- `lab/linhagem/saidas/dbt_01_linhagem.txt`
- `lab/linhagem/saidas/mssql_00_ambiente.txt`
- `lab/linhagem/saidas/mssql_01_extended_events.txt`
- `lab/linhagem/saidas/mssql_02_cache_de_plano.txt`
- `lab/linhagem/saidas/mssql_03_requests.txt`
- `lab/linhagem/saidas/mssql_04_query_store.txt`
- `lab/linhagem/saidas/mssql_05_catalogo.txt`
- `lab/linhagem/saidas/mssql_06_permissoes.txt`
- `lab/linhagem/saidas/mssql_07_reinicio.txt`
- `lab/linhagem/saidas/pg_00_ambiente.txt`
- `lab/linhagem/saidas/pg_01_activity.txt`
- `lab/linhagem/saidas/pg_02_statements.txt`
- `lab/linhagem/saidas/pg_03_log.txt`
- `lab/linhagem/saidas/pg_04_auto_explain.txt`
- `lab/linhagem/saidas/pg_05_catalogo.txt`
- `lab/linhagem/saidas/pg_06_replica.txt`
- `lab/linhagem/saidas/pg_07_reinicio.txt`
- `lab/linhagem/saidas/pg_08_custo_laboratorio.txt`

**Provas de chave.** As provas de chave substituta têm captura pública nas saídas `lab9_*` acima. Três seguem como teste à parte, sem arquivo publicado: a tabela de custo da seção 12.3, as armadilhas do hash e o `dbt_scd_id` da seção 12.4. Nível 3, em 2026-11-03, com `postgres:16.15-alpine`, `dbt-core` 1.12.6, `dbt-postgres` 1.11.0 e `dbt-adapters` 1.24.5.

---

## Capítulo 3, Fundamentos de orquestração

Fonte: `orquestracao/fundamentos/apostila.md`

### Apostila, Orquestração: fundamentos, do script à mão à Dag

> Trilha de Engenharia de Dados. Conduzida por Iuri Zambotto.

#### Sumário

- [0. Como usar esta apostila](#0-como-usar-esta-apostila)
- [1. Objetivo pedagógico](#1-objetivo-pedagógico)
- [2. Contexto de negócio](#2-contexto-de-negócio)
- [3. O que é orquestrar, e o que não é](#3-o-que-é-orquestrar-e-o-que-não-é)
- [4. Os degraus: à mão, agendador, orquestrador](#4-os-degraus-à-mão-agendador-orquestrador)
- [5. Vocabulário mínimo: Dag, tarefa, dependência, execução e estado](#5-vocabulário-mínimo-dag-tarefa-dependência-execução-e-estado)
- [6. Nova tentativa e idempotência: o preço do orquestrador](#6-nova-tentativa-e-idempotência-o-preço-do-orquestrador)
- [7. Tempo: agendamento, data lógica, reprocesso e catchup](#7-tempo-agendamento-data-lógica-reprocesso-e-catchup)
- [8. Fuso horário: o dia de quem?](#8-fuso-horário-o-dia-de-quem)
- [9. Saber que falhou: registro de carga, alerta e falha silenciosa](#9-saber-que-falhou-registro-de-carga-alerta-e-falha-silenciosa)
- [10. Proteger a origem e guardar o que some](#10-proteger-a-origem-e-guardar-o-que-some)
- [11. Onde rodar e quanto custa: a decisão do gestor](#11-onde-rodar-e-quanto-custa-a-decisão-do-gestor)
- [12. Do script à Dag: o mesmo fluxo, muda quem roda](#12-do-script-à-dag-o-mesmo-fluxo-muda-quem-roda)
- [13. Laboratório](#13-laboratório)
- [14. Exercícios, entregáveis e mini-desafio](#14-exercícios-entregáveis-e-mini-desafio)
- [15. Rubrica de validação da aprendizagem](#15-rubrica-de-validação-da-aprendizagem)
- [16. Erros comuns e como corrigir](#16-erros-comuns-e-como-corrigir)
- [17. Plano de continuidade](#17-plano-de-continuidade)
- [18. Glossário](#18-glossário)
- [Referências](#referências)
- [Fontes verificadas (2026-10-29)](#fontes-verificadas-2026-10-29)
- [Reconferência na 3.4.0](#reconferência-na-340)

#### 0. Como usar esta apostila

Por onde começar, se você não tem tempo de ler tudo? Pelo seu objetivo. Cada perfil de mentorado
tem um caminho curto, e nem todo caminho passa pelo laboratório.

**Leitura linear ou revisão pontual**

Na primeira vez, leia em ordem: cada capítulo usa o vocabulário do anterior. Para revisar, vá
direto pelo sumário. Termo novo tem definição de uma frase no glossário (18).

**Roteiro por perfil**

| Se você | Leia |
|---|---|
| quer só entender do que se trata | 3 e o começo do 4 |
| gerencia e quer decidir | 2, 4 e 11, com as perguntas para o seu time no fim do 11 |
| está começando na área | do 1 ao 13, em ordem, e o exercício prático do 14 |
| já trabalha com dados e quer migrar para engenharia | 5 a 10, 12, 13 e 14 |
| já é engenheiro e mira o próximo nível | 6 a 11 e 17 |

Quem vai montar segue até o laboratório. Quem decide não precisa instalar nada. Se hoje você roda
tudo à mão, está num bom ponto de partida: o capítulo 4 mostra quando vale automatizar.

**Versão de referência**

O exemplo é o Apache Airflow 3.3.2, estável desde 2026-09-17, na imagem
`apache/airflow:3.3.2-python3.13`. A linha 2 está em fim de vida desde 2026-04-22 e não recebe
mais correção. Achou tutorial antigo? Confira a versão antes de copiar.

**O que você precisa ter**

- Para ler: SQL básico, de ler e escrever um SELECT.
- Para o laboratório: Linux ou Windows com WSL2, nas combinações testadas que o capítulo 13
  lista; Docker com Compose 2.14.0 ou mais novo; 4 GB de memória para o Docker, sendo 8 GB o
  ideal segundo a documentação do Airflow; e espaço livre no disco físico. O arquivo oficial do
  Airflow para o Compose, no serviço de inicialização, avisa sem bloquear quando há menos de 10 GB
  de disco livre, 4000 MiB de memória ou 2 CPUs. Use os 10 GB de disco como piso.

O laboratório da mentoria usa um arquivo mais leve, sem essa checagem. Confira você, no Linux ou
no terminal do WSL:

```bash
docker compose version
numfmt --to=iec $(docker info --format '{{.MemTotal}}')
```

Nível 3, executado em 2026-10-29 num Linux com Docker 28.3.3 e GNU coreutils 9.4. Saída:
`Docker Compose version v2.39.1` e `31G`. A sua será outra. Vale o Compose 2.14.0 ou mais novo.
A memória sai em GiB, potência de 1024, e num Windows de 8 GB o WSL entrega cerca de 4 GB à VM
por padrão, então um valor um pouco abaixo de 4G é esperado. Perto de 4G já é suficiente para o
laboratório leve, que usou entre 1,1 e 1,3 GiB no teste; o compose oficial pode avisar abaixo
disso.

**O equívoco comum: medir o disco errado**

No Windows, o `df` de dentro do WSL mostra o tamanho máximo do disco virtual, não o que sobra no
disco físico. O disco virtual é o arquivo `ext4.vhdx`, em geral no C:. Na máquina de teste da
mentoria, o `df` mostrava cerca de 205 GiB livres com o C: em pouco mais de 2 GB. Confira no
PowerShell:

```powershell
Get-PSDrive C | Select-Object Free
```

Nível 3, executado em 2026-10-29 no Windows 11 (versão 10.0.26200) com WSL 2.7.13.0. A saída vem
em bytes. Se o WSL ou o Docker Desktop morar em outro disco, confira esse disco.

#### 1. Objetivo pedagógico

"Pesquisei com IA como montar meus dados. Recebi uma lista de ferramentas e arquiteturas. Por onde eu começo?"

Essa pergunta veio de um gerente de TI que montava a primeira arquitetura de dados da empresa. A lista não estava errada. Mesmo assim, ele travou. Ferramenta sem conceito não ajuda a decidir.

O que destravou foi conceito em degraus, um de cada vez, com uma ferramenta só como exemplo. Esta apostila segue esse caminho.

**O que você consegue fazer ao terminar**

- **Decidir** se uma carga fica à mão, vai para um agendador ou pede um orquestrador, com custo e risco de cada opção.
- **Separar** o código que trata o dado de quem roda esse código.
- **Desenhar** um fluxo de carga como Dag: o grafo dos passos, com ordem e dependência.
- **Tornar** uma carga segura para rodar de novo, sem duplicar linha.
- **Reprocessar** dias que já passaram, sabendo que intervalo cada execução cobre.
- **Detectar** quando uma carga falhou ou terminou sem trazer dado, antes da diretoria.
- **Perguntar** ao time o que importa antes de contratar: onde roda, quanto custa, quem mantém.

**O equívoco comum**

Achar que o objetivo é aprender uma ferramenta. A ferramenta muda de versão. O critério de decisão continua valendo.

#### 2. Contexto de negócio

"Como eu garanto que o número da diretoria chega todo dia, certo? E como sei quando ele não chegou?"

A apostila inteira responde a essa pergunta. Vamos responder acompanhando uma empresa fictícia.

**A rede de lojas**

O fio condutor é uma rede de lojas fictícia, com dados sintéticos. Ela tem quatro peças.

| Peça | O que é | No laboratório |
|---|---|---|
| ERP | Sistema que registra cada pedido | Banco `erp`, tabela `pedidos` |
| Réplica só leitura | Cópia do banco do ERP que aceita consulta e não aceita escrita | Simulada por um papel que só tem GRANT de SELECT no banco `erp`; o banco `dw` lê essa réplica por `postgres_fdw` |
| Armazém | Camadas bronze, silver e gold, tratadas em SQL | Banco `dw` |
| BI | Painel da diretoria, hoje alimentado por planilha | Fora do laboratório |

(Montagem executada no nível 3 em ambiente descartável, com Airflow 3.3.2 e PostgreSQL 16.15, em
2026-10-29.)

**Por que a réplica vem antes de tudo**

Nesta rede, o ERP trava tabela quando alguém consulta direto na produção: um relatório pesado segura quem está registrando pedido. Por isso o primeiro passo não é ferramenta de dados. É a réplica.

No PostgreSQL, uma réplica em espera ativa (hot standby) só aceita leitura; nem tabela temporária pode ser gravada nela. No SQL Server, a réplica legível do Always On trata toda consulta com isolamento por instantâneo (snapshot), o que elimina a disputa entre quem lê e quem escreve.

Se você decide a compra, confira a edição antes de prometer. O grupo de disponibilidade básico, da edição Standard, não permite leitura na réplica secundária. A réplica legível é recurso do grupo completo, da edição Enterprise.

**Bronze, silver e gold**

Da réplica, o dado passa por três camadas. Bronze guarda o dado cru, como chegou. Silver guarda o dado validado. Gold guarda o dado enriquecido, pronto para o negócio.

A documentação da Databricks chama esse desenho de arquitetura medalhão. Segui-lo é prática recomendada, não requisito.

O tratamento de cada camada é SQL dentro do banco. Quem roda esse SQL na ordem certa, e guarda o que aconteceu, é o assunto desta apostila.

**Duas frequências, um teto**

Um setor quer o número duas vezes por dia. Outro quer várias vezes por hora. A diretoria vai receber o número todo dia.

A atualização agendada do Power BI permite oito por dia na capacidade compartilhada. Duas por dia cabem com folga. Em Premium, PPU ou Fabric, o teto sobe para até 48 por dia, o que dá uma a cada meia hora. Várias por hora passam desse teto. E fonte local, como um ERP na rede da empresa, exige gateway.

É o primeiro sinal de que o horário do BI não resolve tudo.

**Começar à mão é uma decisão válida**

Na mentoria, o gerente de TI do capítulo 1 decidiu rodar tudo à mão no começo e automatizar quando a entrega à diretoria virasse recorrente. Os mentores concordaram. A rede fictícia segue o mesmo caminho.

À mão, você descobre de onde vem cada número e valida o SQL. Automatizar um SQL ainda errado só repete o erro mais vezes.

A hora de subir de degrau é critério da mentoria, não norma de mercado. Os sinais: a frequência aumenta, os passos se multiplicam, você precisa de alerta e de nova tentativa (retry), a entrega vira compromisso. O capítulo 4 detalha cada um.

**O equívoco comum**

Achar que começar à mão é atraso. O risco está em automatizar antes de saber o que o número significa.

Antes de escolher degrau, vale separar o que é orquestração do que não é. É o próximo capítulo.

#### 3. O que é orquestrar, e o que não é

"Trato o dado em Python ou em SQL?" A pergunta aparece cedo, na primeira arquitetura. A resposta
curta: o tratamento fica em SQL, no banco. O Python só manda rodar, na ordem certa.

Por trás dela está a frase guia desta apostila: **o orquestrador não é o código de limpeza, é
quem roda o código.** Vamos ver por que ela vale e onde termina o papel do orquestrador.

##### 3.1 Orquestrar é rodar na ordem, com memória

"O que um orquestrador faz que um script não faz?"

**O que é**

A definição técnica é executar um fluxo definido: primeiro A, depois B, depois C. A frase está
na documentação do Kubernetes, que a usa para dizer que ele não é só isso. Nos orquestradores de
dados, esse fluxo vem com estado, nova tentativa e histórico, como mostram as
ferramentas abaixo.

**Como funciona na prática**

Ferramentas diferentes descrevem o mesmo núcleo. O Luigi cuida de dependências, fluxo,
visualização e falhas, e avisa que não substitui os motores que processam o dado: só costura as
tarefas. O Prefect promete rastrear estado, tratar falha e monitorar.

O Apache Airflow, nosso exemplo, se define como plataforma para orquestrar fluxos em lote. A
mesma página cita também treino de modelos e cargas com LLM, mas o caso típico é o lote. Serve
bem quando o fluxo tem início e fim e roda em agenda, disparado por horário ou por evento. O
fluxo é escrito em Python, o que traz versionamento, trabalho em equipe e teste. Pela interface
você dispara uma execução, lê o log, reprocessa datas passadas (backfill) e roda de novo só as
tarefas que falharam. A documentação avisa: quem prefere clicar a programar talvez não ache ali
a melhor escolha, porque algum código sempre será necessário.

**O equívoco comum**

Ver a orquestração como uma etapa do fluxo, entre ingerir e transformar. Joe Reis, coautor do
livro *Fundamentals of Data Engineering* (2022), separa as etapas do ciclo de vida (gerar,
armazenar, ingerir, transformar, servir) das correntes que atravessam todas elas. Orquestração é
uma dessas correntes, ao lado de segurança e DataOps, entre outras. O orquestrador não faz uma
etapa. Ele faz as etapas acontecerem na ordem.

##### 3.2 Quem roda o código e quem trata o dado

"Se o Airflow é programado em Python, a limpeza também não deveria ser em Python?"

**O que é**

O orquestrador decide quando e em que ordem cada passo roda. O banco executa o SQL que trata o
dado.

**Como funciona na prática**

A documentação do Airflow é direta: a Dag, o grafo de tarefas do fluxo, não se importa com o que
acontece dentro das tarefas. Ela cuida de como executá-las: ordem, tentativas, tempo limite.

Na rede de lojas desta apostila, a camada silver resolve nulo, espaço sobrando, maiúscula e fuso
do pedido que veio do bronze. Quem faz isso é este SQL, arquivo completo:

```sql
-- Clean the day: nulls, padding, case, drop the redundant text column, local time to UTC.
DELETE FROM silver.pedidos
WHERE dia_local = %(dia)s::date;

INSERT INTO silver.pedidos (id, cliente, valor, status, criado_em_utc, dia_local)
SELECT
    id,
    COALESCE(NULLIF(initcap(trim(cliente)), ''), 'Não informado'),
    valor,
    COALESCE(lower(trim(status)), 'desconhecido'),
    criado_em AT TIME ZONE 'America/Sao_Paulo',
    criado_em::date
FROM bronze.pedidos
WHERE _dia_referencia = %(dia)s::date;
```

A parte do Airflow que cuida da silver é este trecho da Dag:

```python
silver = SQLExecuteQueryOperator(
    task_id="silver",
    conn_id=CONN_ID,
    sql="sql/silver_pedidos.sql",
    parameters={"dia": DIA},
    split_statements=True,
)

bronze(DIA) >> silver >> gold >> registrar
```

A tarefa aponta para o arquivo SQL e para o banco. `DIA` é o dia processado, o anterior à data
lógica; datas ganham capítulo próprio adiante. A última linha define a ordem. Nenhuma linha de
Python troca nulo nem ajusta fuso.

O laboratório prova a separação. O mesmo `silver_pedidos.sql` rodou à mão, por um script, e
depois como tarefa da Dag. Para 20 de outubro de 2026, o gold deu a mesma receita paga nas duas
formas: 430,90. Mudou quem manda rodar. O tratamento não mudou.

> Verificação: nível 3. Executado em 2026-10-29, em Linux nativo, com Airflow 3.3.2 (imagem
> `apache/airflow:3.3.2`, o mesmo digest de `apache/airflow:3.3.2-python3.13`, a tag que esta
> apostila fixa; Python 3.13.15) e Postgres 16.15-alpine. À mão:
> `docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20`. Pela Dag:
> `airflow tasks states-for-dag-run loja_idempotente retry_idempotente`, com `silver` em
> `success`, numa execução disparada com data lógica 2026-10-21 09:00 UTC (dia processado
> 20/10), em que a primeira tentativa do bronze tem uma queda simulada de propósito, pelo conf
> `simular_queda`; silver e gold rodaram uma vez, com sucesso. Python aprovado no `ruff check`
> (ruff 0.12.12). Trechos de `dags/sql/silver_pedidos.sql` e `dags/pipeline_loja.py`, do
> laboratório do capítulo 13.

Por isso começar à mão é um caminho válido. O SQL que você valida hoje é o mesmo que o
orquestrador vai rodar quando a entrega virar recorrente.

**O equívoco comum**

Achar que o orquestrador carrega o dado entre os passos. Ele passa referência e estado, não a
tabela. O XCom, canal do Airflow entre tarefas, é para pouco dado; a documentação veta valores
grandes, como tabelas em memória do Python (dataframes). Arquivo no disco local também não serve,
porque a tarefa seguinte provavelmente roda em outro servidor. Dado grande fica num armazenamento
remoto, e segue adiante só o caminho. Na Dag da loja, cada tarefa lê e grava no banco.

##### 3.3 Os vizinhos que não são orquestração

"Pesquisei e apareceram DMS, Debezium e dbt na mesma lista que o Airflow. É tudo a mesma coisa?"

**O que é**

Não. São vizinhos, e cada um responde a uma pergunta diferente.

| Categoria | Exemplo | Pergunta que responde |
|---|---|---|
| Orquestração | Airflow | Quando e em que ordem cada passo roda, e o que aconteceu com ele? |
| Replicação e captura de mudanças (CDC) | AWS DMS, Debezium | Como levar cada mudança da origem para outro lugar, de forma contínua? |
| Organização de SQL | dbt | Como escrever e encadear as transformações em SQL no banco? |

**Como funciona na prática**

Ferramentas de replicação e CDC, como o AWS DMS e o Debezium, leem as mudanças no log de
transações do banco de origem e as levam de forma contínua para outro lugar. O orquestrador não
faz essa cópia. No caso do DMS, o Airflow tem operadores para criar, iniciar, parar e apagar a
tarefa de replicação e um sensor que espera a tarefa terminar; quem copia continua sendo o DMS.

O dbt organiza a transformação em SQL: você escreve consultas `SELECT` e ele cria as tabelas e
visões (views) no banco, na ordem certa entre os modelos. Quando ele roda, quem decide é o
agendamento, na plataforma do próprio dbt ou num orquestrador como o Airflow, em que a execução
do dbt vira um passo do fluxo.

**O equívoco comum**

Achar que, com o dbt, o orquestrador some. O dbt resolve a ordem entre os modelos dele, dentro do
banco. Quem encadeia o dbt com o que está fora dele, como a carga que vem da réplica, é o
orquestrador.

Se orquestrar é rodar na ordem e guardar o que aconteceu, a próxima pergunta é quando você
precisa disso. O capítulo 4 responde em degraus.

#### 4. Os degraus: à mão, agendador, orquestrador

"Preciso de Airflow já, ou posso começar rodando à mão?" A resposta depende do degrau em que a
carga está. São três. Cada um custa mais que o anterior e resolve algo que o anterior não
resolve. Você sobe quando o sinal aparece, não quando a ferramenta aparece numa lista.

##### 4.1 Degrau 1: à mão

"Rodar à mão no começo não é amador?"

**O que é**

Rodar à mão é você disparar o script quando precisa e conferir o resultado na tela.

**Como funciona na prática**

No laboratório da mentoria, um script Python executa em ordem os arquivos SQL de bronze, silver e
gold de um dia, numa transação só. O Python não trata dado: só manda o banco rodar o SQL. Cada
dia levou cerca de 3 segundos, contando a subida do contêiner pelo `docker compose run`, sem
Airflow.

```bash
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20
```

Trecho da saída:

```text
  bronze_pedidos.sql: ok
  silver_pedidos.sql: ok
  gold_vendas_por_dia.sql: ok
  registrar_carga.sql: ok
  resultado: bronze=4 silver=4 receita_paga=430.90
```

Nível 3: executado em ambiente descartável em 2026-10-29, com Docker Engine 28.3.3, Compose
2.39.1, Postgres 16.15, Python 3.13.15 e psycopg 3.3.5, sobre dados sintéticos.

A primeira tentativa falhou: um comentário com ponto e vírgula partiu a instrução no lugar
errado, e nada foi gravado. É para isso que este degrau serve: descobrir o dado, errar perto e
validar o SQL antes de pôr qualquer coisa num horário.

**O equívoco comum**

Achar que começar à mão é erro. O capítulo 2 já contou: o gerente de TI do caso começou assim, e
os mentores concordaram. O custo deste degrau está na pessoa: se ela esquece ou sai de férias, a
carga não roda.

##### 4.2 Degrau 2: agendador

"Se eu agendar o script, já estou orquestrando?"

**O que é**

Agendador é a ferramenta que dispara um comando num horário; ele não resolve dependência entre
passos.

**Como funciona na prática**

O cron é o agendador do Unix. Pela especificação POSIX, o crontab é uma lista de comandos com
horários. A única reação a erro descrita é mandar por e-mail a saída não redirecionada. Não há
dependência entre comandos nem nova tentativa. O livro de SRE do Google resume: o cron
dispara e esquece.

No laboratório, o script do degrau 1 foi para um crontab que roda a cada minuto. Os cinco campos
são minuto, hora, dia do mês, mês e dia da semana.

```text
* * * * * cd /lab && python scripts/pipeline.py --executor cron >> /var/log/pipeline.log 2>&1
```

Nível 3: executado em ambiente descartável em 2026-10-29, com o `crond` do busybox numa imagem
`python:3.13.15-alpine3.24`. O cron fica aqui como explicação, sem laboratório para você.

Depois, derrubamos a réplica. O erro ficou num arquivo dentro do contêiner, nada tentou de novo
antes do minuto seguinte e o registro de carga não ganhou linha. Sem alerta configurado, ninguém
seria avisado. E o relógio do contêiner estava em UTC: um agendamento de 07h ali dispararia às
04h de Brasília. O capítulo 8 volta ao fuso.

Você provavelmente já tem um agendador: o Agendador de Tarefas do Windows (ou o
`schtasks /create /sc` na linha de comando), o SQL Server Agent, o `pg_cron` no Postgres ou a
atualização agendada do Power BI. A tabela da seção 4.4 compara o que cada um entrega. Se o seu
cron mora no WSL, atenção: a distro desliga depois de 15 segundos ociosa e, por inferência que
não testamos, o cron só dispara com ela de pé.

**O equívoco comum**

Achar que agendar é orquestrar. Agendar resolve a hora; não resolve a ordem, o aviso nem o
histórico. O intervalo curto tem armadilha própria: se a execução anterior ainda não terminou, a
próxima já começa, e elas se empilham. E o modelo periódico fica mais frágil à medida que o volume
cresce. O livro de SRE prefere pular a dobrar, porque a execução pulada se recupera e a dobrada
às vezes não. Se você fica no cron, o `flock -n` faz a execução sobreposta falhar em vez de
esperar:

```bash
( flock -n carga.lock sh -c 'echo "1a: rodando"; sleep 3; echo "1a: fim"' ) &
sleep 0.5
flock -n carga.lock sh -c 'echo "2a: rodando"'; echo "2a saiu com $?"
wait
flock -n carga.lock sh -c 'echo "3a: rodando"'; echo "3a saiu com $?"
```

```text
1a: rodando
2a saiu com 1
1a: fim
3a: rodando
3a saiu com 0
```

Nível 3: executado em ambiente descartável em 2026-10-29, com o util-linux 2.39.3. A segunda
execução não começou; a terceira rodou depois que a trava foi liberada.

##### 4.3 Degrau 3: orquestrador

"O que o Airflow faz que o agendador não faz?"

**O que é**

Orquestrador é quem roda o código na ordem certa e guarda o estado; não é o código de limpeza.

**Como funciona na prática**

O salto não é ter horário, porque o cron também tem. É dependência entre passos, estado de cada
execução, nova tentativa, aviso e histórico. A seção 3.1 mostrou o que o Airflow oferece para
isso: o fluxo escrito em Python e uma interface para disparar, ler o log, reprocessar datas
passadas e refazer só as tarefas que falharam.

Nova tentativa e aviso existem, mas é você quem liga. No Airflow 3.3.2, o padrão é zero novas
tentativas, e o aviso de falha vem de uma função de retorno (callback) ou de um notificador
(notifier) que você configura. Os capítulos 6 e 9 mostram os dois.

O preço, medido numa mesma máquina em 2026-10-29: os degraus 1 e 2 couberam na casa de 34 MiB de
memória, já com o banco, e numa imagem de 72,7 MB. O Airflow no modo local (LocalExecutor) subiu
em 1 min 17 s, em quatro contêineres. Ficou na casa de 680 MiB logo depois de subir e de 0,86 GiB
depois dos experimentos, com imagem de 2,33 GB. E ele sempre exige algum código, como a seção 3.1
avisou.

**O equívoco comum**

Achar que o orquestrador melhora o dado. Ele não limpa nulo nem acerta fuso; quem faz isso é o
SQL da silver. Se o SQL de tratamento não está validado, o orquestrador repete o erro no horário,
todo dia.

##### 4.4 Tabela comparativa

| Degrau e ferramenta | Dispara por | Nova tentativa | Aviso de falha | Ordem entre passos | Histórico e reprocesso | Custo e risco |
|---|---|---|---|---|---|---|
| À mão | Você | Você roda de novo | Você vê na tela | A ordem do script | Só o que o script registrar; você roda dia a dia | Quase nada de máquina; depende de alguém lembrar |
| cron | Horário | Não | E-mail com a saída não redirecionada | Não | Só o que o script registrar | Na casa de 5 MiB no laboratório; o erro fica num arquivo que ninguém lê |
| Agendador de Tarefas do Windows | Horário e evento do sistema | Sim, com contagem e intervalo | Aviso nativo não achado na documentação | Não conferido | Sem reprocesso de datas passadas; roda um horário perdido se você ligar a opção, desligada por padrão e só para alguns tipos de gatilho por horário | Já vem no Windows |
| SQL Server Agent | Agenda, alerta ou sob demanda | Não conferido | E-mail via Database Mail | Passos dentro de um trabalho (job) | Não conferido | Vem desligado; não existe no Express |
| `pg_cron` | Horário, dentro do Postgres | Não conferido | Não conferido | Não conferido | Histórico numa tabela do banco; uma instância de cada trabalho por vez | Fuso padrão GMT |
| Atualização agendada do Power BI | Horário: 8 por dia na capacidade compartilhada, 48 em Premium, PPU ou Fabric | Não conferido | E-mail ao dono; agenda desativada após quatro falhas seguidas | Não conferido | Não conferido | Começa em até 15 minutos do horário, pode atrasar até uma hora; banco na sua rede exige gateway |
| Airflow | Horário ou evento | Sim, por tarefa; zero por padrão | Função de retorno ou notificador que você configura | Sim, a Dag é o grafo | Estado e log de cada execução; backfill pela interface | Na casa de 0,86 GiB e imagem de 2,33 GB no laboratório; exige código e alguém que mantenha |

Alguns agendadores, como o SQL Server Agent, encadeiam passos dentro de um mesmo trabalho; o que
continua faltando é dependência entre trabalhos e sistemas e reprocesso de datas passadas.

"Não conferido" quer dizer que a documentação aberta para esta apostila não respondeu, não que o
recurso falte.

##### 4.5 Quando subir de degrau

"Como sei que chegou a hora de automatizar?"

**O que é**

O sinal de subir é o momento em que o degrau atual passa a custar mais que o próximo. Os sinais
abaixo são critério da mentoria; nenhuma fonte primária neutra lista quando automatizar.

**Como funciona na prática**

Vamos ao caso. Um setor quer o número duas vezes por dia; outro, várias vezes por hora. A
atualização agendada do Power BI permite 8 por dia na capacidade compartilhada. Duas por dia
cabem com folga. Várias por hora não cabem, nem no limite de 48 por dia, que dá duas por hora em
média. O segundo setor pede um agendador fora do BI, e os outros sinais decidem entre cron e
orquestrador.

Depois vem a diretoria. Enquanto a entrega é eventual, rodar à mão é razoável. Quando ela vira
diária, ganha a cara do que o livro de SRE chama de trabalho penoso (toil): manual, repetitivo,
automatizável, tático, sem valor duradouro e crescendo junto com o serviço.

Sinais de subir:

- A carga ganhou dia e hora, e alguém cobra quando ela não chega.
- Há passos que dependem uns dos outros: réplica, bronze, silver, gold e registro de carga.
- Alguém precisa saber quando falhou, e a falha pede nova tentativa.
- Você precisa refazer dias passados depois de corrigir o SQL.
- A frequência passou do que a ferramenta atual aguenta.

Sinais de que ainda não é hora:

- O SQL de tratamento ainda não está validado.
- Você ainda está descobrindo de onde vem cada número.
- A entrega ainda é eventual.

**O equívoco comum**

Subir por catálogo, não por sinal. O mesmo livro avisa que não convém automatizar todo componente
de todo sistema e que automação sem critério cria tantos problemas quanto resolve. Suba um degrau
por vez e leve junto o que aprendeu à mão.

Quando o sinal aparecer, você vai precisar das palavras do orquestrador. O capítulo 5 dá o
vocabulário mínimo.

#### 5. Vocabulário mínimo: Dag, tarefa, dependência, execução e estado

Antes do código, o desenho. Este capítulo dá as palavras do desenho e mostra o que o orquestrador guarda de cada execução, com o Airflow 3.3.2 como exemplo.

##### 5.1 Dag, o fluxo como grafo

"Todo mundo fala em Dag. O que é isso?"

**O que é**

Dag é um grafo dirigido sem ciclo de tarefas. No Airflow, é a definição do fluxo.

Dirigido: cada seta tem sentido. Sem ciclo: nenhum caminho volta ao ponto de partida. A documentação do Airflow escreve "Dag", e não "DAG", porque ali o termo foi além da estrutura matemática.

**Como funciona na prática**

Vamos desenhar o fluxo da loja no papel:

```text
réplica só leitura   (origem: o bronze lê dela, não é tarefa)
        |
        v
     bronze --> silver --> gold --> registrar_carga --> checar_repeticao
```

Este é o desenho alvo. No laboratório ele está dividido em duas Dags: uma faz bronze, silver, gold e o registro; a outra registra a carga e checa a repetição.

Cada nome é uma tarefa. Cada seta é uma dependência.

**O equívoco comum**

Achar que a Dag faz o trabalho. Ela só diz a ordem. Quem limpa nulo e ajusta fuso é o SQL de cada camada.

##### 5.2 Tarefa, operador e sensor

"Cada nome do desenho vira o quê no código?"

**O que é**

Tarefa (task) é um passo da Dag, criado a partir de um operador. Operador é um modelo de tarefa, como o que executa SQL num banco.

**Como funciona na prática**

Chamar um operador dentro da Dag cria uma tarefa. Na Dag do fluxo da loja (pipeline_loja), silver, gold e registrar_carga usam o `SQLExecuteQueryOperator`; o bronze é uma função Python com `@task`, que também vira tarefa.

Sensor é um operador que só espera uma condição externa. Se a réplica atrasar, um sensor antes do bronze espera por ela. O laboratório não usa sensor.

**O equívoco comum**

Achar que a tarefa precisa tratar o dado em Python. Aqui o Python só manda rodar. O tratamento é SQL, dentro do banco.

##### 5.3 Dependência e disparo

"Como o orquestrador sabe a ordem? E o que faz o fluxo começar?"

**O que é**

Dependência é a aresta do grafo: uma tarefa só começa depois das anteriores.

**Como funciona na prática**

Por padrão, uma tarefa espera todas as anteriores terminarem com sucesso. No código, a seta do desenho vira `>>`:

```python
bronze(DIA) >> silver >> gold >> registrar
```

Nível 3: Airflow 3.3.2, Linux, 2026-10-29; `airflow tasks states-for-dag-run` mostrou as quatro tarefas em `success`, na ordem. `DIA` é o dia processado (capítulo 7).

Passar o resultado de uma tarefa para outra também cria a dependência. Numa Dag menor do laboratório, registro_de_carga, é assim que checar_repeticao espera registrar_carga:

```python
linhas = registrar_carga()
criar_tabelas >> carregar_pedidos_tratados >> linhas
checar_repeticao(linhas)
```

Nível 3, mesma versão e data: três execuções, uma agendada e duas com `airflow dags trigger registro_de_carga`, gravaram 5, 7 e 7 linhas; a terceira falhou em checar_repeticao, como esperado.

A execução nasce, no dia a dia, de três jeitos. Disparo por horário: a agenda cria a execução; no laboratório, `0 6 * * *`, todo dia às 6h de Brasília, porque a data de início da Dag declara esse fuso; sem fuso declarado, o Airflow usa UTC (capítulo 8). Disparo por evento: a Dag roda quando uma tarefa atualiza um dado (asset) e termina com sucesso. E disparo à mão. O reprocessamento de datas passadas e o catchup também criam execuções; ficam para o capítulo 7.

**O equívoco comum**

Achar que horário resolve ordem. Agendar a gold meia hora depois do bronze não é dependência. Se o bronze atrasar, a gold roda com dado velho.

##### 5.4 Execução e estado

"O que o orquestrador guarda cada vez que o fluxo roda?"

**O que é**

Execução da Dag (Dag run) é uma instância da Dag no tempo, com estado próprio. Dentro dela, cada tarefa vira uma instância de tarefa, também com estado.

**Como funciona na prática**

O caminho ideal de uma tarefa e os estados que você mais vai ver fora dele:

| Caminho ideal | Fora do caminho ideal |
|---|---|
| `none`, `scheduled`, `queued`, `running`, `success` | `failed`, `up_for_retry`, `upstream_failed` |

A execução herda o estado das tarefas finais, as que não têm seguinte; o capítulo 9 mostra a armadilha que isso esconde. O Airflow guarda ainda o tipo da execução, agendada ou manual, e um log por tentativa.

**Como inspecionar**

```bash
airflow tasks states-for-dag-run registro_de_carga <run_id>
```

Saída observada na execução que repetiu a contagem (trecho, sem as colunas de data):

```text
task_id                   | state
==========================+========
criar_tabelas             | success
carregar_pedidos_tratados | success
registrar_carga           | success
checar_repeticao          | failed
```

Nível 3: Airflow 3.3.2, Linux, 2026-10-29, via `docker compose exec airflow-scheduler`.

**O equívoco comum**

Achar que `success` quer dizer dado certo. Quer dizer que a tarefa terminou sem erro. No laboratório, simulamos uma queda logo depois de o bronze gravar. A Dag do laboratório liga uma nova tentativa (`retries=1`); sem isso, o Airflow 3 não tenta de novo. A nova tentativa gravou o dia de novo (dois logs, `attempt=1.log` e `attempt=2.log`), e tudo terminou em `success`, com cada pedido duas vezes no bronze. A queda foi simulada; a duplicação, real. Capítulos 6 e 9.

##### 5.5 As peças do Airflow 3: quem lê, quem decide, onde fica

"Salvei o arquivo da Dag. Por que ela não aparece?"

**O que é**

O Airflow 3 é feito de peças separadas, cada uma com um papel.

**Como funciona na prática**

- **Dag processor**: lê os arquivos das Dags. No Airflow 3, roda à parte, até no ambiente local.
- **Scheduler**: decide o que roda e quando. O executor é configuração dele; o padrão, `LocalExecutor`, roda até 32 tarefas (`parallelism`) como subprocessos do scheduler. Em contêiner, ajuste o `parallelism` ao limite de memória; o laboratório usa 4.
- **API server**: substitui o webserver do Airflow 2.
- **Banco de metadados**: guarda execuções, estados e histórico.

O Dag processor procura arquivo novo a cada 300 segundos, por padrão: Dag nova pode levar até cinco minutos para aparecer. Arquivo conhecido é relido a cada 30 segundos. O laboratório baixa a busca para 30.

Entre tarefas passa pouco dado, pelo XCom, como a seção 3.2 mostrou; no laboratório, só a contagem de linhas. No Airflow 3, o XCom é limpo a cada nova tentativa.

Três padrões mudaram no Airflow 3: sem agenda, a Dag só roda à mão, porque o padrão de `schedule` é `None`; toda Dag nasce pausada; e o catchup, que cria sozinho as execuções perdidas, vem desligado. No laboratório, as Dags nasceram com `is_paused` em `True`. Nível 3: Airflow 3.3.2, Linux, 2026-10-29, com `airflow dags list` via `docker compose exec airflow-scheduler`.

**O equívoco comum**

Material do Airflow 2 diz que o scheduler lê os arquivos. No 3, quem lê é o Dag processor, e ele é obrigatório. Se a Dag não aparece, confira se ele está de pé, espere a próxima busca e rode `airflow dags list-import-errors`; no laboratório, `No data found` quis dizer nenhum arquivo com erro. Nível 3: Airflow 3.3.2, Linux, 2026-10-29, com `airflow dags list-import-errors` via `docker compose exec airflow-scheduler`.

Com o vocabulário na mão, vamos ao custo que vem junto: o orquestrador roda as coisas de novo. É o capítulo 6.

#### 6. Nova tentativa e idempotência: o preço do orquestrador

"Rodei a carga de ontem de novo, só para garantir. O painel dobrou. Nada deu erro. O que aconteceu?"

O orquestrador traz três jeitos de rodar o mesmo dia outra vez. A nova tentativa de uma tarefa que falhou. O reprocessamento de datas passadas. E a limpeza (clear) de uma tarefa, para ela rodar de novo. À mão, você faz o mesmo quando esquece que já rodou.

Esse é o preço do orquestrador. Antes de ligar qualquer um desses recursos, a carga precisa aguentar rodar de novo.

##### 6.1 Idempotência

"Idempotência parece palavra de engenheiro. Por que eu preciso dela?"

**O que é**

Idempotência: rodar de novo dá o mesmo resultado de rodar uma vez.

A definição que usamos parte da RFC 9110, a especificação do HTTP: um método é idempotente quando várias requisições idênticas têm o mesmo efeito de uma só. A RFC também diz que o cliente não deve repetir sozinho uma requisição que não é idempotente. Ela trata de HTTP, não de dados; levar a definição para uma carga é extrapolação nossa, didática. A lógica vale igual: só repita sozinho o que aguenta ser repetido.

**Como funciona no Airflow**

A página de boas práticas do Airflow 3.3.2 transforma isso em regra para cada tarefa:

- Trate a tarefa como uma transação de banco, sem resultado pela metade.
- Ela deve dar o mesmo resultado a cada reexecução, porque o Airflow pode tentar de novo.
- Não use INSERT numa reexecução, porque pode duplicar linha. Troque por UPSERT, que insere ou atualiza pela chave, numa operação só.
- Leia e grave numa partição específica; a documentação sugere `data_interval_start` como partição. Atenção: no Airflow 3, com a agenda em cron padrão, a janela tem duração zero e esse valor é o próprio momento do disparo; o capítulo 7 mostra como escolher o dia certo, e o laboratório usa a data lógica menos um dia. Nunca leia "o dado mais recente disponível".
- Não use `now()` em cálculo crítico.

**O equívoco comum**

Achar que idempotência é assunto só de engenheiro sênior. Ela é a primeira coisa a conferir em qualquer carga que alguém, ou algo, pode rodar duas vezes.

##### 6.2 O que provamos: o mesmo dia, duas vezes

"Se eu rodar o dia 20 de novo, o que muda?" Vamos ver por que duplicou.

**Como funciona na prática**

No laboratório da rede de lojas, a carga de um dia lê a réplica, grava o bronze e refaz silver e gold. Testamos duas versões do bronze. A ingênua só insere. A idempotente apaga o dia e insere de novo, na mesma transação. O `%(dia)s` é o dia que o script passa.

```sql
-- Naive load: every rerun of the same day appends the same rows again.
INSERT INTO bronze.pedidos
    (id, cliente, valor, valor_texto, status, criado_em, atualizado_em, _dia_referencia)
SELECT id, cliente, valor, valor_texto, status, criado_em, atualizado_em, %(dia)s::date
FROM replica.pedidos
WHERE criado_em >= %(dia)s::date
  AND criado_em < %(dia)s::date + 1;
```

```sql
-- Idempotent load: replace the whole day, the caller commits both statements together.
DELETE FROM bronze.pedidos
WHERE _dia_referencia = %(dia)s::date;

INSERT INTO bronze.pedidos
    (id, cliente, valor, valor_texto, status, criado_em, atualizado_em, _dia_referencia)
SELECT id, cliente, valor, valor_texto, status, criado_em, atualizado_em, %(dia)s::date
FROM replica.pedidos
WHERE criado_em >= %(dia)s::date
  AND criado_em < %(dia)s::date + 1;
```

Nível 3: executado em ambiente descartável em 2026-10-29, com
`docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20` e o mesmo comando
com `--modo ingenuo`; PostgreSQL 16.15, Python 3.13.15, psycopg 3.3.5. Dados sintéticos.

Carregamos o dia 20 com a versão que apaga e regrava: 4 linhas, 430,90. Rodar de novo deu o mesmo. Depois, sobre esse dia já carregado, rodamos a versão ingênua duas vezes: 8 linhas e 861,80, depois 12 linhas e 1.292,70. Por fim, voltamos à versão que apaga e regrava.

| Ordem | Versão | Linhas no bronze | Receita do dia |
|---|---|---|---|
| 1 | Apaga e regrava o dia | 4 | 430,90 |
| 2 | Apaga e regrava o dia | 4 | 430,90 |
| 3 | Ingênua (só INSERT) | 8 | 861,80 |
| 4 | Ingênua (só INSERT) | 12 | 1.292,70 |
| 5 | Apaga e regrava o dia | 4 | 430,90 |

Todas as execuções terminaram com sucesso. Nenhum erro, nenhum aviso.

A quinta execução rodou sobre o dia triplicado e voltou a 4 linhas e 430,90. Apagar e regravar também conserta o dia duplicado.

**O equívoco comum**

Silver e gold já apagavam e regravavam o dia. Mesmo assim, dobraram, porque refizeram o dia a partir de um bronze duplicado. A idempotência começa no primeiro passo que grava.

##### 6.3 Quatro jeitos de gravar, um que duplica calado

"Eu ponho chave primária e pronto?"

**Como funciona na prática**

Gravamos a mesma carga do dia 21 duas vezes, em três tabelas de rascunho, e comparamos com a versão que apaga e regrava o dia.

| Jeito de gravar | Segunda carga do mesmo dia | Sinal | Serve para |
|---|---|---|---|
| INSERT sem chave | Duplica: 3 linhas viram 6 | Nenhum, termina com sucesso | Nada que possa rodar de novo |
| INSERT com chave primária | Falha com `duplicate key value violates unique constraint` | Alto, a carga para | Barrar a duplicação; não roda de novo sozinha |
| UPSERT (`ON CONFLICT DO UPDATE`) | Fica igual: 3 linhas | Nenhum, resultado igual | Linhas com chave estável, como o número do pedido |
| Apagar e regravar o dia | Fica igual e conserta o dia duplicado | Nenhum, resultado igual | Carga por dia ou por partição |

No PostgreSQL, `ON CONFLICT DO UPDATE` garante um resultado atômico, INSERT ou UPDATE, mesmo com concorrência, desde que não haja um erro independente. É o que se chama UPSERT.

```sql
INSERT INTO com_upsert SELECT id, valor FROM replica.pedidos WHERE criado_em::date = '2026-10-21'
    ON CONFLICT (id) DO UPDATE SET valor = EXCLUDED.valor;
```

Nível 3: executado em ambiente descartável em 2026-10-29, duas vezes seguidas, com
`psql -U dw -d dw -f -` contra PostgreSQL 16.15. Na tabela com chave primária e INSERT puro, a segunda carga respondeu:

```text
psql:<stdin>:11: ERROR:  duplicate key value violates unique constraint "com_chave_pkey"
DETAIL:  Key (id)=(105) already exists.
```

Esses jeitos têm nome na literatura. No repositório de código do livro *Data Engineering Design
Patterns*, de Bartosz Konieczny, o capítulo de idempotência reúne padrões que aqui chamamos de
sobrescrita (Fast Metadata Cleaner, Data Overwrite), de merge (Merger, Stateful Merger) e de
idempotência por chave (Keyed Idempotency), entre outros.

**O equívoco comum**

Achar que a chave primária resolve. Ela troca a duplicação calada por uma falha alta, o que é melhor que dobrar. Mas a mesma carga, rodada de novo, bate na mesma chave e falha outra vez.

##### 6.4 Nova tentativa: ligar depois, com teto

"Por que não ligo cinco tentativas em tudo e esqueço?"

**O que é**

Nova tentativa (retry): rodar de novo uma tarefa que falhou. No Airflow 3, desligada por padrão.

**Como funciona no Airflow**

Sem configuração, o Airflow 3.3.2 não tenta de novo: `default_task_retries` vale 0. Também não há tempo limite: com `default_task_execution_timeout` vazio, a tarefa nunca é interrompida por demora. Você liga as tentativas na Dag ou na tarefa. No laboratório, ligamos uma, com 10 segundos de espera:

```python
@dag(
    dag_id=dag_id,
    schedule="0 6 * * *",
    start_date=pendulum.datetime(2026, 10, 15, tz="America/Sao_Paulo"),
    catchup=False,
    max_active_runs=1,
    default_args={"retries": 1, "retry_delay": pendulum.duration(seconds=10)},
    tags=["mentoria", "laboratorio"],
)
```

Nível 3: passou em `ruff check --select E,F,W,I,B,UP` (ruff 0.12.12) e foi executado em ambiente
descartável em 2026-10-29, no Airflow 3.3.2 (imagem `apache/airflow:3.3.2`, o mesmo digest de `apache/airflow:3.3.2-python3.13`, com Python 3.13.15), com
`airflow dags trigger loja_ingenua -l 2026-10-21T09:00:00+00:00 -r retry_ingenuo -c '{"simular_queda": true}' -o plain`
dentro do contêiner do scheduler, e o equivalente para `loja_idempotente`.

Depois provocamos uma queda. Atenção: a falha é simulada. Na primeira tentativa, a tarefa do bronze grava, confirma e levanta um erro, como um processo que cai logo depois de gravar.

- Na versão ingênua, a segunda tentativa grava o dia outra vez. A execução termina com sucesso. O gold dobra: 8 pedidos e 861,80.
- Na versão idempotente, a segunda tentativa apaga as 4 linhas da primeira e regrava 4. O gold fica em 4 pedidos e 430,90.

**Espera crescente e teto**

Nova tentativa resolve falha passageira. A AWS chama as novas tentativas de egoístas: cada uma gasta mais tempo do servidor e pode piorar uma sobrecarga. A recomendação é backoff exponencial (esperar cada vez mais entre uma tentativa e outra), com teto, com jitter (um sorteio na espera, para as tentativas não chegarem juntas) e com limite de tentativas. E, para a AWS, uma chamada com efeito colateral só é segura de repetir se for idempotente; uma carga que grava dado é exatamente esse caso.

Não verificado: se o Airflow 3.3.2 sorteia a espera; não conferimos isso na documentação.

**Erro que tentar de novo não resolve**

Uma chave de API inválida continua inválida na quinta tentativa. Esse erro deve falhar direto, com `AirflowFailException`, que marca a tarefa como falha e ignora as tentativas restantes. Desde a versão 3.3.0, as políticas de nova tentativa (Retry Policies) decidem por tipo de erro entre tentar de novo, falhar já ou seguir a regra padrão. Podem falhar antes; nunca passam do máximo configurado.

**O equívoco comum**

Tratar nova tentativa como conserto. Numa carga que não é idempotente, ela troca uma falha visível por um número dobrado e verde.

##### 6.5 Pular é melhor que dobrar

"E se eu não souber se a carga de ontem rodou?"

**O que é**

O livro *Site Reliability Engineering*, do Google, separa as rotinas agendadas em dois eixos. Algumas rodam duas vezes sem dano, como a coleta de lixo; outras não, como o envio de um boletim por e-mail. Algumas podem pular uma execução; outras não, como a folha de pagamento. Entre pular e dobrar, o Google prefere pular: a execução pulada se recupera, a dobrada às vezes não. E o dono deve acompanhar o efeito da rotina por conta própria.

**Como funciona na prática**

Na rede de lojas, o efeito é a receita do dia. O status verde não mostrou a duplicação em nenhum caminho testado na versão ingênua:

- nova tentativa: 430,90 virou 861,80;
- reprocessamento de três dias, rodado duas vezes: os três dias dobraram;
- limpeza da tarefa do bronze e das seguintes, num dia já carregado: 111,90 virou 223,80.

Na versão idempotente, a nova tentativa e o reprocessamento não mudaram o número; a limpeza foi testada só na ingênua. O capítulo 7 detalha o reprocessamento, e o 9 mostra como o registro de carga acompanha o efeito.

**Como inspecionar antes de ligar**

1. Rode o mesmo dia duas vezes, à mão.
2. Compare contagem de linhas e soma depois de cada uma. Precisam ser iguais.
3. Confira se cada passo que grava apaga e regrava a sua partição ou usa UPSERT pela chave.
4. Procure `now()` e "o mais recente" no SQL que calcula número.
5. Só então ligue as tentativas, com teto e espera crescente.

Começar à mão continua valendo. É à mão que você vê o número dobrar pela primeira vez, sem diretoria olhando.

**O equívoco comum**

Achar que o status verde prova que o dado está certo. Ele prova que o código terminou.

Se rodar de novo é seguro, falta saber qual dia cada execução processa. É o capítulo 7.

#### 7. Tempo: agendamento, data lógica, reprocesso e catchup

"Corrigi o SQL da silver. Como refaço a semana passada para a diretoria?"

Antes de apertar qualquer botão, responda duas perguntas. Qual dia cada execução processa? E o que acontece se um dia rodar duas vezes? A segunda o capítulo 6 já respondeu: só reprocesse a versão que apaga e regrava o dia. Este capítulo responde a primeira.

Tudo aqui foi conferido no Airflow 3.3.2. Onde a documentação e o comportamento divergem, seguimos o que rodou.

##### 7.1 A agenda vira uma regra: o timetable

"Escrevi `@daily`. Que dia essa execução carrega?"

**O que é**

Timetable é a regra que transforma a agenda em execuções e janelas de dados. Janela de dados é o intervalo de tempo que uma execução deve processar.

**Como funciona no Airflow**

No Airflow 3, a configuração `create_cron_data_intervals` vem desligada. Assim, `"0 0 * * *"`, `"@daily"` e `"@hourly"` viram `CronTriggerTimetable`, e `timedelta(days=1)` vira `DeltaTriggerTimetable`. Sem `interval=`, o `CronTriggerTimetable` não tem janela: data lógica, início e fim da janela recebem o mesmo instante, o do disparo. A janela tem duração zero.

Para a janela cobrir o dia anterior, declare `interval=`. A data lógica passa a ser o início da janela, o disparo menos um dia.

Dags diárias iguais, que só mudam a agenda, receberam isto no disparo de 29/10 às 00:00 UTC (21h do dia 28 em Brasília):

| Agenda | Timetable | Janela de dados | `ds` | Linhas lidas da janela |
|---|---|---|---|---|
| `"0 0 * * *"` ou `"@daily"` | `CronTriggerTimetable` | duração zero, no disparo | 2026-10-29 | 0 |
| `CronTriggerTimetable("0 0 * * *", timezone="UTC", interval=timedelta(days=1))` | o mesmo, com intervalo | 28/10 00:00 a 29/10 00:00 UTC | 2026-10-28 | 3 |
| `CronDataIntervalTimetable("0 0 * * *", timezone="UTC")`, o padrão do Airflow 2 | intervalo clássico | 28/10 00:00 a 29/10 00:00 UTC | 2026-10-28 | 3 |

Das três linhas lidas, duas são do dia 27 em Brasília. Isso é fuso, assunto do capítulo 8.

Se você migra do Airflow 2 Dags que dependem de `data_interval_start` e `data_interval_end`, decida antes do upgrade. O guia oficial dá dois caminhos: ligar `create_cron_data_intervals=True` antes do upgrade, para manter o timetable antigo, ou declarar `interval=` no `CronTriggerTimetable`. Mudar essa configuração depois que já existem execuções no Airflow 3 pula uma execução agendada.

**O equívoco comum**

Achar que a receita oficial já resolve. As boas práticas do Airflow mandam gravar numa partição específica e sugerem `data_interval_start` como partição. No padrão do Airflow 3, essa partição é o dia do disparo, não o dia anterior. E se a tarefa lê a janela do início ao fim, como fizemos no laboratório, lê zero linhas.

Cuidado também com duas páginas da documentação. A de execuções da Dag e o FAQ ainda explicam datas pelo modelo de intervalo do Airflow 2, e a primeira manda disparar com `-e`; na 3.3.2, a opção é `-l/--logical-date`, sem padrão. Para o Airflow 3, use a página de timetables, o guia de upgrade e a referência de configuração. Mesmo esta última pede atenção: diz que, no `CronTriggerTimetable`, a data lógica é o momento do disparo, e isso só vale sem `interval=`.

**Como inspecionar**

No laboratório (capítulo 13, Lab 5), seis Dags iguais, que só mudam a agenda, imprimem as datas no log. Trecho da saída real:

```text
## datas_cron_puro | scheduled__2026-10-29T00:00:00+00:00 | mostrar_datas
DATAS logical_date=2026-10-29T00:00:00+00:00 (Brasilia 28/10 21:00)
DATAS data_interval_start=2026-10-29T00:00:00+00:00 (Brasilia 28/10 21:00)
DATAS data_interval_end=2026-10-29T00:00:00+00:00 (Brasilia 28/10 21:00)
DATAS ds=2026-10-29
## datas_trigger_intervalo | scheduled__2026-10-29T00:00:00+00:00 | mostrar_datas
DATAS logical_date=2026-10-28T00:00:00+00:00 (Brasilia 27/10 21:00)
DATAS data_interval_start=2026-10-28T00:00:00+00:00 (Brasilia 27/10 21:00)
DATAS data_interval_end=2026-10-29T00:00:00+00:00 (Brasilia 28/10 21:00)
DATAS ds=2026-10-28
```

##### 7.2 Disparo manual: a data pedida não é a janela

"E se eu disparar à mão, pedindo o dia 20?"

**O que é**

Data lógica é a data a que uma execução se refere. Nem sempre é o momento em que ela roda. No disparo manual, nem sempre bate com a janela.

**Como funciona no Airflow**

O resultado depende do caminho.

| Caminho | Data lógica | Janela de dados |
|---|---|---|
| CLI sem `-l`, ou API com `"logical_date": null` | vazia | vazia; `{{ ds }}` falha com `UndefinedError` |
| CLI com `-l 2026-10-20T00:00:00+00:00` | a pedida; `ds=2026-10-20` | ancorada no momento do disparo, hoje |
| API REST com data lógica | a pedida | inferida a partir da data lógica, terminando nela |
| Botão Acionar da interface | o instante atual, no fuso do navegador | "Inferido da Data Lógica e do Timetable" ou "Especificar Manualmente" |

Pela interface, o `ds` sai da data em UTC. Um disparo entre 21h e 24h de Brasília recebe o dia seguinte.

**O equívoco comum**

Achar que disparar com `-l` refaz aquele dia. Pela CLI, o pedido de 20/10 numa Dag de cron puro gravou a partição de 29/10, o dia do disparo, porque a tarefa usava `data_interval_start`. Com `interval=`, gravou 28/10. Pela API, muda de novo. No cron puro, gravou a partição pedida, lendo janela vazia. Com janela de um dia, gravou o dia anterior ao pedido.

Se a sua lógica precisa da data pedida, leia `logical_date` explicitamente. Para refazer dias, o caminho coerente é o reprocesso.

##### 7.3 Reprocessar a semana: ensaio, limites e a versão certa

"Corrigi a silver. Como refaço os dias?"

**O que é**

Reprocessamento de datas passadas (backfill) é criar execuções para dias que já passaram. Só faz sentido em Dag com agenda por tempo. Roda pela interface, pela CLI e pela API.

**Como funciona no Airflow**

A primeira escolha é o que fazer com o dia que já tem execução:

| `--reprocess-behavior` | Na interface | Dia que já tem execução |
|---|---|---|
| `none`, o padrão | Missing Runs | pula, qualquer que seja o estado |
| `failed` | Missing and Errored Runs | refaz se falhou |
| `completed` | All Runs | refaz se terminou, com sucesso ou falha |

Em qualquer opção, se a última execução do dia ainda está rodando ou na fila, o reprocesso não cria outra.

No caso da silver corrigida, os dias já rodaram com sucesso. Com `none`, o reprocesso pula todos, inclusive um dia com execução manual criada com `-l`. Você precisa de `completed`.

Os limites têm duas pegadinhas. `--from-date` e `--to-date` sem hora viram 00:00 no fuso padrão da instalação (UTC, se ninguém mudou), qualquer que seja o fuso da Dag. E o fim é inclusivo, mas, no `CronTriggerTimetable`, o filtro olha o momento do disparo, não a data lógica.

Vamos ver na Dag da loja. Ela dispara às 06h de Brasília, 09h em UTC, e carrega o dia anterior ao disparo, com `{{ macros.ds_add(ds, -1) }}`. Primeiro, o ensaio:

```bash
# Dry run: prints the logical dates the backfill would create, writes nothing
airflow backfill create --dag-id loja_ingenua \
  --from-date 2026-10-21 --to-date 2026-10-23 --dry-run
```

Trecho da saída real:

```text
    - from_date = 2026-10-21 00:00:00+00:00
    - to_date = 2026-10-23 00:00:00+00:00
| 2026-10-22 09:00:00+00:00 |                 |                  |
```

Pedimos três dias e veio um. O disparo de 21/10 já tinha uma execução manual, e o `none` pulou. O de 23/10 às 09h UTC passou do fim, 00:00 UTC. O ensaio pegou os dois erros sem gravar nada. Ele rodou na Dag ingênua; a idempotente tem a mesma agenda.

Agora o reprocesso de verdade, na versão que apaga e regrava o dia, com hora explícita no fim:

```bash
# Real backfill: explicit end time, reprocess days that already ran
airflow backfill create --dag-id loja_idempotente \
  --from-date 2026-10-21 --to-date 2026-10-23T23:59:59+00:00 \
  --reprocess-behavior completed
```

Saíram três execuções, com datas lógicas 21, 22 e 23. Cada uma carrega o dia anterior, então a gold refez os dias 20, 21 e 22. Rodamos o mesmo comando duas vezes, e a gold ficou assim nas duas:

```text
    dia     | pedidos | pedidos_pagos | receita_paga
------------+---------+---------------+--------------
 2026-10-20 |       4 |             2 |       430.90
 2026-10-21 |       3 |             2 |       111.90
 2026-10-22 |       3 |             3 |       293.30
```

Na versão ingênua, o segundo reprocesso dobrou os três dias. É o que o capítulo 6 mostrou.

Mais três regras:

- **Execuções simultâneas.** O reprocesso tem `max_active_runs` próprio, aplicado à parte do limite da Dag. No laboratório, com `max_active_runs=1` na Dag, as três execuções começaram juntas, e o reprocesso ficou registrado com limite 10. Passe `--max-active-runs` para poupar a réplica. Que isso alivia a origem é inferência nossa, não medida.
- **Um por vez.** Só existe um reprocesso aberto por Dag. Um segundo comando, logo depois de as execuções terminarem, foi recusado com `AlreadyRunningBackfill` até o Airflow fechar o primeiro.
- **O timetable muda as datas.** De 23 a 25, cron puro e intervalo clássico criaram datas lógicas 23, 24 e 25. Com `interval=` de um dia, saíram 22, 23 e 24. Numa Dag à meia-noite de Brasília com `interval=`, o mesmo pedido processou só os dias 22 e 23, porque os limites são 00:00 UTC e o disparo local é 03:00 UTC.

**O equívoco comum**

Reprocessar sem ensaio, com data sem hora. O comando termina com sucesso, e a semana sai com um dia a menos. E, se a carga não for idempotente, com os dias reprocessados em dobro.

##### 7.4 Catchup, pausa e limpar tarefa

"Se eu pausar a Dag no feriado, os dias voltam sozinhos?"

**O que é**

Catchup é criar sozinho as execuções perdidas desde a data de início. No Airflow 3, vem desligado.

**Como funciona no Airflow**

Os padrões do Airflow 3 mudaram. Sem `schedule`, a Dag só roda à mão. Toda Dag nasce pausada. E o catchup vem desligado.

Com `catchup=True`, despausar dispara as execuções perdidas. Com o padrão, os dias do período pausado são pulados e só voltam por reprocesso explícito. No laboratório, uma Dag nova com `"0 7,13 * * *"`, início em 1º de outubro no fuso de Brasília e catchup desligado, criou ao despausar uma execução só: a mais recente, das 07h de Brasília, 10h em UTC.

Limpar (clear) uma tarefa, pela interface ou por `airflow tasks clear`, devolve o estado a vazio e a faz rodar outra vez. Mas confira qual código roda. Com Dags vindas de um pacote de Dags versionado (Dag bundle), como Git, limpar reexecuta por padrão a versão original, não a correção recém-publicada. O reprocesso usa a mais recente. Pacotes locais, S3 e GCS não versionam e rodam sempre o código mais recente.

**O equívoco comum**

Ligar o catchup para refazer dias. Ele só cria o que falta e não refaz o que já rodou. Para a silver corrigida, o caminho é o reprocesso com `completed`. E limpar a tarefa num pacote Git, sem escolher a versão mais recente, roda o código antigo; se o SQL mora no mesmo repositório, roda o SQL antigo também.

##### 7.5 Antes de refazer a semana

1. Confirme que a carga apaga e regrava o dia.
2. Descubra o timetable e qual dia cada data lógica carrega.
3. Rode o ensaio com `--dry-run` e confira cada data.
4. Ponha hora explícita no `--to-date`.
5. Use `--reprocess-behavior completed` para refazer o que já rodou.
6. Limite as execuções simultâneas.
7. Confira a gold e o registro de carga depois.

Se a entrega ainda é à mão, o raciocínio é o mesmo. O script do laboratório recebe o dia em `--dia`, e você escolhe cada dia de propósito.

**Verificação do código deste capítulo**

- Dag `datas_por_timetable.py` (seis agendas): nível 3. Executada em 2026-10-29, em ambiente descartável, com a imagem `apache/airflow:3.3.2` (Python 3.13), num contêiner `standalone`. Comandos que provaram: `airflow dags unpause`, `airflow dags trigger` com e sem `-l`, disparo pela API REST, botão Acionar da interface e `airflow backfill create` com e sem `--dry-run`, com leitura dos logs das tarefas. Nível 2 da mesma Dag: `ruff check --select AIR,E,F,W,I --preview dags/` e `ruff format --check dags/`, ruff 0.12.12, sem erro.
- Dags `loja_ingenua` e `loja_idempotente` (`pipeline_loja.py`): nível 3. Executadas em 2026-10-29 com a imagem `apache/airflow:3.3.2` (Python 3.13) e Postgres `16.15-alpine`. Os dois comandos de reprocesso acima rodaram com `docker compose --profile airflow exec -T airflow-scheduler` na frente; as saídas são trechos. Nível 2: `ruff check --select E,F,W,I,B,UP --line-length 120` e `ruff format --check --line-length 120`, ruff 0.12.12, sem erro.
- Script `pipeline.py` (degrau à mão, argumento `--dia`): nível 3, executado em 2026-10-29 com Postgres 16.15-alpine; nível 2 com o mesmo ruff 0.12.12.
- Dag `registro_de_carga` (despausar com catchup desligado): nível 3, executada em 2026-10-29 com a imagem apache/airflow:3.3.2.
- Dados de pedidos e visitas: sintéticos.

As datas deste capítulo estão em UTC. O capítulo 8 mostra por que isso importa para uma loja em Brasília.

#### 8. Fuso horário: o dia de quem?

"Por que aparece atendimento à meia-noite se a loja fecha às 22h?"

Ninguém atendeu à meia-noite. O atendimento foi às 21h em Brasília, e o sistema gravou o horário em UTC. O dado não está errado. Está em outro fuso.

Na orquestração, o fuso decide duas coisas: a que horas a carga roda e em que dia cada registro cai. Vamos ver as duas.

##### 8.1 UTC por padrão

"Por que o Airflow não usa o horário de Brasília?"

**O que é**

UTC é o tempo universal coordenado. Em 2026, Brasília fica três horas atrás dele o ano inteiro. O Brasil não tem horário de verão desde 2019, e a imagem do Airflow 3.3.2 calcula -03:00 para `America/Sao_Paulo` em janeiro e em outubro.

**Como funciona no Airflow**

O Airflow guarda datas em UTC, por dentro e no banco de metadados. O fuso padrão, `default_timezone`, vem como `utc`, e a documentação recomenda deixar assim.

**O equívoco comum**

Achar que, operando só no Brasil, dá para guardar tudo no horário de Brasília. A documentação diz que, mesmo num fuso só, é boa prática guardar o dado em UTC no seu banco, por causa das transições de horário de verão. Guarde em UTC e converta para Brasília só na hora de dizer a que dia o registro pertence.

##### 8.2 Agendar: meia-noite de quem?

"Agendei para meia-noite. Por que rodou às 21h?"

**Como funciona no Airflow**

Data sem fuso vale no fuso padrão. Com o padrão em `utc`, um cron `"0 0 * * *"` dispara à meia-noite UTC, que são 21h em Brasília. A carga de uma loja que fecha às 22h roda antes de o dia acabar.

A documentação prefere Dags em UTC; quando a agenda precisa seguir o horário local, ela indica um `start_date` com fuso, criado com `pendulum`. No laboratório, a agenda também leva o fuso escrito no `CronTriggerTimetable`. As mesmas tarefas ganharam Dags com agendas diferentes; as duas últimas abaixo têm janela de dados de um dia.

O bloco é um trecho do `datas_por_timetable.py` do laboratório: mostra quatro das seis Dags do arquivo, em outra ordem. As importações (`pendulum`, `timedelta` de `datetime` e `CronTriggerTimetable` de `airflow.sdk`) e a função `_build`, que monta cada Dag com as mesmas três tarefas, vêm antes delas, no mesmo arquivo. Copiado sozinho, o trecho não roda; o nível 3 declarado no fim do capítulo vale para o arquivo completo.

```python
UTC_START = pendulum.datetime(2026, 10, 19, tz="UTC")
SP_START = pendulum.datetime(2026, 10, 19, tz="America/Sao_Paulo")

datas_cron_puro = _build(
    "datas_cron_puro",
    "0 0 * * *",
    UTC_START,
    "bare cron string, default config",
)
datas_22h_brasilia = _build(
    "datas_22h_brasilia",
    CronTriggerTimetable("0 22 * * *", timezone="America/Sao_Paulo"),
    SP_START,
    "store closing time in Brasilia, no interval",
)
datas_trigger_intervalo = _build(
    "datas_trigger_intervalo",
    CronTriggerTimetable("0 0 * * *", timezone="UTC", interval=timedelta(days=1)),
    UTC_START,
    "CronTriggerTimetable with interval of one day",
)
datas_dia_brasilia = _build(
    "datas_dia_brasilia",
    CronTriggerTimetable(
        "0 0 * * *", timezone="America/Sao_Paulo", interval=timedelta(days=1)
    ),
    SP_START,
    "local calendar day in Brasilia, interval of one day",
)
```

**O equívoco comum**

Achar que o problema é só do Airflow. O cron do sistema operacional também tem fuso. O capítulo 4 já mostrou o relógio do contêiner do cron em UTC: no laboratório, ele marcava 16:38 quando eram 13:38 em Brasília. No cronie, a variável `CRON_TZ` define o fuso da tabela. O pacote `cron` do Debian roda num fuso só e não aceita fuso por usuário.

##### 8.3 Gravar: o dia de quem?

"Em que dia esse atendimento entra no relatório?"

**Como funciona na prática**

Agendar no fuso certo não resolve o dado. O contexto e os templates entregam datas em UTC, mesmo com a agenda em `America/Sao_Paulo`. A documentação diz que o Airflow não converte essas datas para o horário local: cabe à Dag calcular o dia carregado.

O caso que mais engana é o `ds`. Ele é a data lógica no formato `AAAA-MM-DD`, tirada do valor em UTC. Uma Dag agendada às 22h de Brasília do dia 28, sem `interval`, recebe `ds=2026-10-29`. Quem grava em `dt={{ ds }}` manda a carga do dia 28 para a partição do dia 29.

**O caso da meia-noite, em Python**

Vamos refazer o caso com seis atendimentos sintéticos gravados em UTC:

```python
# Synthetic store visits stored in UTC. The store closes at 22:00 Brasilia time.
VISITAS_UTC = [
    "2026-10-27T12:15:00+00:00",  # 27/10 09:15 Brasilia
    "2026-10-27T17:40:00+00:00",  # 27/10 14:40 Brasilia
    "2026-10-28T00:00:00+00:00",  # 27/10 21:00 Brasilia, looks like midnight in UTC
    "2026-10-28T00:45:00+00:00",  # 27/10 21:45 Brasilia
    "2026-10-28T13:05:00+00:00",  # 28/10 10:05 Brasilia
    "2026-10-29T00:30:00+00:00",  # 28/10 21:30 Brasilia
]
```

Saída real, em trechos, das execuções agendadas:

```text
## datas_cron_puro | scheduled__2026-10-29T00:00:00+00:00 | mostrar_datas
DATAS logical_date=2026-10-29T00:00:00+00:00 (Brasilia 28/10 21:00)
## datas_22h_brasilia | scheduled__2026-10-29T01:00:00+00:00 | template_ds
TEMPLATE ds=2026-10-29 data_interval_start=2026-10-29 01:00:00+00:00
## datas_trigger_intervalo | scheduled__2026-10-29T00:00:00+00:00 | receita_particao
RECEITA janela=[2026-10-28T00:00:00+00:00, 2026-10-29T00:00:00+00:00)
RECEITA particao_gravada=dt=2026-10-28
RECEITA linhas_lidas=3
RECEITA linha utc=2026-10-28T00:00:00+00:00 brasilia=27/10 21:00
RECEITA linha utc=2026-10-28T00:45:00+00:00 brasilia=27/10 21:45
RECEITA linha utc=2026-10-28T13:05:00+00:00 brasilia=28/10 10:05
## datas_dia_brasilia | scheduled__2026-10-29T03:00:00+00:00 | receita_particao
RECEITA janela=[2026-10-28T03:00:00+00:00, 2026-10-29T03:00:00+00:00)
RECEITA particao_gravada=dt=2026-10-28
RECEITA linhas_lidas=2
RECEITA linha utc=2026-10-28T13:05:00+00:00 brasilia=28/10 10:05
RECEITA linha utc=2026-10-29T00:30:00+00:00 brasilia=28/10 21:30
```

Leia de cima para baixo. O cron sem fuso disparou às 21h de Brasília. A Dag das 22h recebeu o `ds` do dia seguinte. A janela em UTC gravou no dia 28 dois atendimentos do dia 27 e perdeu o das 21h30 do próprio dia 28. A janela em Brasília leu exatamente o dia local.

Nas duas janelas, a partição saiu `dt=2026-10-28`. Na de Brasília, por coincidência: 03:00 UTC ainda é dia 28. Não confie nisso. Converta o início da janela para o horário de Brasília antes de montar o nome da partição, como a saída acima já mostra ao lado de cada horário em UTC.

**O mesmo deslocamento em SQL**

No laboratório, o ERP sintético guarda o horário local, sem fuso. No Postgres, `AT TIME ZONE 'America/Sao_Paulo'` sobre um horário sem fuso lê o valor como horário daquele fuso e devolve um horário com fuso. A silver guarda as duas coisas: o instante e o dia local. É o `silver_pedidos.sql` da seção 3.2, sem mudança: `criado_em AT TIME ZONE 'America/Sao_Paulo'` vai para `criado_em_utc`, e `criado_em::date`, o dia do horário local, vai para `dia_local`.

Saída real, linha do pedido 104, na bronze e depois na silver, lida numa sessão em UTC:

```text
 id  |   cliente    | valor  | valor_texto |  status   |      criado_em      | _dia_referencia
 104 | Cliente D    | 310.90 | 310,90      | pago      | 2026-10-20 21:30:00 | 2026-10-20

 id  |    cliente    | valor  |    status    |     criado_em_utc      | dia_local
 104 | Cliente D     | 310.90 | pago         | 2026-10-21 00:30:00+00 | 2026-10-20
```

O pedido das 21h30 do dia 20 vira 00:30 UTC do dia 21. Agrupar pela data UTC jogaria esse pedido para o dia seguinte. A gold soma o dia pelo `dia_local`, e o pedido conta no dia 20. Saída real da gold na mesma execução:

```text
    dia     | pedidos | pedidos_pagos | receita_paga
 2026-10-20 |       4 |             2 |       430.90
```

A receita paga de 430,90 inclui os 310,90 do pedido 104. É a frase do capítulo 3 em ação: o Airflow não converte o horário do dado; quem converte o pedido para o dia local é o SQL da silver.

**O equívoco comum**

Achar que o servidor no Brasil resolve. Com o padrão em `utc`, data sem fuso é lida como UTC, onde quer que a máquina esteja. Quem cuida do dia local é a sua Dag e o seu SQL.

##### 8.4 A tela também tem fuso

"A interface mostra 21:00. Rodou fora de hora?"

Talvez não. Na 3.3.2, a interface mostra os horários no fuso do navegador por padrão, e um seletor oferece UTC, o fuso detectado e a lista completa. No laboratório, a mesma execução apareceu com 29/10 no identificador, que é UTC, e 28/10 21:00 na coluna Executar Depois.

**O equívoco comum**

Confiar na página oficial de fuso. Em dois trechos, ela diz que a interface mostra UTC; o código da 3.3.2 usa o fuso do navegador. Antes de concluir que a carga rodou fora de hora, confira o fuso escolhido no seletor.

**Como inspecionar**

Rode no ambiente do Airflow:

```bash
airflow config get-value core default_timezone
```

Saída no laboratório: `utc`. Depois, faça o teste da linha conhecida. Escolha um registro cujo horário você sabe, como o atendimento das 21h, e confira em que dia ele caiu na silver e na gold.

**Para levar**

Guarde em UTC. Agende com o fuso escrito. Calcule o dia local na Dag ou no SQL, e não confie no `ds` para isso.

**Verificação do código deste capítulo**

- Dag `datas_por_timetable.py` (agendas e atendimentos sintéticos): nível 3. Executada em 2026-10-29, em ambiente descartável, com a imagem `apache/airflow:3.3.2` (Python 3.13), num contêiner `standalone`; a apostila fixa `apache/airflow:3.3.2-python3.13`, com o mesmo Python. Comandos que provaram: `airflow dags unpause` em cada Dag, com `catchup=False`, que cria a execução agendada mais recente; leitura dos logs das tarefas com o script `extrair_logs.py` do laboratório; e `airflow config get-value core default_timezone`, que devolveu `utc`.
- Mesma Dag no nível 2: `ruff check --select AIR,E,F,W,I --preview dags/` e `ruff format --check dags/` com ruff 0.12.12, sem erro, em 2026-10-29.
- SQL da silver com `AT TIME ZONE`: nível 3. Executado em 2026-10-29 com Postgres `16.15-alpine`. Comandos que provaram: `python scripts/pipeline.py --dia 2026-10-20`, a consulta à `silver.pedidos` depois de `SET TimeZone = 'UTC'` e a consulta à `gold.vendas_por_dia`.
- Fuso do contêiner do cron: nível 3, `date` dentro do contêiner do laboratório em 2026-10-29. O laboratório usou o `crond` do busybox; `CRON_TZ` e o comportamento do cron do Debian ficam no nível 1, só documentação.

Com a hora e o dia no lugar, falta saber quando a carga deu errado. É o capítulo 9.

#### 9. Saber que falhou: registro de carga, alerta e falha silenciosa

"Como eu sei se a carga falhou?"

Essa pergunta veio do gerente de TI que montava a primeira arquitetura de dados. Na sessão, saiu uma ideia: registrar cada carga e alertar quando a contagem de linhas repete a do ciclo anterior.

Uma carga falha de dois jeitos. Quebrando, ou terminando verde.

##### 9.1 Duas formas de falhar

"Se a tarefa ficou verde, deu certo?"

**O que é**

Falha barulhenta é a tarefa que quebra: o estado vira falha, e alguém pode ser avisado. Falha silenciosa é a carga que termina com sucesso e não traz dado, ou traz dado errado.

**Como funciona na prática**

Num teste feito para esta apostila, rodamos o mesmo SQL pelo cron e pelo Airflow. O cron não faz parte do laboratório da mentoria; aqui ele aparece só como resultado observado.

Com o login da réplica cortado, o cron se comportou como o capítulo 4 contou: o erro ficou só num arquivo de log dentro do contêiner, e o `docker compose logs cron` voltou vazio. Ninguém foi avisado, porque não havia alerta configurado.

Num dia sem dado novo, todos os passos do cron disseram `ok`, com `bronze=0`. A execução agendada do Airflow terminou em sucesso, com zero linhas no bronze.

**O equívoco comum**

Achar que verde quer dizer dado certo. Verde quer dizer que o código não lançou erro. Sem checagem explícita, o orquestrador não sabe que zero linhas é problema.

##### 9.2 Avisar quando quebra: callback e notifier

"Quando a tarefa quebra, quem me avisa?"

**O que é**

No Airflow, o aviso vem de callbacks, funções chamadas quando o estado muda. São cinco: `on_success_callback`, `on_failure_callback`, `on_retry_callback`, `on_execute_callback` e `on_skipped_callback`. No lugar da função, cabe um notifier, um notificador pronto.

O alerta de prazo (Deadline Alerts) chama um callback quando a execução da Dag passa do tempo definido. É novo na 3.1, a documentação pede que seja tratado como experimental, e substitui o SLA, que saiu no Airflow 3. Na mentoria, recomendamos começar por callback ou notifier.

**O equívoco comum**

Testar o alerta marcando a tarefa como falha na interface. Estado mudado pela interface ou pela linha de comando não executa callback. O teste fica mudo e não prova nada.

E erro dentro do callback vai para o log do Dag processor, que por padrão não aparece na interface. Callback quebrado é alerta mudo. No laboratório, o `print` do callback apareceu no log da própria tarefa, logo depois da exceção; o callback que quebra não foi testado.

##### 9.3 O registro de carga

"Como sei o que rodou ontem, e quantas linhas trouxe?"

**O que é**

Registro de carga é uma tabela com cada carga: quando rodou, se foi agendada ou manual, quantas linhas.

**Como funciona na prática**

Dá para começar à mão, com um `INSERT` depois de cada carga. Quando a entrega à diretoria virar recorrente, uma tarefa grava a linha sozinha. A tabela do laboratório:

```sql
CREATE TABLE IF NOT EXISTS controle_carga (
    id             bigserial PRIMARY KEY,
    run_id         text NOT NULL,
    tipo_execucao  text NOT NULL,
    linhas         integer NOT NULL,
    registrado_em  timestamptz NOT NULL DEFAULT now()
);
```

A tarefa que grava, trecho da Dag `registro_de_carga`:

```python
@task
def registrar_carga() -> int:
    contexto = get_current_context()
    tipo = contexto["dag_run"].run_type.value
    hook = PostgresHook(postgres_conn_id=CONN_ID)
    linhas = hook.get_first("SELECT count(*) FROM pedidos_tratados")[0]
    hook.run(
        "INSERT INTO controle_carga (run_id, tipo_execucao, linhas) "
        "VALUES (%s, %s, %s)",
        parameters=(contexto["run_id"], tipo, linhas),
    )
    print(f"Carga registrada: {linhas} linhas, tipo {tipo}")
    return linhas
```

**O equívoco comum**

Gravar o tipo com `str()`. O `run_type` é uma enumeração: `str()` grava `DagRunType.MANUAL`, e `.value` grava `manual`. A primeira versão do laboratório saiu com `DagRunType.SCHEDULED` na tabela, e todo filtro depois teria de conhecer esse texto.

##### 9.4 O alerta que pega a falha verde

"E se a carga rodar e não trouxer nada novo?"

**O que é**

Uma checagem que compara a contagem com a da carga anterior. Se repetiu, a origem pode não ter sido atualizada.

**Como funciona na prática**

Trechos da mesma Dag, sem a indentação da função que a define:

```python
def alertar(context) -> None:
    # Stand-in for a real channel (email, chat); prints so the lab needs no credentials.
    ti = context["task_instance"]
    print(f"ALERTA: a task {ti.task_id} falhou na execução {context['run_id']}")


@task(retries=0, on_failure_callback=alertar)
def checar_repeticao(linhas_agora: int) -> None:
    hook = PostgresHook(postgres_conn_id=CONN_ID)
    anterior = hook.get_first(
        "SELECT linhas FROM controle_carga ORDER BY id DESC LIMIT 1 OFFSET 1"
    )
    if anterior is None:
        print("Primeira carga registrada, nada para comparar.")
        return
    if anterior[0] == linhas_agora:
        raise ValueError(
            f"A contagem repetiu a carga anterior ({linhas_agora} linhas). "
            "A origem pode não ter sido atualizada."
        )
    print(f"Contagem mudou: {anterior[0]} para {linhas_agora} linhas.")

linhas = registrar_carga()
criar_tabelas >> carregar_pedidos_tratados >> linhas
checar_repeticao(linhas)
```

A checagem quebra de propósito, e a falha chama o callback. Ela roda sem nova tentativa, porque repetir a comparação não atualiza a origem.

As três cargas do laboratório:

| Carga | Tipo | Linhas | Resultado |
|---|---|---|---|
| 1 | agendada | 5 | sucesso, primeira carga |
| 2 | manual, depois de dois pedidos novos | 7 | sucesso, a contagem mudou de 5 para 7 |
| 3 | manual, sem mudança na origem | 7 | falha em `checar_repeticao`, `ALERTA` no log |

Log da terceira carga, sem o horário de cada linha:

```text
error Task failed with exception
    ValueError A contagem repetiu a carga anterior (7 linhas). A origem pode não ter sido atualizada.
info ALERTA: a task checar_repeticao falhou na execução manual__2026-10-29T15:37:56.280786+00:00
```

Aqui o alerta só escreve no log, para rodar sem credencial. Nenhum canal real foi testado. No seu ambiente, troque o `print` por um canal que alguém lê.

Contagem repetida nem sempre é erro. Num dia sem venda, ela repete de verdade. Por isso o alerta chama uma pessoa, e a pessoa decide.

**O equívoco comum**

Achar que a Dag roda na ordem que você imaginou. Ela roda na ordem que você declarou. Na primeira versão do laboratório, a contagem não dependia da carga. Ela começou junto com a criação das tabelas e falhou com `UndefinedTable`. A Dag tinha uma nova tentativa configurada (no Airflow 3 ela vem desligada), e essa nova tentativa passou e escondeu o erro de ordem. Na carga seguinte, contou antes de carregar, registrou 5 em vez de 7 e disparou um alerta falso.

##### 9.5 Checagens prontas e a tarefa vigia

"Preciso escrever toda checagem à mão?"

**O que é**

Não. As boas práticas do Airflow, na seção de autochecagens (Self-Checks), mandam pôr checagens dentro da própria Dag. O provider common-sql traz `SQLColumnCheckOperator` e `SQLTableCheckOperator`, para coluna e tabela. Traz também `SQLValueCheckOperator`, que compara uma consulta com um valor esperado, e `SQLThresholdCheckOperator`, que confere mínimo e máximo, cada um número ou outra consulta SQL.

Nível 1: a página do provider está na 2.4.0, a imagem do laboratório traz a 2.1.1, e nenhum desses operadores rodou nele.

**O equívoco comum**

Confiar numa tarefa final que roda sempre. O estado da execução vem das tarefas folha, as que não têm nada depois. Uma folha com regra de disparo (trigger rule) `all_done` roda de qualquer jeito e, se passa, deixa a execução verde com falha no meio. A correção da documentação é a tarefa vigia (watcher): uma tarefa com `TriggerRule.ONE_FAILED`, a jusante de todas as outras.

##### 9.6 Quem vigia o orquestrador

"E se o próprio Airflow parar?"

**O que é**

O código HTTP de `/api/v2/monitor/health` não prova saúde. Ele responde 200 mesmo com um componente doente. A saúde está no campo `status` de cada componente. O scheduler vira `unhealthy` depois de 30 segundos sem sinal de vida (heartbeat), o padrão de `scheduler_health_check_threshold`.

O `/api/v2/version` também não serve de prova. No compose oficial, ele respondeu 200 sem token, enquanto `/api/v2/dags` respondeu 401: a resposta não mostra que a API autenticada está de pé. O próprio compose oficial checa o servidor de API por `/api/v2/monitor/health`.

**O equívoco comum**

Confiar num alerta que nunca chegou a ninguém. No postmortem público da queda de 31 de janeiro de 2017, o GitLab conta que o backup diário com `pg_dump` 9.2 falhava contra o PostgreSQL 9.6. Os e-mails de erro do cron eram rejeitados pelo destino, por falta de DMARC. Ninguém soube da falha até precisar restaurar o backup. Entre as ações listadas, estão monitorar o backup e testar a restauração de forma automática.

A lição, na leitura da mentoria: alerta só vale se comprovadamente chega. Provoque uma falha real, executada pelo Airflow, e confira se a mensagem chegou.

**Como inspecionar**

Você roda o registro de carga e o alerta deste capítulo no Lab 3. Para ver o estado de cada tarefa e o registro:

```bash
docker compose exec airflow-scheduler airflow tasks states-for-dag-run registro_de_carga <run_id>
docker compose exec postgres psql -U loja -d loja -c \
  "SELECT id, run_id, tipo_execucao, linhas FROM controle_carga ORDER BY id;"
```

Saída observada (o `run_id` muda a cada execução):

```text
 id |                  run_id                  | tipo_execucao | linhas
----+------------------------------------------+---------------+--------
  1 | scheduled__2026-10-29T10:00:00+00:00     | scheduled     |      5
  2 | manual__2026-10-29T15:37:31.582613+00:00 | manual        |      7
  3 | manual__2026-10-29T15:37:56.280786+00:00 | manual        |      7
(3 rows)
```

**Verificação do código deste capítulo**

- Dag `registro_de_carga` e tabela `controle_carga`: nível 3. Executadas em 2026-10-29, em ambiente descartável, com a imagem `apache/airflow:3.3.2-python3.13` (mesmo digest de `apache/airflow:3.3.2`; Python 3.13.15, provider common-sql 2.1.1), LocalExecutor e Postgres `16.15-alpine`. Comandos que provaram: `airflow dags unpause registro_de_carga`, dois `airflow dags trigger registro_de_carga`, `airflow tasks states-for-dag-run registro_de_carga <run_id>` e a consulta ao `controle_carga` acima. Os comandos de "Como inspecionar" estão no nível 3.
- A mesma Dag no nível 2: `ruff check --select AIR,E,F,W --preview` com ruff 0.12.12, sem erro, em 2026-10-29.
- Operadores de checagem do common-sql e tarefa vigia: nível 1, só documentação.

O registro de carga diz o que aconteceu na sua ponta. O capítulo 10 volta à origem: ler sem travar e guardar o que ela apaga.

#### 10. Proteger a origem e guardar o que some

Dois cuidados vêm antes de qualquer Dag. O primeiro é ler a origem sem travá-la. O segundo é perceber que alguns dados só existem hoje. Se ninguém guardar, amanhã sumiram.

##### 10.1 Ler sem travar: a réplica só leitura

"O ERP trava quando eu consulto em produção. Por onde começo?"

**O que é**

Réplica só leitura é uma cópia do banco de produção que aceita consulta e não aceita escrita. No PostgreSQL, a réplica em espera ativa (hot standby) é estritamente só leitura: nem tabela temporária se grava nela.

**Como funciona na prática**

No laboratório, a réplica é simulada por um papel de leitura no mesmo servidor. O armazém é o banco que guarda as camadas bronze, silver e gold, e ele lê esse papel com `postgres_fdw`. O trecho abaixo cria o papel.

```sql
-- Excerpt from the lab init script: the superuser creates the role,
-- the owner of the erp database runs the grants.
CREATE ROLE replica_leitura LOGIN PASSWORD :'replica_pw';
ALTER ROLE replica_leitura SET default_transaction_read_only = on;
GRANT CONNECT ON DATABASE erp TO replica_leitura;
GRANT USAGE ON SCHEMA public TO replica_leitura;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO replica_leitura;
```

Nível 3: trecho do script de inicialização do laboratório, executado em ambiente descartável em 2026-10-29, PostgreSQL 16.15; `:'replica_pw'` é variável passada ao psql com `-v`.

Vamos ver qual linha protege de verdade. Um UPDATE comum falha porque a transação é só leitura. Abra a transação como leitura e escrita, e o padrão cai. Quem barra a escrita é a permissão:

```text
$ docker compose exec -T postgres psql -U replica_leitura -h localhost -d erp -c "BEGIN READ WRITE; UPDATE pedidos SET valor = 0 WHERE id = 101;"
BEGIN
ERROR:  permission denied for table pedidos
```

Nível 3: executado em ambiente descartável em 2026-10-29, PostgreSQL 16.15 (imagem `postgres:16.15-alpine`), com o comando acima.

Um detalhe do laboratório: o `postgres_fdw` chega ao banco remoto por um servidor estrangeiro, o objeto que guarda os dados de conexão desse banco. Aqui, ele aponta para o nome do serviço, não para `127.0.0.1`. Quando quem conecta não é superusuário, o `postgres_fdw` exige que o servidor remoto peça senha. A imagem oficial deixa `127.0.0.1` entrar sem pedir senha (regra `trust`), e a conexão falha; pelo nome do serviço, a regra pede senha.

Mesmo com réplica de verdade, dê ao usuário da carga só SELECT.

**E no SQL Server?**

O laboratório só tem Postgres; o SQL Server não foi testado aqui. A edição que tem réplica legível ficou no capítulo 2: a Enterprise, não a Standard. Um detalhe a mais da documentação da Microsoft: a réplica legível do Always On não aceita gravação nos bancos secundários, mas aceita em outros bancos da mesma instância.

**O equívoco comum**

Achar que `default_transaction_read_only` protege. Ele é um padrão, e padrão se contorna. A barreira é a permissão.

##### 10.2 Não sufocar a origem

"A réplica aguenta qualquer coisa que eu rodar?"

**O que é**

Pool é o limite de tarefas simultâneas contra um mesmo sistema.

**Como funciona na prática**

Sem ajuste, o Airflow deixa até 16 execuções da mesma Dag rodarem juntas, e o pool padrão tem 128 vagas. Para uma origem frágil, use um pool com poucas vagas e `max_active_runs` baixo na Dag. A Dag da loja, no laboratório, roda com `max_active_runs=1`.

O reprocessamento de datas passadas também pesa. Cada dia vira uma execução, e cada execução lê a origem. Ensaie antes com `--dry-run`, que imprime as datas consideradas. Depois limite com `--max-active-runs`. O limite da Dag não vale para o backfill, como a seção 7.3 mostrou: a Dag da loja, com `max_active_runs=1`, rodou três dias do backfill ao mesmo tempo, porque o backfill guardou o próprio limite, 10.

Nível 3: executado em ambiente descartável em 2026-10-29, Airflow 3.3.2 (imagem `apache/airflow:3.3.2`, Python 3.13.15), com `airflow backfill create --dag-id loja_ingenua --from-date 2026-10-21 --to-date 2026-10-23T23:59:59+00:00 --reprocess-behavior completed`. As três execuções começaram com menos de 2 milissegundos de diferença, e o registro do backfill no banco de metadados do Airflow mostrou `max_active_runs` 10.

A hora cheia é outro risco. Quase todo mundo agenda à meia-noite ou na hora redonda, e os picos se somam na plataforma e na origem. A Shopify relata ter espalhado os horários de forma determinística, a partir de um hash do nome da Dag. O livro de SRE do Google descreve o mesmo problema.

**O equívoco comum**

Pensar que a réplica é infinita. Ela protege a produção e ainda sente cada consulta que você manda.

##### 10.3 O dado que some: a foto agendada

"O sistema troca o preço toda noite. Como eu sei o preço de ontem?"

**O que é**

Quando a origem troca um valor sem guardar o anterior, o histórico só existe se alguém capturar o valor antes da troca. Há dois caminhos: uma foto agendada ou a captura de mudanças (CDC).

**Como funciona na prática**

Se a escolha for a foto, o papel da orquestração é fazê-la rodar todo dia, no horário e no fuso certos, com nova tentativa e alerta se falhar. O valor sobrescrito entre duas fotos não se recupera depois.

O laboratório não tem a Dag da foto, mas o cabeçalho da Dag da loja, que você viu na seção 6.4, mostra três dessas escolhas: o horário em `schedule="0 6 * * *"`, o fuso na `start_date` em `America/Sao_Paulo` e a nova tentativa em `default_args`. O alerta não está nesse cabeçalho; o capítulo 9 mostra como ligar. A execução das 6h de Brasília apareceu com a data `2026-10-29T09:00:00+00:00`, em UTC, como o capítulo 8 explica. Nível 3: executado em ambiente descartável em 2026-10-29, Airflow 3.3.2, com `airflow dags list-import-errors` sem erro e execuções em sucesso.

Nas camadas bronze, silver e gold, prática recomendada e não obrigatória, a foto é dado cru e entra antes de qualquer tratamento.

Se você ainda roda quase tudo à mão, tudo bem. A foto é forte candidata a ser o primeiro passo agendado, porque o dia em que ela falha não volta.

**O equívoco comum**

Achar que dá para buscar depois. Ninguém volta no tempo para fotografar o preço de ontem.

##### 10.4 O que é de Orquestração e o que é de Modelagem

"Guardar as versões do preço é trabalho do Airflow?"

| Pergunta | De quem é |
|---|---|
| A que horas a foto roda, em que fuso, com nova tentativa, alerta e registro de carga | Orquestração |
| Como guardar e consultar as versões, com colunas de vigência | Modelagem e transformação |
| Se a foto diária resolve ou se o caso pede CDC | Negócio, com o time |

A técnica se chama dimensão de mudança lenta (slowly changing dimension, SCD). O tipo 1 sobrescreve o valor e perde o histórico. O tipo 2 acrescenta uma linha nova, com início e fim de vigência e um indicador da linha atual.

O snapshot do dbt implementa o tipo 2 sobre tabela que muda, com as colunas `dbt_valid_from` e `dbt_valid_to`. A documentação do dbt chama o snapshot de captura de mudanças em lote: ele compara a tabela a cada execução e não lê o log do banco, como faz o CDC do glossário. Por isso continua sendo uma foto, e o que muda entre duas fotos se perde. Ele precisa rodar em agenda, em geral entre uma vez por hora e uma vez por dia, com a ressalva de que cada caso pode variar.

Duas notas valem desde já. Na estratégia `check`, sem `updated_at` configurado, o início de vigência é o horário da execução: a hora da foto vira o início de vigência, e não o momento em que o preço mudou na origem. E snapshot não se reconstrói; a documentação sugere um schema separado para ele.

O como fica para o conceito de Modelagem e transformação. A lição de orquestração é esta: a foto que não rodou não volta.

Réplica, foto no horário e alerta custam máquina e gente. O capítulo 11 põe número nisso.

#### 11. Onde rodar e quanto custa: a decisão do gestor

O gerente de TI do capítulo 1 começou à mão, e fez bem. Agora o número vai para a
diretoria todo dia, e a pergunta mudou: "se for Airflow, quanto custa por mês, e quem cuida?".
Vamos responder em três contas: fatura, horas de gente e risco de ciclo de vida.

##### 11.1 Três formas de rodar

**O que é**

Onde rodar é decidir quem cuida da máquina, do banco de metadados e das atualizações: o seu
time, um fornecedor, ou um serviço que só cobra quando a tarefa roda.

**Como funciona na prática**

A documentação do Airflow lista o que fica com você em cada forma.

1. **Máquina própria.** Com a imagem Docker, o seu time monta a instalação, cuida do banco de
   metadados e do schema, monitora e dimensiona memória e CPU. O mínimo recomendado é 4 GB de
   memória; o guia do Docker Compose diz que o ideal é 8 GB.
2. **Serviço gerenciado.** O fornecedor cuida da máquina e do banco de metadados; o fluxo e a
   escolha da versão continuam com você (veja 11.3). A documentação descreve o público: quem
   prefere o Airflow gerenciado e aceita pagar por isso.
3. **Sem servidor (serverless).** O MWAA Serverless, da AWS, cobra pelo tempo de tarefa. Em
   troca, o fluxo é escrito em YAML com operadores da AWS, sem a interface do Airflow. Para
   operador próprio em Python, a AWS indica o ambiente provisionado.

**O equívoco comum**

"Máquina própria sai mais barato." Na fatura, sai mais barato que o gerenciado provisionado; o
sem servidor pode sair ainda mais barato quando o fluxo é curto e raro. A conta do gestor é
fatura mais horas de gente, e o gerenciado troca uma pela outra.

Cuidado também com o atalho. O Docker Compose oficial é para aprender e não dá garantia de
segurança de produção; para produção, a recomendação é Kubernetes com o pacote oficial (Helm
chart). SQLite nunca vai para produção. Num servidor Windows, o Airflow roda só por WSL2 ou
contêiner Linux, e produção só é suportada em Linux.

##### 11.2 A tabela com número

"Me dá um número para a reunião." Aqui está, com as três formas no mesmo provedor. Preço de
tabela da AWS, em dólar, sem imposto nem desconto, consultado em 2026-10-29, num mês de 744
horas, e só o preço por hora do ambiente; outros itens da fatura não entram.

| Forma | Exemplo na AWS | Preço de tabela do ambiente no mês (744 h) | O que fica com o seu time | Limite que pesa |
|---|---|---|---|---|
| Máquina própria | 8 GB e 2 vCPU no Lightsail | cerca de US$ 44 | instalação, banco, atualização, recuperação, monitoramento | o Compose de aprender não serve para produção |
| Gerenciado | MWAA na menor classe (`mw1.micro`) | na casa de US$ 200 a US$ 400, conforme a região | o fluxo e a escolha de versão | até 25 Dags e 3 tarefas ao mesmo tempo, sem autoescala |
| Sem servidor | MWAA Serverless | na casa de US$ 0,08 a US$ 0,10 por hora de tarefa | o fluxo em YAML | sem interface; operador próprio pede o provisionado |

No gerenciado, a ponta de baixo é a Virgínia do Norte, a de cima é São Paulo. Na fatura, a
máquina própria custa cerca de cinco a oito vezes menos.

A coluna de gente não tem preço de tabela. Peça ao time a estimativa em horas por mês para
instalar, atualizar e recuperar a máquina. Se essas horas custam mais que a diferença na
fatura, o gerenciado sai mais barato.

Na geração 3, o Google cobra o gerenciado dele por capacidade: US$ 0,06 por DCU-hora em
us-central1. A DCU (Data Compute Unit) é uma unidade abstrata de medida dos recursos de
computação alocados ao ambiente. O total depende do tamanho do ambiente. Em qualquer provedor, confira
a página de preço no dia da apresentação.

**O equívoco comum**

"Sem servidor é sempre o mais barato." Ele cobra por uso, o que favorece fluxo curto e raro. Em
troca, você perde a interface. Se o time precisa dela para ver falha e histórico, a resposta é o
gerenciado provisionado ou a máquina própria.

##### 11.3 Ciclo de vida: a versão que você compra

**O que é**

Ciclo de vida é até quando uma versão recebe correção. O gestor pergunta: "se pago gerenciado,
a versão é problema dele?". Em parte.

**Como funciona na prática**

<!-- reconferir este trecho, com data, na 3.4.0 antes de publicar -->
- **Projeto Apache:** a estável é a 3.3.2, de 2026-09-17. A 3.4.0 está em versão candidata,
  prevista para 2026-11-02. A linha 3 está em manutenção, sem data de fim. A linha 2 está em fim de vida desde 2026-04-22, sem correção nem suporte.
- **MWAA:** vai até a 3.3.1 e ainda oferece a 2.11.2, que chegou em julho de 2026, depois do fim
  de vida da linha 2. Só troca a versão menor, então sair do 2 para o 3 exige ambiente novo. Cada
  versão tem ao menos 12 meses de suporte, com aviso de 180 dias.
- **Google:** em 2026-04-15, anunciou que o Cloud Composer está se tornando o Managed Service for
  Apache Airflow. A imagem
  mais nova traz a 3.3.1; a padrão ainda é a 2.11.1.
- **Microsoft:** o Airflow do Azure Data Factory não cria instância nova desde 2026-01-01. O
  sucessor, no Fabric, suporta só a 2.10.5, sem rede privada.
- **Astronomer:** mantém a versão do Airflow 3.3 até julho de 2028, e a do 2.11 até abril de 2027.

**O equívoco comum**

"Gerenciado está sempre na versão nova." A padrão pode ser da linha que o projeto já encerrou, e
o produto pode mudar de nome ou parar de aceitar instância nova. Pergunte ao fornecedor: qual
versão, e até quando.

##### 11.4 O que o gerente leva à diretoria

Quando a entrega vira recorrente, o gerente leva
três caminhos: máquina própria por cerca de US$ 44 por mês, mais as horas de quem mantém;
gerenciado menor da AWS na casa de US$ 200 a US$ 400, com menos horas de gente; sem servidor, se
o fluxo couber nos operadores da AWS. A decisão não é a ferramenta. É quem fica com a máquina, a
versão e o alerta.

**Quadro: perguntas para o seu time**

1. Se a carga de ontem rodar de novo agora, o resultado muda?
2. Quem recebe o aviso quando falha, e por qual canal?
3. Como reprocessamos a semana passada, e quanto tempo leva?
4. Onde fica o registro de cada carga: quando rodou, se foi agendada ou manual, quantas linhas?
5. Em que fuso está o horário que combinamos com a diretoria?
6. Temos um ambiente para testar antes de produção, e a Dag tem teste?
7. Qual a versão da ferramenta, e até quando ela tem suporte?
8. Se não for gerenciado, quem mantém a máquina, o banco de metadados e as atualizações?
9. O tratamento roda no banco, ou os dados passam por dentro do orquestrador?

Decidido onde roda, vamos ao código. O capítulo 12 leva o script à mão para uma Dag, sem mudar o SQL.

#### 12. Do script à Dag: o mesmo fluxo, muda quem roda

Você já roda a carga da loja à mão. Funciona, e é um bom começo. Quando a entrega para a
diretoria virar diária, alguém vai ter de rodar o comando todo dia, no horário, e lembrar do que
falhou. Este capítulo troca quem roda. O SQL não muda.

##### 12.1 O mesmo SQL, outro executor

"Vou ter de reescrever o tratamento para o Airflow?" Não.

**O que é**

A Dag é a definição do fluxo: quais passos existem e em que ordem rodam. O tratamento continua
nos arquivos SQL, executados pelo banco. O Python da Dag só encadeia e entrega cada arquivo ao
banco.

**Como funciona na prática**

À mão, no laboratório, você roda um comando por dia; o contêiner `runner` recebe a variável
`DW_URL`, que aponta para o armazém:

```text
$ docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-21
2026-10-29T13:37:09-03:00 dia=2026-10-21 modo=idempotente executor=manual
  bronze_pedidos.sql: ok
  silver_pedidos.sql: ok
  gold_vendas_por_dia.sql: ok
  registrar_carga.sql: ok
  resultado: bronze=3 silver=3 receita_paga=111.90
```

*Saída do laboratório, sem as linhas de contêiner do Compose.*

O script executa quatro arquivos da pasta `dags/sql/` numa transação só. O arquivo
`dags/pipeline_loja.py` lê os mesmos arquivos, da mesma pasta, e cria duas Dags que só mudam no
arquivo do bronze: `loja_idempotente`, a deste capítulo, e `loja_ingenua`, que só insere
(capítulo 6). O bronze é uma tarefa Python só para o laboratório simular a queda depois de gravar
(capítulo 6); o SQL que ele roda é o mesmo do script.

```python
"""Same SQL files as scripts/pipeline.py, now run by Airflow, one task per layer.

Two Dags differ only in the bronze file: loja_ingenua appends, loja_idempotente replaces the day.
"""

from pathlib import Path

import pendulum
from airflow.providers.common.sql.operators.sql import SQLExecuteQueryOperator
from airflow.providers.postgres.hooks.postgres import PostgresHook
from airflow.sdk import dag, get_current_context, task

CONN_ID = "dw_db"
SQL_DIR = Path(__file__).parent / "sql"
# The run at 06:00 local time loads the day before its logical date.
DIA = "{{ macros.ds_add(ds, -1) }}"


def criar_dag(dag_id: str, arquivo_bronze: str):
    @dag(
        dag_id=dag_id,
        schedule="0 6 * * *",
        start_date=pendulum.datetime(2026, 10, 15, tz="America/Sao_Paulo"),
        catchup=False,
        max_active_runs=1,
        default_args={"retries": 1, "retry_delay": pendulum.duration(seconds=10)},
        tags=["mentoria", "laboratorio"],
    )
    def pipeline():
        @task
        def bronze(dia: str) -> None:
            hook = PostgresHook(postgres_conn_id=CONN_ID)
            hook.run((SQL_DIR / arquivo_bronze).read_text(), parameters={"dia": dia}, split_statements=True)
            contexto = get_current_context()
            # Lab only: fail after the commit on the first try, like a worker lost mid-run.
            if contexto["dag_run"].conf.get("simular_queda") and contexto["ti"].try_number == 1:
                raise RuntimeError("Queda simulada depois do commit: o dia já foi gravado no bronze.")

        silver = SQLExecuteQueryOperator(
            task_id="silver",
            conn_id=CONN_ID,
            sql="sql/silver_pedidos.sql",
            parameters={"dia": DIA},
            split_statements=True,
        )

        gold = SQLExecuteQueryOperator(
            task_id="gold",
            conn_id=CONN_ID,
            sql="sql/gold_vendas_por_dia.sql",
            parameters={"dia": DIA},
            split_statements=True,
        )

        registrar = SQLExecuteQueryOperator(
            task_id="registrar_carga",
            conn_id=CONN_ID,
            sql="sql/registrar_carga.sql",
            parameters={"dia": DIA, "executor": "airflow:{{ dag_run.run_type.value }}"},
        )

        bronze(DIA) >> silver >> gold >> registrar

    return pipeline()


criar_dag("loja_ingenua", "bronze_pedidos_ingenuo.sql")
criar_dag("loja_idempotente", "bronze_pedidos.sql")
```

> Verificação: nível 3. É o arquivo `dags/pipeline_loja.py` do laboratório do capítulo 13,
> sem mudança, executado em 2026-10-29 em ambiente descartável, com a imagem `apache/airflow:3.3.2`
> (mesmo digest de `apache/airflow:3.3.2-python3.13`, a tag que a apostila fixa) e PostgreSQL
> 16.15 em contêiner. Comandos que provaram: `airflow dags list-import-errors`,
> `airflow dags trigger` e `airflow tasks states-for-dag-run`, com as saídas da seção 12.4, e
> `airflow backfill create` (capítulo 7). Nível 2: `ruff check --select E,F,W,I,B,UP
> --line-length 120` e `ruff format --check --line-length 120`, ruff 0.12.12, sem erro.

O que acontece a cada dia:

1. O Dag processor lê o arquivo e registra as duas Dags, cada uma com quatro tarefas.
2. Com a `start_date` no fuso de São Paulo, `0 6 * * *` cria uma execução às 6h de Brasília (9h
   em UTC, no laboratório). Fuso é o capítulo 8.
3. `DIA` vira o dia anterior à data lógica (capítulo 7).
4. Cada tarefa abre a Connection `dw_db`, troca `%(dia)s` pelo valor e manda o arquivo ao banco.
5. A última tarefa grava quem rodou: `airflow:scheduled` na execução das 6h, `airflow:manual` num
   disparo à mão e `airflow:backfill` num reprocessamento de datas passadas.

Por que `split_statements=True`? Os arquivos de bronze, silver e gold têm um `DELETE` e um
`INSERT`, e o psycopg 3, driver do Postgres na imagem 3.3.2, não executa várias instruções com
parâmetros num comando só. Ligada, a opção separa as instruções; o padrão é desligada.
`catchup=False` deixa explícito o padrão do Airflow 3, e `max_active_runs=1` segura uma execução
agendada por vez; o reprocessamento de datas passadas tem limite próprio (capítulo 7).

Uma diferença é real. O script grava tudo numa transação. Na Dag, cada camada é uma tarefa com
conexão própria, que grava ao terminar: no laboratório, para o dia 21, o silver leu as 3 linhas que
o bronze acabara de gravar. Se o gold falhar, bronze e silver já estão no banco. Por isso bronze,
silver e gold apagam o dia antes de inserir, e rodar de novo dá o mesmo resultado (capítulo 6). O
registro de carga é a exceção: ganha uma linha por execução, porque guarda o histórico.

**O equívoco comum**

Achar que o Airflow é o código de limpeza. Ele é quem roda o código. Tratamento errado no script
continua errado na Dag, só que todo dia às 6h.

##### 12.2 Imports do Airflow 3 e o que saiu do 2

"Copiei um tutorial e deu erro antes de rodar. O que houve?"

**O que é**

No Airflow 3, o que você escreve na Dag (`dag`, `task`, `DAG`) vem de `airflow.sdk`, e os
operadores vêm de pacotes de provedores (providers).

**Como funciona na prática**

| No material do Airflow 2 | Na 3.3.2 | Use |
|---|---|---|
| `DAG(schedule_interval="@daily")` | `TypeError` | `schedule="@daily"` |
| `from airflow.providers.postgres.operators.postgres import PostgresOperator` | `ModuleNotFoundError` | `SQLExecuteQueryOperator`, do provider common-sql |
| `from airflow.operators.python_operator import PythonOperator` | `ModuleNotFoundError` | `airflow.providers.standard.operators.python` |
| `from airflow.decorators import dag, task` | ainda importa | `from airflow.sdk import dag, task` |

> Verificação: nível 3. Cada linha da coluna do meio foi observada em 2026-10-29, em ambiente
> descartável, na imagem `apache/airflow:3.3.2`.

O guia de atualização marca os caminhos antigos que ainda importam para remoção numa versão
futura. Aprenda só os novos. O `MsSqlOperator` também saiu, e o pacote do SQL Server manda usar o
mesmo `SQLExecuteQueryOperator`. Para um ERP em SQL Server, a troca esperada é a Connection; o
laboratório só testou Postgres.

**O equívoco comum**

Reinstalar tudo por causa de um erro de import. Antes, confira a versão do tutorial.

##### 12.3 O que não vai no arquivo da Dag

"Posso deixar a senha e uma consulta de configuração no topo do arquivo?"

**O que é**

O Dag processor relê cada arquivo a cada 30 segundos, no padrão. Tudo que está no topo roda a cada
leitura, não só quando a Dag executa.

**Como funciona na prática**

- Nada de acesso a banco, rede ou cálculo pesado no topo. `Variable.get` no topo faz uma chamada a
  cada leitura; use o modelo de texto (template) `{{ var.value.<nome> }}`, resolvido na execução.
- `start_date` fixa. Com `datetime.now()`, o agendamento se confunde e o Airflow 3 cria uma versão
  nova da Dag a cada leitura. Desde a 3.2, o Dag processor avisa.
- Senha fora do código. A Connection pode vir de uma variável de ambiente `AIRFLOW_CONN_` mais o id
  em maiúsculas: `AIRFLOW_CONN_DW_DB` alimenta `conn_id="dw_db"`. O mascaramento nos logs vale para
  o que vem de Connection ou Variable; valor repassado por XCom não é mascarado.
- Paciência com Dag nova. Ela pode levar até cerca de 5 minutos para aparecer, pela varredura
  explicada na seção 5.5. O laboratório baixa para 30 segundos.

**O equívoco comum**

Salvar o arquivo, não ver a Dag e concluir que está quebrada. Rode
`airflow dags list-import-errors` antes de mexer.

##### 12.4 Como inspecionar

"Como sei que a Dag funciona antes de subir?"

Dag é código de produção. Teste antes, nesta ordem:

```bash
python dags/pipeline_loja.py
airflow dags list-import-errors
airflow dags test loja_idempotente 2026-10-22
airflow tasks states-for-dag-run loja_idempotente <run_id>
```

1. O Python carrega o arquivo no mesmo ambiente do scheduler: dependência faltando ou erro de
   sintaxe aparecem aqui, antes de qualquer execução.
2. A lista de erros responde `No data found`.
3. O `dags test` roda uma execução inteira, sem agendador, na data lógica que você passar. Num
   contêiner que sai, com SQLite e a imagem já baixada, a Dag mínima levou cerca de 33 s, contando
   a criação do banco.
4. O `states-for-dag-run` mostra o estado de cada tarefa, com o `run_id` da execução. No
   laboratório, para a execução `retry_idempotente`, disparada com data lógica 2026-10-21 às 9h
   UTC, a saída foi esta (o bronze passou na segunda tentativa, depois da queda simulada do
   capítulo 6):

```text
dag_id           | logical_date              | task_id         | state   | start_date                       | end_date
=================+===========================+=================+=========+==================================+=================================
loja_idempotente | 2026-10-21T09:00:00+00:00 | silver          | success | 2026-10-29T16:47:09.015959+00:00 | 2026-10-29T16:47:10.751191+00:00
loja_idempotente | 2026-10-21T09:00:00+00:00 | gold            | success | 2026-10-29T16:47:11.313194+00:00 | 2026-10-29T16:47:12.529448+00:00
loja_idempotente | 2026-10-21T09:00:00+00:00 | registrar_carga | success | 2026-10-29T16:47:13.532590+00:00 | 2026-10-29T16:47:14.638679+00:00
loja_idempotente | 2026-10-21T09:00:00+00:00 | bronze          | success | 2026-10-29T16:47:06.639183+00:00 | 2026-10-29T16:47:08.811795+00:00
```

Se preferir a interface, abra a execução da Dag e confira o estado de cada tarefa.

Por fim, olhe o registro de carga. Os mesmos dias, rodados à mão e pela Dag. À mão:

```text
 id | executor | dia_referencia | linhas_bronze | linhas_silver | receita_paga
----+----------+----------------+---------------+---------------+--------------
  1 | manual   | 2026-10-20     |             4 |             4 |       430.90
  2 | manual   | 2026-10-21     |             3 |             3 |       111.90
  3 | manual   | 2026-10-22     |             3 |             3 |       293.30
(3 rows)
```

Pela Dag, num reprocessamento dos mesmos três dias, rodado duas vezes (capítulo 7):

```text
 id |     executor     | dia_referencia | linhas_bronze | linhas_silver | receita_paga
----+------------------+----------------+---------------+---------------+--------------
  1 | airflow:backfill | 2026-10-22     |             3 |             3 |       293.30
  2 | airflow:backfill | 2026-10-21     |             3 |             3 |       111.90
  3 | airflow:backfill | 2026-10-20     |             4 |             4 |       430.90
  4 | airflow:backfill | 2026-10-20     |             4 |             4 |       430.90
  5 | airflow:backfill | 2026-10-21     |             3 |             3 |       111.90
  6 | airflow:backfill | 2026-10-22     |             3 |             3 |       293.30
(6 rows)
```

Mesmos números. Só mudou quem rodou.

> Verificação: nível 3. Saídas copiadas sem mudança do laboratório, executado em
> 2026-10-29 em ambiente descartável, com a imagem `apache/airflow:3.3.2` e PostgreSQL 16.15:
> `airflow dags list-import-errors`, `airflow tasks states-for-dag-run` da execução
> `retry_idempotente`, o script à mão e o backfill. Os comandos do Airflow rodaram com
> `docker compose --profile airflow exec -T airflow-scheduler` na frente. Os 33 s vêm do
> `airflow dags test` da Dag mínima, no mesmo dia e na mesma imagem. `python dags/pipeline_loja.py`
> e `airflow dags test loja_idempotente 2026-10-22` também estão no nível 3: rodaram em 2026-10-29
> no laboratório do capítulo 13, com `docker compose exec airflow-scheduler` na frente e a imagem
> `apache/airflow:3.3.2-python3.13`. O primeiro terminou sem saída e com código 0; o segundo marcou
> a execução como `successful` em cerca de 15 s e gravou o dia 21 no registro de carga, com o
> executor `airflow:manual`.

**O equívoco comum**

Tratar o `dags test` como simulação. Ele executa as tarefas de verdade, e o que a Dag grava vai
para o banco. Aponte a Connection para um banco de homologação, com a Dag parametrizada por
variável de ambiente, nunca para a produção.

Agora é com você. O capítulo 13 monta tudo isso na sua máquina.

#### 13. Laboratório

"Entendi o conceito. Dá para ver isso funcionando no meu computador, sem servidor e sem nuvem?"

Dá. Este laboratório roda a rede de lojas fictícia numa máquina comum, com dados sintéticos. Você vai rodar o fluxo à mão e como Dag, ver o número da diretoria dobrar e voltar ao certo, receber um alerta e entender o atendimento da meia-noite.

| Lab | O que você vê | Perfil do compose |
|---|---|---|
| 0 | A máquina pronta | nenhum |
| 1 | Réplica só leitura e o fluxo à mão | `manual` |
| 2 | A primeira Dag | `airflow` |
| 3 | Registro de carga com alerta | `airflow` |
| 4 | Duplicar e consertar | `manual` e `airflow` |
| 5 | Meia-noite e datas | `airflow` |

**Onde está o código**

O laboratório fica no módulo do Airflow desta trilha, na pasta `engenharia_de_dados/orquestracao/airflow/lab/` do repositório clonado. É um compose leve só: o Postgres sobe sempre, o `runner` do fluxo à mão fica no perfil `manual`, e o Airflow, com as Dags da primeira execução, do registro de carga, da loja e das datas, no perfil `airflow`. Rode todos os comandos de dentro dessa pasta. O ambiente sobe uma vez e fica no ar do Lab 1 ao Lab 5; só o fim do Lab 5 derruba tudo. O `README.md` da pasta repete o passo a passo, e a pasta `saidas/` guarda a saída real de cada lab.

**Como ler o nível de cada bloco**

Todo bloco traz o nível de verificação. Nível 1: conferido na documentação oficial. Nível 2: passa no validador. Nível 3: executado em ambiente descartável, com a saída capturada.

Salvo onde o bloco diz outra coisa, tudo foi executado em 2026-10-29, com Airflow 3.3.2 (Python 3.13.15) e PostgreSQL 16.15, em Linux nativo, no laboratório da pasta acima. A subida do Airflow e o Lab 3 rodaram também no Windows, com WSL2 e Docker Engine dentro do Ubuntu, na versão do laboratório usada para escrever esta apostila, com a mesma imagem e as mesmas Dags. O compose passou em `docker compose config -q`, e as Dags passaram no `ruff check` e no `ruff format --check` (ruff 0.12.12).

##### Lab 0: Preparar a máquina

"Meu notebook é Windows. Aguenta?"

Pré-condição: Linux, ou Windows 10 versão 2004 ou mais nova, ou Windows 11. O Windows Home não é coberto por este material.

**No Windows, o Airflow pede o WSL2**, o Linux que roda dentro do Windows. O guia de início do Airflow também manda trabalhar na home do Linux.

```powershell
wsl --install
```

*Nível 1: conferido na documentação da Microsoft em 2026-10-29; não executado neste laboratório.*

Rode no PowerShell como administrador, no Windows 10 versão 2004 (build 19041) ou no Windows 11. O comando instala o Ubuntu já em WSL 2 e pede reinício. No primeiro uso, você cria usuário e senha do Linux, sem relação com os do Windows.

**Docker, dois caminhos.** O testado aqui é o Docker Engine dentro do Ubuntu. O outro é o Docker Desktop com backend WSL 2: pede WSL 2.1.5 ou mais novo, Windows 10 22H2 ou Windows 11 23H2 nas edições Enterprise, Pro ou Education, 8 GB de RAM e virtualização ligada na BIOS. Com WSL antigo, o `vmmem.exe` pode consumir toda a memória. O Docker Desktop não foi verificado neste laboratório.

**Licença do Docker Desktop.** É grátis para uso pessoal, educação, código aberto não comercial e empresas com menos de 250 funcionários **e** menos de 10 milhões de dólares de receita anual. Uso profissional em organização maior e em governo exige assinatura paga. No notebook da empresa, confira antes.

**Memória.** O Airflow recomenda no mínimo 4 GB. No Windows, a VM do WSL2 recebe por padrão metade da memória: num Windows de 8 GB, cerca de 4 GB e mais 2 GB de swap. O limite muda no `%UserProfile%\.wslconfig`, que só vale depois que a VM para (`wsl --shutdown`).

Os contêineres são leves: cerca de 0,7 GiB ociosos e pico de 1,1 GiB. Sob teto rígido de 1,8 GiB, sem swap, o cenário completo rodou. Com duas CPUs, ficou saudável em 91 s, dentro da faixa medida com 14. No Windows, o que pesa é o cache: no teste, a VM do WSL chegou a 9,2 GB, e a memória livre do Windows caiu a cerca de 2 GB. Numa máquina com 8 GB físicos, isso não foi medido.

**Disco: olhe o físico.** O disco virtual do WSL mora no C:, e o `df` do Linux mostra o tamanho máximo dele, não o que sobra no C:. Só a imagem do Airflow ocupa 2,33 GB. Confira no PowerShell:

```powershell
Get-PSDrive C | Select-Object Free
```

*Nível 3: executado no Windows do teste em 2026-10-29. Saída: o espaço livre do C:, em bytes.*

**Clone na home do Linux, não em `/mnt/c`.** A Docker e a Microsoft recomendam o sistema de arquivos do Linux. No teste, ler arquivo no contêiner foi de 120 a 170 vezes mais lento em `/mnt/c`; nas Dags pequenas daqui, o Airflow não mostrou diferença. A máquina do teste tinha a opção `metadata` ligada no `/mnt/c`, que não é o padrão do WSL; sem ela, não foi verificado. Prefere editor do Windows? Grave pelo caminho `\\wsl.localhost`: Dag nova apareceu em cerca de 29 s.

**Fim de linha LF.** Quem clona de dentro do Ubuntu recebe os `.sh` com LF. O risco é o Git for Windows com `core.autocrlf=true`, que troca LF por CRLF. Com CRLF, o `preparar.sh` falha com `bash\r` não encontrado e não cria o `.env`. Se o CRLF estiver no script de inicialização do Postgres, a primeira subida cai, e na seguinte o Postgres fica pronto sem a base `loja`, sem que o teste de saúde perceba. Um `.gitattributes` com `*.sh text eol=lf` força LF.

**O dono dos arquivos.** Na pasta do laboratório, rode:

```bash
./preparar.sh
```

*Nível 3: executado em Linux nativo e no WSL2, 2026-10-29.*

Saída esperada: `.env criado com AIRFLOW_UID=1000 e segredos aleatórios.` No WSL, o primeiro usuário recebe o UID 1000; no Linux, aparece o seu número. O guia do Compose do Airflow manda gravar `AIRFLOW_UID=$(id -u)`, senão os arquivos ficam com dono root. Tutorial antigo fixa 50000: o ambiente sobe, mas criar ou editar Dag dá `Permission denied`.

**Imagem e porta.** A página da imagem diz que o Python padrão é o 3.12, mas a `apache/airflow:3.3.2` roda o 3.13.15. O compose do laboratório já fixa a tag explícita `apache/airflow:3.3.2-python3.13`; no registro, as duas tags têm o mesmo digest. A interface abre sem login, por isso a porta fica presa ao `127.0.0.1`. Com Docker Engine no WSL, o encaminhamento de localhost, ligado por padrão, leva a porta ao Windows; abrir a interface no navegador do Windows não foi verificado.

**Nota sobre SQL Server.** O laboratório usa só PostgreSQL. A imagem do Airflow 3.3.2 não traz o provider do SQL Server, e o `postgres_fdw` lê só servidores PostgreSQL. O caminho com SQL Server não foi testado aqui.

**O equívoco comum**

Copiar número do tutorial. O espaço se mede no disco físico, e o UID se lê na sua máquina.

##### Lab 1: Réplica só leitura e o fluxo à mão

"Como leio o ERP sem travar a produção? E dá para rodar bronze, silver e gold sem ferramenta nova?"

Pré-condição: Lab 0. Rode na pasta do laboratório.

A réplica aqui é simulada: o banco `erp` tem um papel que só lê, e o banco `dw` lê esse banco pelo `postgres_fdw`, a extensão que acessa dados de outro servidor PostgreSQL. Tudo em SQL.

```bash
docker compose up -d --wait postgres
docker compose exec -T postgres psql -U dw -d dw \
  -c "SELECT count(*) AS pedidos_lidos_pela_replica FROM replica.pedidos;"
docker compose exec -T postgres psql -U replica_leitura -h localhost -d erp \
  -c "BEGIN READ WRITE; UPDATE pedidos SET valor = 0 WHERE id = 101;"
```

*Nível 3: PostgreSQL 16.15, Linux nativo, 2026-10-29.*

Saída esperada: a contagem dá `10`, e a escrita falha com `ERROR:  permission denied for table pedidos`.

Repare no `BEGIN READ WRITE`. O papel tem a sessão marcada como só leitura, e esse comando contorna a marca. Quem barra de fato é o GRANT apenas de SELECT.

Agora o degrau à mão. Um script Python executa os arquivos SQL de cada camada, em ordem, numa transação só. O tratamento fica no SQL; o Python só executa.

```bash
docker compose build runner
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-21
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-22
```

*Nível 3: imagem `python:3.13.15-alpine3.24` com `psycopg[binary]==3.3.5`, PostgreSQL 16.15, 2026-10-29.*

Saída esperada, na última linha de cada dia:

```text
  resultado: bronze=4 silver=4 receita_paga=430.90
  resultado: bronze=3 silver=3 receita_paga=111.90
  resultado: bronze=3 silver=3 receita_paga=293.30
```

Cada dia levou cerca de 3 s, sem Airflow. O serviço `runner` pertence ao perfil `manual` do compose, mas citá-lo pelo nome no `run` já o executa sem ativar o perfil.

Quando montamos este laboratório, a primeira tentativa falhou: um comentário SQL tinha ponto e vírgula, e o script divide os arquivos nesse caractere. Nada foi gravado, porque a transação desfez tudo. É o que você quer de um fluxo à mão.

**O equívoco comum**

Achar que marcar a sessão como só leitura protege o banco. Neste laboratório, quem barra a escrita é a permissão. Numa réplica de verdade do PostgreSQL, em hot standby, o próprio servidor recusa qualquer escrita.

##### Lab 2: A primeira Dag

"Quando o Airflow entra, eu reescrevo tudo?"

Não. Muda quem roda. Pré-condição: Lab 0. Rode na pasta do laboratório.

```bash
docker compose --profile airflow up -d --wait --wait-timeout 300
docker compose exec airflow-scheduler airflow dags list-import-errors
docker compose exec airflow-scheduler airflow dags unpause ola_orquestracao
docker compose exec airflow-scheduler airflow dags trigger ola_orquestracao
docker compose exec airflow-scheduler airflow dags list-runs ola_orquestracao
```

*Nível 3: Airflow 3.3.2, LocalExecutor e PostgreSQL 16.15, Linux nativo, 2026-10-29.*

Saída esperada: `No data found` nos erros de importação e a execução em `success` cerca de 10 s depois do disparo. No log da tarefa `carregar`, aparece `Total do dia: 245.5`. A interface fica em `http://127.0.0.1:8080`.

O ambiente fica saudável em cerca de 1 min 21 s a 1 min 27 s na primeira vez e 53 s nas seguintes, com a imagem já baixada. No Windows do teste, 41 a 42 s.

A Dag tem três tarefas em sequência, sem sistema externo:

```python
@dag(
    schedule=None,
    start_date=pendulum.datetime(2026, 10, 1, tz="America/Sao_Paulo"),
    catchup=False,
    tags=["mentoria", "laboratorio"],
)
def ola_orquestracao():
    @task
    def extrair() -> list[float]:
        return [120.00, 80.50, 45.00]

    @task
    def transformar(valores: list[float]) -> float:
        return round(sum(valores), 2)

    @task
    def carregar(total: float) -> None:
        print(f"Total do dia: {total}")

    carregar(transformar(extrair()))
```

*Trecho do arquivo executado acima (nível 3); imports de `airflow.sdk`.*

O fluxo da loja como Dag está em `dags/pipeline_loja.py`. Ele lê os mesmos arquivos SQL do Lab 1, uma tarefa por camada: `bronze >> silver >> gold >> registrar_carga`. Você o roda no Lab 4.

**Se a Dag não aparecer.** O Airflow procura arquivos novos por varredura periódica, a cada 300 s no padrão. O laboratório reduz para 30 s.

**Se a máquina apertar.** Sem servidor, `airflow dags test` num contêiner que sai roda esta Dag com SQLite em cerca de 33 s. O `airflow standalone` sobe tudo num contêiner, mas usa cerca de 1 GiB: o ganho é simplicidade, não memória.

**O equívoco comum**

Achar que o Airflow é o código de limpeza. Ele é quem roda o código.

##### Lab 3: Registro de carga e alerta

"Como sei que a carga falhou, se ela termina verde?"

Registro de carga é a tabela com cada carga: quando rodou, se foi agendada ou manual, quantas linhas. Pré-condição: Lab 2, Airflow no ar.

A Dag `registro_de_carga` trata os pedidos em SQL no banco, grava a contagem em `controle_carga` e compara com a carga anterior. Se repetir, a checagem falha e o alerta dispara. O código da checagem e do alerta é o da seção 9.4, no arquivo `dags/registro_de_carga.py` (nível 3).

Despause a Dag e espere a execução agendada, criada nesse momento, aparecer em `success`:

```bash
docker compose exec airflow-scheduler airflow dags unpause registro_de_carga
docker compose exec airflow-scheduler airflow dags list-runs registro_de_carga
```

Depois, chegam dois pedidos novos e você dispara duas cargas manuais:

```bash
docker compose exec postgres psql -U loja -d loja -c \
  "INSERT INTO pedidos_origem (id, cliente, valor, status, criado_em) VALUES
   (6, 'Cliente E', 99.90, 'pago', '2026-10-29 10:00:00'),
   (7, 'Cliente F', 15.00, NULL, '2026-10-29 11:30:00');"
docker compose exec airflow-scheduler airflow dags trigger registro_de_carga
docker compose exec airflow-scheduler airflow dags trigger registro_de_carga
docker compose exec postgres psql -U loja -d loja -c \
  "SELECT id, run_id, tipo_execucao, linhas FROM controle_carga ORDER BY id;"
```

*Nível 3: Airflow 3.3.2, Linux nativo e Windows com WSL2 e Docker Engine, 2026-10-29.*

Saída esperada: três linhas em `controle_carga`. A agendada, criada ao despausar, com 5. A primeira manual, com 7, que passa. A segunda manual repete 7 e falha em `checar_repeticao`. No log dessa tarefa, filtrado:

```text
ValueError A contagem repetiu a carga anterior (7 linhas). A origem pode não ter sido atualizada.
ALERTA: a task checar_repeticao falhou na execução manual__...
```

Vamos ver o que aconteceu. A carga rodou sem erro, e a origem não mudou. Sem o registro, a execução seria verde. O alerta aqui escreve no log para o laboratório não precisar de credencial. Na vida real, o mesmo callback chama um notifier que manda e-mail ou mensagem; esse envio não foi testado neste laboratório.

Contagem repetida é sinal, não prova. Ela pede que alguém olhe.

Terminou? Deixe o ambiente no ar: o Lab 4 usa o mesmo banco e o mesmo Airflow.

**O equívoco comum**

Tratar verde como dado certo. Verde quer dizer que o código terminou, não que o número chegou.

##### Lab 4: Duplicar e consertar

"Se a carga rodar duas vezes, o número da diretoria dobra?"

Depende de como ela grava. Idempotência é isto: rodar de novo dá o mesmo resultado de rodar uma vez. Pré-condição: Lab 1, com o dia 20 já carregado uma vez, e o ambiente no ar. Rode na pasta do laboratório.

**À mão.** A versão ingênua só faz INSERT, sem chave. A idempotente apaga o dia e insere de novo, na mesma transação.

```bash
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20 --modo ingenuo
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20 --modo ingenuo
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20
```

*Nível 3: PostgreSQL 16.15, 2026-10-29.*

Saída esperada: `bronze=8 silver=8 receita_paga=861.80`, depois `bronze=12 silver=12 receita_paga=1292.70`, e a versão idempotente volta a `bronze=4 silver=4 receita_paga=430.90`. Todas terminam com sucesso. A idempotente conserta o dia já duplicado.

**Pela Dag, com nova tentativa.** Confirme o Airflow ao lado do mesmo banco (se ele já subiu no Lab 2, o `up` não muda nada) e despause a versão ingênua:

```bash
docker compose --profile airflow up -d --wait --wait-timeout 300
docker compose --profile airflow exec -T airflow-scheduler airflow dags list-import-errors
docker compose --profile airflow exec -T airflow-scheduler airflow dags unpause loja_ingenua
docker compose --profile airflow exec -T airflow-scheduler airflow dags list-runs loja_ingenua
```

*Nível 3: Airflow 3.3.2, Linux nativo, 2026-10-29. Interface em `http://127.0.0.1:8080`.*

Ao despausar, o Airflow cria a execução agendada mais recente. Ela carrega um dia em que a loja fictícia não tem pedido: zero linhas, e sucesso. Guarde isso: é uma falha silenciosa, a carga roda, não traz nada e termina verde. É o tipo de problema que o registro de carga do Lab 3 ajuda a pegar.

Espere essa execução terminar. Depois, zere as camadas e dispare o dia com a queda:

```bash
docker compose exec -T postgres psql -U dw -d dw \
  -c 'TRUNCATE bronze.pedidos, silver.pedidos, gold.vendas_por_dia, controle.carga RESTART IDENTITY;'
docker compose --profile airflow exec -T airflow-scheduler airflow dags trigger loja_ingenua \
  -l 2026-10-21T09:00:00+00:00 -r retry_ingenuo -c '{"simular_queda": true}'
docker compose --profile airflow exec -T airflow-scheduler airflow dags list-runs loja_ingenua
ls logs/dag_id=loja_ingenua/run_id=retry_ingenuo/task_id=bronze/
docker compose exec -T postgres psql -U dw -d dw -c 'SELECT * FROM gold.vendas_por_dia;'
```

*Nível 3: Airflow 3.3.2, Linux nativo, 2026-10-29.*

**Atenção: a falha é simulada.** O `simular_queda` faz a tarefa do bronze gravar, confirmar e cair de propósito na primeira tentativa. Na vida real, isso acontece quando o processo morre depois de gravar e antes de avisar o orquestrador.

Saída esperada, depois de a execução chegar a `success`: `attempt=1.log` e `attempt=2.log` no bronze, e o gold do dia 20 com 8 pedidos e `861.80`. A data lógica, 21/10 às 06h de Brasília, carrega o dia anterior.

Repita os dois blocos com `loja_idempotente` no lugar de `loja_ingenua` e `retry_idempotente` no lugar de `retry_ingenuo`. A segunda tentativa apaga as 4 linhas da primeira e regrava 4. O gold fica em 4 pedidos e `430.90`.

**Reprocessamento de datas passadas (backfill).** Primeiro, sempre o ensaio:

```bash
docker compose --profile airflow exec -T airflow-scheduler airflow backfill create \
  --dag-id loja_ingenua --from-date 2026-10-21 --to-date 2026-10-23 --dry-run
```

*Nível 3: Airflow 3.3.2, 2026-10-29.*

O ensaio lista uma data lógica só, `2026-10-22 09:00:00+00:00`. Data sem hora vira meia-noite em UTC, então a execução das 09:00 UTC do dia 23 fica depois do fim. A do dia 21 já existe, é a sua execução com queda, e sem reprocessar ela fica de fora.

Agora zere as camadas e rode o reprocessamento de verdade, com o fim explícito e reprocessando o que já terminou:

```bash
docker compose exec -T postgres psql -U dw -d dw \
  -c 'TRUNCATE bronze.pedidos, silver.pedidos, gold.vendas_por_dia, controle.carga RESTART IDENTITY;'
docker compose --profile airflow exec -T airflow-scheduler airflow backfill create \
  --dag-id loja_ingenua --from-date 2026-10-21 --to-date 2026-10-23T23:59:59+00:00 \
  --reprocess-behavior completed
docker compose exec -T postgres psql -U dw -d dw -c 'SELECT * FROM gold.vendas_por_dia ORDER BY dia;'
```

*Nível 3: Airflow 3.3.2, 2026-10-29.*

Rode o `backfill create` uma segunda vez, depois que as três execuções terminarem. Na ingênua, os três dias dobram: de 430,90, 111,90 e 293,30 para 861,80, 223,80 e 586,60. Zere de novo e repita com `loja_idempotente`: nas duas vezes, os números ficam em 430,90, 111,90 e 293,30, os mesmos do Lab 1.

Se a segunda vez responder `AlreadyRunningBackfill`, espere alguns segundos e tente de novo; o scheduler ainda está fechando o reprocessamento anterior.

**O equívoco comum**

Achar que nova tentativa conserta. Ela repete o que o código faz. Se o código acrescenta, ela duplica.

##### Lab 5: Meia-noite e datas

"Por que aparece atendimento à meia-noite numa loja que fecha às 22h?"

Porque o horário foi gravado em UTC, três horas à frente de Brasília. Pré-condição: Lab 1 e o Airflow do Lab 2 no ar. Rode na pasta do laboratório.

```bash
docker compose exec -T postgres psql -U dw -d dw \
  -c "SET TimeZone = 'UTC';" \
  -c "SELECT id, cliente, valor, status, criado_em_utc, dia_local FROM silver.pedidos ORDER BY id;"
```

*Nível 3: PostgreSQL 16.15, 2026-10-29. Se a silver estiver vazia ou duplicada, rode antes os três comandos `pipeline.py` do Lab 1.*

Saída esperada, na linha do pedido 104:

```text
 104 | Cliente D     | 310.90 | pago         | 2026-10-21 00:30:00+00 | 2026-10-20
```

O pedido foi às 21h30 do dia 20, horário da loja. O `AT TIME ZONE 'America/Sao_Paulo'` da silver lê o horário sem fuso como sendo de Brasília e o converte. Numa sessão em UTC, ele vira 00h30 do dia 21. Agrupar pela data UTC jogaria a venda para o dia seguinte. Por isso a silver guarda `dia_local`, e o gold agrupa por ele.

**Agora a janela do orquestrador.** No mesmo Airflow, seis Dags iguais, em `dags/datas_por_timetable.py`, só mudam a agenda e leem visitas sintéticas gravadas em UTC. A loja fecha às 22h.

```bash
docker compose exec airflow-scheduler airflow dags unpause datas_trigger_intervalo
docker compose exec airflow-scheduler airflow dags unpause datas_dia_brasilia
docker compose cp checagens/extrair_logs.py airflow-scheduler:/tmp/extrair_logs.py
docker compose exec airflow-scheduler python /tmp/extrair_logs.py /opt/airflow/logs dag_id=datas_
```

*Nível 3: Airflow 3.3.2, LocalExecutor e PostgreSQL 16.15, Linux nativo, 2026-10-29, em duas rodadas, às 20h10 e às 20h23 de Brasília. Espere as duas execuções agendadas chegarem a `success`, alguns segundos depois de despausar, antes de ler os logs.*

O que a execução agendada de 2026-10-29 leu:

| Dag | Janela, em horário de Brasília | Visitas lidas |
|---|---|---|
| `datas_trigger_intervalo` (dia em UTC) | 27/10 21h00 a 28/10 21h00 | 27/10 21h00, 27/10 21h45, 28/10 10h05 |
| `datas_dia_brasilia` (dia em Brasília) | 28/10 00h00 a 29/10 00h00 | 28/10 10h05, 28/10 21h30 |

A janela em UTC pega duas visitas da noite anterior e perde a das 21h30 do próprio dia. A janela no fuso de Brasília lê exatamente o dia da loja.

**Não verificado:** reproduzir esta tabela em outra data. As visitas sintéticas são fixas, de 27 a 29 de outubro de 2026; num outro dia, a execução agendada não as encontra.

**O equívoco comum**

Achar que o dia da execução é o dia do dado. Confira a janela e o fuso antes de confiar no número.

**Desmontar o ambiente**

Ainda na pasta do laboratório, derrube tudo:

```bash
docker compose --profile airflow --profile manual down --volumes --remove-orphans
```

*Nível 3, 2026-10-29.* Somem os contêineres, o volume do banco e a rede. A imagem do `runner`, de cerca de 73 MB, fica; apague com `docker image rm orquestracao-lab-runner:local` se quiser. Se for recomeçar do zero, apague também a pasta `logs/`, para não misturar logs de rodadas diferentes.

Rodou tudo? O capítulo 14 pede que você faça sozinho.

#### 14. Exercícios, entregáveis e mini-desafio

"Li tudo. Como sei que consigo fazer sozinho?"

Fazendo. São três níveis. O conceitual pede uma decisão, o cenário pede um diagnóstico e o prático pede prova na tela. O mini-desafio junta datas, fuso e reprocesso.

Tente antes de ler o gabarito. Leve o entregável para a call: o mentor vai pedir para ver, não para ouvir.

##### 14.1 Nível conceitual

"Preciso mesmo de um orquestrador para isso?"

**Exercício 1: Qual degrau?**

Objetivo: escolher entre à mão, agendador e orquestrador pelo sinal, não pela ferramenta.

Contexto: cinco cargas da rede de lojas.

1. Um relatório pedido uma vez, para a reunião de amanhã.
2. Descobrir de onde vem cada número do ERP, pelo monitor de consultas do sistema.
3. A cópia noturna de um arquivo para uma pasta, um passo só, sem ninguém esperando por ela.
4. Réplica, bronze, silver, gold e registro de carga, todo dia, com o número na mesa da diretoria.
5. O painel da operação, atualizado várias vezes por hora, com três passos encadeados.

Entregável: uma tabela com a carga, o degrau e o sinal que decidiu.

**Gabarito comentado**

| Carga | Degrau | Sinal que decidiu |
|---|---|---|
| 1 | À mão | Entrega eventual. |
| 2 | À mão | Você ainda está descobrindo de onde vem o número. |
| 3 | Agendador | Tem hora, mas é um passo só e nada depende dele. |
| 4 | Orquestrador | Passos dependentes, entrega recorrente e alguém precisa saber quando falha. |
| 5 | Orquestrador | Frequência alta e passos encadeados. |

A carga 4 é o caso do mentorado. Começar à mão continua valendo, e o sinal de subir é a entrega virar rotina. Esses sinais são critério da mentoria, do capítulo 4. O equívoco comum é subir por catálogo, porque a ferramenta apareceu numa lista.

**Exercício 2: Quem faz o quê no desenho**

Objetivo: separar orquestração, captura de mudanças (CDC) e organização de SQL.

Contexto: um desenho do tipo que a pesquisa com IA devolve a quem monta a primeira arquitetura. ERP, depois AWS DMS, depois o banco de análise, depois dbt, depois o painel. O Airflow aparece "em cima de tudo".

Entregável: uma frase por peça, dizendo se ela copia, transforma ou decide quando e em que ordem.

**Gabarito comentado**

- **DMS copia.** Lê as mudanças no log de transações da origem e as leva de forma contínua. A AWS avisa que não é replicação em tempo real. O Debezium cumpre o mesmo papel.
- **dbt transforma.** Você escreve `SELECT`, e ele cria tabelas e visões (views) na ordem certa entre os modelos.
- **Airflow decide quando e em que ordem, e guarda o estado.** Com o DMS, tem operadores para criar, iniciar, parar e apagar a tarefa de replicação e um sensor que espera por ela; quem copia continua sendo o DMS. Com o dbt, a execução vira um passo do fluxo.

Um equívoco possível é achar que são o mesmo grafo, porque os dois usam a palavra DAG. O dbt tem um DAG próprio, entre os modelos dele. A Dag do Airflow encadeia o dbt com o que está fora dele, como a carga da réplica.

##### 14.2 Nível cenário

"Rodou verde e o número está errado. Por onde eu começo?"

Os quatro cenários aconteceram no laboratório, com dados sintéticos. A pergunta é sempre a mesma: o que o orquestrador fez, e o que ele não tinha como saber.

**Exercício 3: Verde com painel vazio**

Objetivo: reconhecer uma falha silenciosa.

Contexto: a Dag da loja roda às 06h de Brasília. As quatro tarefas terminaram em sucesso, e o painel mostra o dia 28 vazio. O registro de carga:

```text
 id |     executor      | dia_referencia | linhas_bronze | linhas_silver | receita_paga
----+-------------------+----------------+---------------+---------------+--------------
 11 | airflow:scheduled | 2026-10-28     |             0 |             0 |         0.00
```

Entregável: o que aconteceu, por que ficou verde e o que muda na Dag, em três linhas.

**Gabarito comentado**

Falha silenciosa: o SQL rodou sem erro e não trouxe linha. Verde só quer dizer que o código não lançou exceção. No teste feito para esta apostila (seção 9.1), um dia sem dado novo passou como sucesso no cron, com `bronze=0`, e no Airflow. Sem checagem explícita, nenhum dos dois sabe que zero é problema.

Confira a origem antes de mexer na Dag. Na origem sintética, não houve venda no dia 28, e mesmo assim alguém precisava saber. A mudança está no Exercício 8.

**Exercício 4: O reprocesso que dobrou a semana**

Objetivo: ligar a duplicação à carga, não ao orquestrador.

Contexto: os três dias entraram na gold por um reprocessamento de datas passadas (backfill), que foi a primeira carga deles. Depois de corrigir a silver, alguém rodou o mesmo reprocesso de novo. Tudo terminou em sucesso. A gold:

| Dia | Depois da primeira carga | Depois do reprocesso |
|---|---|---|
| 2026-10-20 | 4 pedidos, 430,90 | 8 pedidos, 861,80 |
| 2026-10-21 | 3 pedidos, 111,90 | 6 pedidos, 223,80 |
| 2026-10-22 | 3 pedidos, 293,30 | 6 pedidos, 586,60 |

Entregável: a causa, a correção antes do próximo reprocesso e o conserto dos dias dobrados.

**Gabarito comentado**

O bronze ingênuo só faz `INSERT`, sem chave. Cada execução acrescenta o dia de novo, e a silver e a gold herdam a cópia. O reprocesso fez o que pedimos: rodou o dia outra vez.

A nova tentativa tem o mesmo efeito. No laboratório, a tarefa gravou, caiu depois do commit e, na nova tentativa, gravou de novo: sucesso, e a gold em 8 pedidos e 861,80. A queda foi simulada, só para o teste.

A correção é o bronze idempotente, do Exercício 7. Ele manteve 4 linhas e 430,90 em duas reexecuções à mão e em dois reprocessos, e consertou um dia já duplicado. Rode-o sobre os dias dobrados.

**Exercício 5: O dia 28 na partição 29**

Objetivo: prever em que partição a carga grava.

Contexto: a loja fecha às 22h. Uma Dag com agenda em cron, sem `interval`, dispara às 22h de Brasília e grava em `dt={{ ds }}`. As vendas do dia 28 aparecem em `dt=2026-10-29`.

Entregável: a explicação em uma frase e a correção.

**Gabarito comentado**

`ds` é a data lógica no formato AAAA-MM-DD, tirada do valor em UTC. O Airflow trabalha em UTC, três horas à frente de Brasília: 22h do dia 28 é 01h do dia 29. Saída do laboratório:

```text
DATAS logical_date=2026-10-29T01:00:00+00:00 (Brasilia 28/10 22:00)
DATAS ds=2026-10-29
```

Corrija calculando o dia do negócio no fuso da loja, a partir da janela convertida para Brasília, como no capítulo 8. O equívoco comum é ler `ds` como "hoje no Brasil".

**Exercício 6: A nova tentativa que escondeu o erro**

Objetivo: ler o grafo que você declarou, não o que imaginou.

Contexto: primeira versão da Dag `registro_de_carga`.

```python
criar_tabelas >> carregar >> checar_repeticao(registrar_carga())
```

Na execução agendada, `registrar_carga` falhou na primeira tentativa com `UndefinedTable`, e a nova tentativa passou. Na carga seguinte, com dois pedidos novos, o registro gravou 5 linhas em vez de 7, e o alerta disparou.

Entregável: o grafo que rodou de fato, a linha corrigida e por que a nova tentativa enganou.

**Gabarito comentado**

Nada põe `registrar_carga` depois da carga. Sem tarefa anterior, ela começou junto com `criar_tabelas` e contou uma tabela que não existia. O orquestrador executa exatamente o grafo declarado.

A nova tentativa passou porque, na hora dela, a tabela já existia. Foi sorte de tempo. Na carga seguinte, a contagem veio antes da carga, repetiu o 5 e gerou um alerta falso. A versão corrigida, com a variável da carga renomeada:

```python
linhas = registrar_carga()
criar_tabelas >> carregar_pedidos_tratados >> linhas
checar_repeticao(linhas)
```

Esta falha é real, não simulada. Tarefa que passa na segunda tentativa merece a leitura do log da primeira.

##### 14.3 Nível prático

"Como eu provo que a carga aguenta rodar de novo?"

Os dois exercícios usam o laboratório do capítulo 13, o mesmo dos Labs 1 e 4.

**Exercício 7: Bronze idempotente, provado duas vezes**

Objetivo: tornar o bronze idempotente, em que rodar de novo dá o mesmo resultado de rodar uma vez.

Contexto: o arquivo `bronze_pedidos_ingenuo.sql`.

```sql
-- Naive load: every rerun of the same day appends the same rows again.
INSERT INTO bronze.pedidos
    (id, cliente, valor, valor_texto, status, criado_em, atualizado_em, _dia_referencia)
SELECT id, cliente, valor, valor_texto, status, criado_em, atualizado_em, %(dia)s::date
FROM replica.pedidos
WHERE criado_em >= %(dia)s::date
  AND criado_em < %(dia)s::date + 1;
```

Entregável: o SQL novo, duas reexecuções do mesmo dia com a saída e a contagem de cópias por pedido.

**Gabarito comentado**

O dia é a unidade que a execução controla. A carga apaga o dia e insere de novo:

```sql
-- Idempotent load: replace the whole day, the caller commits both statements together.
DELETE FROM bronze.pedidos
WHERE _dia_referencia = %(dia)s::date;

INSERT INTO bronze.pedidos
    (id, cliente, valor, valor_texto, status, criado_em, atualizado_em, _dia_referencia)
SELECT id, cliente, valor, valor_texto, status, criado_em, atualizado_em, %(dia)s::date
FROM replica.pedidos
WHERE criado_em >= %(dia)s::date
  AND criado_em < %(dia)s::date + 1;
```

Os dois comandos ficam na mesma transação. O script do laboratório confirma tudo no fim ou desfaz tudo no erro, então uma queda no meio não deixa o dia vazio. A prova, rodada duas vezes:

```bash
docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20 2>&1 | grep resultado
```

```text
  resultado: bronze=4 silver=4 receita_paga=430.90
  resultado: bronze=4 silver=4 receita_paga=430.90
```

Na versão ingênua, sobre o dia já carregado, as duas rodadas deram 8 e 12 linhas. As cópias por pedido:

```sql
SELECT id, count(*) AS copias FROM bronze.pedidos
WHERE _dia_referencia = '2026-10-20' GROUP BY id ORDER BY id;
```

Na ingênua, cada pedido saiu com 3 cópias. Na idempotente, com uma.

O outro caminho é o UPSERT, inserir ou atualizar pela chave. No laboratório, a carga repetida deu 6 linhas sem chave, falhou com `duplicate key value violates unique constraint` com chave primária e ficou em 3 com `ON CONFLICT DO UPDATE`.

**Exercício 8: Uma checagem que pega carga vazia**

Objetivo: fazer o dia vazio do Exercício 3 virar falha.

Contexto: o arquivo `pipeline_loja.py`, que monta as Dags `loja_ingenua` e `loja_idempotente`, com `bronze(DIA) >> silver >> gold >> registrar`.

Entregável: uma tarefa entre o bronze e a silver que falha com o dia vazio, e quem recebe o aviso.

**Gabarito comentado**

As boas práticas do Airflow mandam pôr checagens dentro da Dag. O `SQLThresholdCheckOperator`, do provider common-sql, confere se um valor fica entre um mínimo e um máximo, cada um número ou consulta SQL. O import vai no topo do arquivo; o resto entra dentro da função que monta a Dag, aqui sem a indentação dela:

```python
from airflow.providers.common.sql.operators.sql import SQLThresholdCheckOperator

checar_bronze = SQLThresholdCheckOperator(
    task_id="checar_bronze",
    conn_id=CONN_ID,
    sql=f"SELECT count(*) FROM bronze.pedidos WHERE _dia_referencia = '{DIA}'::date",
    # At least one row catches the empty load; the source count catches duplicates.
    min_threshold=1,
    max_threshold=(
        "SELECT count(*) FROM replica.pedidos "
        f"WHERE criado_em >= '{DIA}'::date AND criado_em < '{DIA}'::date + 1"
    ),
)

bronze(DIA) >> checar_bronze >> silver >> gold >> registrar
```

Pela documentação do operador, o mínimo 1 faz o dia vazio falhar, e o máximo, tirado da origem, faz falhar também o dia dobrado do Exercício 4. A checagem fica em SQL; o Python só encadeia.

Esta checagem ficou no nível 2: a Dag carrega e as consultas saem com o dia certo, mas ela não rodou contra o banco do laboratório. Antes de confiar nela, ligue-a e repita os cenários dos Exercícios 3 e 4 para ver as duas falhas.

Para virar alerta, ligue um callback de falha, como no capítulo 9. Num dia sem venda, ela falha de verdade. Por isso o aviso chama uma pessoa, e a pessoa decide.

##### 14.4 Mini-desafio com solução

"Corrigi a silver. Como refaço três dias sem perder nenhum?"

**Enunciado**

Outra Dag diária da loja, diferente da das 06h dos exercícios anteriores, dispara à meia-noite de Brasília, com janela de um dia. Cada execução processa o dia local que acabou de terminar:

```python
CronTriggerTimetable("0 0 * * *", timezone="America/Sao_Paulo", interval=timedelta(days=1))
```

No laboratório, essa agenda é a da Dag `datas_dia_brasilia`, e é ela que aparece nos comandos. O bronze já é idempotente. Reprocesse os dias locais 23, 24 e 25 de outubro de 2026, que já rodaram.

Entregável: o comando e o ensaio que prova, antes de gravar, que entram exatamente os três dias.

**Dicas**

1. Ensaie com `--dry-run`. Ele lista as execuções e não grava nada.
2. Data sem hora vira 00:00 no fuso padrão do Airflow, que vem como UTC, qualquer que seja o fuso da Dag. O fim é inclusivo.
3. Nesta agenda, o filtro olha o disparo. A execução do dia 23 dispara à meia-noite do dia 24.
4. Dias que já rodaram pedem um comportamento de reprocesso que os refaça.

**Solução comentada**

A primeira tentativa costuma ser esta:

```bash
airflow backfill create --dag-id datas_dia_brasilia \
  --from-date 2026-10-23 --to-date 2026-10-25 --dry-run
```

Trecho da saída, sem o cabeçalho e os separadores da tabela:

```text
| 2026-10-22 03:00:00+00:00 |                 |                  |
| 2026-10-23 03:00:00+00:00 |                 |                  |
```

Vieram 22 e 23. Os limites ficaram em 00:00 UTC, e a meia-noite de Brasília é 03:00 UTC. Empurrar um dia, ainda sem hora, também falha: de 24 a 26 vieram 23 e 24. O disparo do dia 25 cai às 03:00 UTC do dia 26, depois do fim.

A solução põe hora explícita nos dois limites, no instante do disparo:

```bash
airflow backfill create --dag-id datas_dia_brasilia \
  --from-date 2026-10-24T03:00:00+00:00 --to-date 2026-10-26T03:00:00+00:00 \
  --reprocess-behavior completed --max-active-runs 1 --dry-run
```

Trecho da saída, com quatro dos parâmetros impressos e sem o cabeçalho e os separadores da tabela:

```text
    - from_date = 2026-10-24 03:00:00+00:00
    - to_date = 2026-10-26 03:00:00+00:00
    - max_active_runs = 1
    - reprocess_behavior = ReprocessBehavior.COMPLETED
| 2026-10-23 03:00:00+00:00 |                 |                  |
| 2026-10-24 03:00:00+00:00 |                 |                  |
| 2026-10-25 03:00:00+00:00 |                 |                  |
```

O porquê de cada escolha:

- **Hora nos limites.** O fim precisa de hora: o disparo do dia 25 cai às 03:00 UTC do dia 26 e, sem hora no fim, ficou de fora. No início, a hora deixa explícito o primeiro disparo; o ensaio de 24 a 26 sem hora já começou na data lógica 23. Com `2026-10-24T00:00:00-03:00` e `2026-10-26T00:00:00-03:00`, o mesmo instante escrito no horário de Brasília, saíram as mesmas três datas; a saída mostrou a primeira com `-03:00`.
- **`--reprocess-behavior completed`.** O padrão pula data que já tem execução.
- **`--max-active-runs 1`.** Um dia por vez contra a réplica.
- **Bronze idempotente antes.** Sem ele, o reprocesso dobra os três dias.

Confirmado o ensaio, rode o mesmo comando sem `--dry-run`.

**Interpretação**

Cada data lógica é o início da janela. 23/10 às 03:00 UTC é meia-noite do dia 23 em Brasília, e a janela vai até a meia-noite do dia 24. No laboratório, as execuções de datas lógicas 22 e 23 às 03:00 UTC cobriram exatamente os dias locais 22 e 23.

Depois, confira a gold e o registro de carga dos três dias. A diretoria vai perguntar se o número de sexta a domingo está certo. O ensaio responde antes de você gravar.

**Verificação do código deste capítulo**

- Código e saídas dos Exercícios 3 a 7 e janelas citadas na Interpretação: nível 3. Executados em 2026-10-29, em ambiente descartável, com a imagem `apache/airflow:3.3.2` (Python 3.13.15), LocalExecutor e Postgres `16.15-alpine`. Os dois SQL do bronze do Exercício 7 são os arquivos do laboratório, rodados pelo serviço `runner` (imagem `python:3.13.15-alpine3.24`) com `python scripts/pipeline.py --dia 2026-10-20` repetido, nos modos idempotente e ingênuo; a consulta de cópias rodou por `psql` logo depois. A primeira versão da dependência do Exercício 6 gerou as saídas da falha; a corrigida é a da Dag `registro_de_carga`, rodada por `airflow dags unpause` e `airflow dags trigger`, e passa em `ruff check --select AIR,E,F,W --preview` e `ruff format --check`, com ruff 0.12.12. Os demais comandos que provaram: `airflow dags trigger loja_ingenua` com a queda simulada; `airflow backfill create` nas Dags `loja_ingenua` e `loja_idempotente`, duas vezes cada; e os valores de data impressos pelas Dags das 22h e da meia-noite de Brasília.
- Agenda do mini-desafio: a da Dag `datas_dia_brasilia` do laboratório, nível 3, na mesma execução.
- Ensaios do mini-desafio: nível 3 no `--dry-run`. Executados em 2026-10-29 com Airflow 3.3.2 instalado por `uv` em Python 3.12.3, banco SQLite novo, sem execuções anteriores. Comando que provou: `airflow backfill create --dag-id datas_dia_brasilia ... --dry-run`, com as quatro janelas citadas. O reprocesso de verdade com esses limites não foi executado.
- Checagem do Exercício 8: nível 2, em 2026-10-29. A Dag da loja com a checagem ligada passou em `ruff check --select E,F,W,I,B,UP --line-length 120` e `ruff format --check --line-length 120`, com ruff 0.12.12, os mesmos do laboratório. Carregou sem erro de importação no Airflow 3.3.2, com providers postgres 7.0.2 e common-sql 2.1.1, e o grafo saiu com `checar_bronze` depois de `bronze` e antes de `silver`. Numa Dag mínima, só com a mesma checagem e a mesma agenda, que passou em `ruff check --select AIR,E,F,W --preview` e `ruff format --check`, o `airflow tasks render` mostrou as duas consultas com o dia 2026-10-20 para a data lógica 2026-10-21 às 09:00 UTC. Não rodou contra o banco.

#### 15. Rubrica de validação da aprendizagem

Como saber, na call, se o mentorado entendeu orquestração ou só decorou o vocabulário? A rubrica responde com evidência que dá para observar. Cada critério tem três níveis: insuficiente, suficiente e excelente. O mentor não pergunta "você entendeu?". O mentor pede para ver.

Vale uma regra de leitura. Suficiente já sustenta uma entrega real. Excelente é quem prova o que afirma, com saída na tela.

| Critério | Insuficiente | Suficiente | Excelente |
|---|---|---|---|
| Degrau: à mão, cron ou orquestrador | Automatiza tudo de saída ou nunca automatiza. | Cita os sinais que a mentoria usa: frequência, número de passos, necessidade de alerta e de nova tentativa, e entrega recorrente. | Mostra o custo e o risco do degrau seguinte. |
| Orquestração ou agendamento | Chama o cron de orquestrador. | Explica que o agendador dispara e o orquestrador guarda ordem, estado e histórico. | Mostra na Dag a dependência que o cron não resolveria. |
| Leitura da origem | Consulta a produção direto. | Lê a réplica só leitura. | Prova que o usuário de leitura, com GRANT só de SELECT, não grava nem depois de `BEGIN READ WRITE` (`permission denied`); sabe que ligar só o `default_transaction_read_only` não segura a escrita. |
| Dependência | Tarefas soltas, sem ordem declarada. | Declara a ordem e explica por que a carga espera a origem. | Derruba uma tarefa e mostra a seguinte em `upstream_failed`, ou acha no grafo uma dependência mal declarada que a nova tentativa escondeu. |
| Idempotência | Reexecuta e não confere o resultado. | Explica por que a carga sobrescreve em vez de acumular. | Prova com duas reexecuções que a contagem não muda. |
| Nova tentativa e alerta | Não sabe que, no padrão do Airflow 3.3.2, a nova tentativa vem desligada (zero novas tentativas: a tarefa roda uma vez e, se falhar, não repete). | Configura nova tentativa com espera e sabe quem recebe o aviso. | Separa falha que vale repetir de falha que precisa de gente. |
| Datas e fuso | Grava a carga pelo `ds` sem perceber que ele é a data em UTC (na agenda cron padrão, sem `interval`, a carga das 22h de Brasília cai na partição do dia seguinte). | Sabe que o fuso padrão do Airflow é UTC, três horas à frente de Brasília, e que data sem fuso é lida em UTC; por isso declara o fuso no `start_date`. | Reprocessa datas passadas com hora e fuso explícitos e mostra qual dia local cada execução leu; sabe que, sem `interval`, a janela de dados tem duração zero. |
| Registro de carga | Só olha se ficou verde. | Grava quando rodou, se foi agendada ou manual e quantas linhas. | Usa o registro para achar uma falha silenciosa e faz a carga falhar com alerta quando a contagem repete a do ciclo anterior. |

No critério do degrau, começar à mão é caminho válido. O insuficiente não é rodar à mão no começo, é não saber dizer quando subir de degrau.

##### 15.1 Como aplicar na call

Para o gestor, o critério de idempotência pesa mais. É ele que responde "posso mandar rodar de novo sem medo?".

Vamos ver como fica a evidência excelente de idempotência. No laboratório do capítulo 13, a versão idempotente da carga apaga o dia e insere de novo, na mesma transação. Rodada duas vezes à mão para o mesmo dia, ela gravou o mesmo resultado (trecho da saída):

```text
$ docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20 2>&1 | grep resultado
  resultado: bronze=4 silver=4 receita_paga=430.90
[saída: 0]
$ docker compose run --rm -T runner python scripts/pipeline.py --dia 2026-10-20 2>&1 | grep resultado
  resultado: bronze=4 silver=4 receita_paga=430.90
[saída: 0]
```

Nível 3, executado com saída capturada. Comando: o de cima, duas vezes. Versão: PostgreSQL 16.15 e Python 3.13.15 (imagem `python:3.13.15-alpine3.24`), sem Airflow neste degrau. Data: 2026-10-29. Dois backfills seguidos do mesmo período, no Airflow 3.3.2 (imagem `apache/airflow:3.3.2`, mesmo digest de `apache/airflow:3.3.2-python3.13`, a tag que a apostila fixa), também deixaram esse dia em 4 pedidos e 430,90 na tabela final.

O contraste é a versão ingênua, que só faz INSERT, sem chave. Com uma queda simulada logo depois de gravar, a nova tentativa gravou tudo de novo, a execução terminou verde e a tabela final dobrou (trecho da saída):

```text
$ docker compose --profile airflow exec -T airflow-scheduler airflow dags trigger loja_ingenua -l 2026-10-21T09:00:00+00:00 -r retry_ingenuo -c '{"simular_queda": true}' -o plain
$ docker compose exec -T postgres psql -U dw -d dw -c 'SELECT * FROM gold.vendas_por_dia;'
    dia     | pedidos | pedidos_pagos | receita_paga 
------------+---------+---------------+--------------
 2026-10-20 |       8 |             4 |       861.80
(1 row)
```

A data lógica 2026-10-21 às 09:00 UTC é a execução das 6h de Brasília, e a Dag da loja carrega o dia anterior; por isso a linha do gold é do dia 20.

Nível 3, executado com saída capturada. Comandos: os dois de cima, em sequência. Na execução, o `psql` levava um segundo `-c` com a consulta ao registro de carga, cortado aqui junto com a saída dele, e a saída do disparo foi omitida. Versão: Airflow 3.3.2, imagem `apache/airflow:3.3.2` (mesmo digest de `apache/airflow:3.3.2-python3.13`), Python 3.13.15, PostgreSQL 16.15. Data: 2026-10-29. Antes de disparar, as tabelas do laboratório foram esvaziadas, então os 8 pedidos são 4 gravados duas vezes.

O equívoco comum é aceitar o print de uma execução verde como prova. Verde mostra que rodou, não mostra que rodar de novo é seguro. Peça a segunda execução e a contagem.

#### 16. Erros comuns e como corrigir

"Deu erro. Por onde eu começo?" Pelo sintoma. Erro comum, aqui, é o que o laboratório
mostrou acontecer, com a mensagem copiada da tela, ou o que a documentação oficial aponta como armadilha;
a nota abaixo diz qual é qual. Cada tabela é um momento do fluxo da nossa rede de
lojas. Ache a linha pelo que você vê, leia a causa e corrija. E guarde uma regra: verde não é
certo.

> Verificação: mensagens e comandos no nível 3, observados em 2026-10-29 na imagem
> `apache/airflow:3.3.2-python3.13`, mesmo digest de `3.3.2`, em Linux e em Windows 11 com WSL2 e
> Docker Engine. A mensagem sai no idioma do sistema: `Permission denied` vira `Permissão negada`.
> O `.gitattributes` do repositório, com `*.sh text eol=lf`, está no nível 3 no Git 2.55.0 do Linux:
> num clone com `core.autocrlf=true`, o `.sh` ficou com LF e um `.txt` virou CRLF; no Git for
> Windows, não foi testado. Ficam no nível 1, conferidos na documentação: o `start_date` com `pendulum`
> (página de fuso, nas fontes), o aviso de versão da Dag, o sensor, o `dag_run.logical_date`, o
> callback e o health.

##### 16.1 Antes da primeira carga: subir o ambiente

"Nada sobe. É a minha máquina?" Muitas vezes é: nenhum destes erros é defeito do Airflow.

| Sintoma | Causa | Correção |
|---|---|---|
| `/usr/bin/env: “bash\r”`, saída 127, sem `.env` | Script com fim de linha do Windows (CRLF) | Clone de dentro do WSL, cujo Git não converte; no repositório, `*.sh text eol=lf` no `.gitattributes` |
| `/bin/sh^M: bad interpreter` no Postgres; depois, `Skipping initialization` e nada do banco `loja` | Script de inicialização em CRLF; com o volume criado, o Postgres não roda o script de novo | Converta para LF e apague o volume: `docker compose down --volumes --remove-orphans`. O `pg_isready` não pega esse caso |
| `Permission denied` ao criar ou editar Dag; `dags/` com dono `50000:0` | `AIRFLOW_UID` fixo em 50000, como num runbook antigo | Apague esse `.env`, rode o `preparar.sh`, que grava `AIRFLOW_UID=$(id -u)`, e suba de novo: o `airflow-init` devolve `dags/` e `logs/` ao seu usuário |
| `df -h` no WSL mostrando `205G` livres (cerca de 205 GiB) e o C: com pouco mais de 2 GB | O disco do WSL é o arquivo `ext4.vhdx`, no C:; o `df` mede o disco virtual, cujo tamanho máximo não depende do espaço que sobra no C: | Meça com `Get-PSDrive C` no PowerShell e libere espaço antes de baixar a imagem, que ocupa cerca de 2,3 GB em disco depois de extraída (capítulo 0) |
| Ler arquivo fica de 120 a 170 vezes mais lento | Projeto em `/mnt/c` (medido com a opção `metadata` ligada no `/mnt/c`, que não é o padrão; sem ela, o número não foi medido) | Clone no home do Linux; nas Dags pequenas do laboratório, o Airflow não mostrou diferença de tempo |

**O equívoco comum**

Copiar `AIRFLOW_UID=50000` porque a documentação cita o número. Ela cita
para outros sistemas. No Linux vale o seu usuário, e no teste o WSL se comportou como Linux.

##### 16.2 Ao escrever a Dag da loja

"Copiei um tutorial e deu erro antes de rodar."

| Sintoma | Causa | Correção |
|---|---|---|
| `TypeError: DAG.__init__() got an unexpected keyword argument 'schedule_interval'` | O Airflow 3 removeu `schedule_interval` | `schedule=`, como `schedule="0 6 * * *"` na Dag da loja |
| `ModuleNotFoundError` em `python_operator`, `bash_operator` ou `PostgresOperator` | Caminhos do Airflow 2 | `airflow.sdk` e providers (capítulo 12) |
| Dag processor avisa que a versão da Dag não para de crescer | `start_date=datetime.now()` muda a cada leitura | `pendulum.datetime(2026, 10, 15, tz="America/Sao_Paulo")` |
| Dag nova não aparece | Varredura de arquivo novo a cada 300 s | Espere até 5 minutos; o laboratório usa 30 s |
| `UndefinedTable` na primeira tentativa da contagem, sucesso na segunda, alerta falso com 5 linhas em vez de 7 | A contagem não dependia da carga | `carregar_pedidos_tratados >> linhas`, e leia o log de cada tentativa |

**O equívoco comum**

Achar que a nova tentativa resolveu. Esse erro de ordem foi real, e a
segunda tentativa o escondeu. O orquestrador executa o grafo que você declarou.

##### 16.3 Na carga do dia

"Ficou tudo verde. Por que a receita dobrou?" A Dag da loja roda às 6h de Brasília e carrega o
dia anterior. Nenhum destes erros fica vermelho na hora.

| Sintoma | Causa | Correção |
|---|---|---|
| Receita do dia de 430,90 para 861,80 | INSERT sem chave: a nova tentativa, ou a reexecução à mão, grava o dia de novo | Apague o dia e insira na mesma transação, ou UPSERT pela chave |
| Zero linhas no bronze | Falha silenciosa: ninguém confere a contagem | Registro de carga e tarefa que falha quando a contagem repete (capítulo 9); uma checagem de zero linhas segue a mesma ideia (não verificado: essa checagem não foi implementada no laboratório) |
| Sensor há dias segurando vaga de execução (slot) | O modo padrão, poke, ocupa a vaga; o tempo limite padrão é de 7 dias | `mode="reschedule"` e tempo limite explícito; a versão adiável exige o triggerer, que o compose leve não sobe |

O conserto da primeira linha é o bronze que apaga e regrava o dia, o mesmo SQL da seção 6.2.

> Verificação: nível 3, Postgres 16.15. `python scripts/pipeline.py --dia 2026-10-20` duas vezes
> deu 430,90 nas duas; só com INSERT, 861,80 e 1.292,70, com saída 0. Na Dag, a nova tentativa
> deixou uma cópia de cada pedido. A queda foi simulada de propósito, depois do commit.

**O equívoco comum**

Ligar a nova tentativa antes de a carga ser idempotente. Na 3.3.2, sem
configuração, ela vem desligada (`default_task_retries` 0). Ligue quando rodar duas vezes der o
mesmo número.

##### 16.4 Nas datas: o fechamento das 22h e o reprocesso à mão

"Por que o dia 28 foi parar no 29? E por que o disparo à mão quebrou?"

| Sintoma | Causa | Correção |
|---|---|---|
| Carga do dia 28 na partição `dt=2026-10-29` | `ds` é a data lógica em UTC; 22h do dia 28 em Brasília já é dia 29 em UTC | `CronTriggerTimetable("0 0 * * *", timezone="America/Sao_Paulo", interval=timedelta(days=1))` deu `ds=2026-10-28` (capítulo 8) |
| `UndefinedError: 'ds' is undefined` | Disparo sem data lógica (CLI sem `-l`, API com `logical_date: null`) não tem `ds` nem janela | `airflow dags trigger datas_cron_puro -l 2026-10-20T00:00:00+00:00` deu `ds=2026-10-20`. Com `-l`, o `ds` segue a data pedida, mas pela CLI o intervalo de dados continua ancorado no disparo; para reprocessar um dia, use backfill, ou leia `dag_run.logical_date` em vez do intervalo |

**O equívoco comum**

Testar só à mão e supor que a execução agendada recebe o mesmo contexto.

##### 16.5 Ao vigiar a carga

"Como sei que o alerta funciona e que o Airflow está vivo?"

| Sintoma | Causa | Correção |
|---|---|---|
| Marcou falha na interface e o alerta não chegou | Callback só roda quando o worker muda o estado | Teste com falha real; erro no callback vai para o log do Dag processor, fora da interface por padrão |
| `/api/v2/monitor/health` responde 200 com o scheduler doente | O 200 só diz que a chamada deu certo | Leia o `status` de cada componente; o scheduler fica `unhealthy` após 30 s sem sinal |
| `No alive jobs found`, saída 1, scheduler saudável | `$HOSTNAME` expande no bash da sua máquina | `docker compose exec airflow-scheduler bash -c 'airflow jobs check --job-type SchedulerJob --hostname "$HOSTNAME"'` |

**O equívoco comum**

Vigiar pelo código HTTP. Um 200 não é um scheduler vivo.

Na dúvida, volte ao registro de carga: quando rodou, se foi agendada ou manual, quantas linhas.
É nele que aparecem a contagem dobrada, o zero e a contagem fora de ordem, desde que alguém, ou
uma checagem, olhe para ele. A receita dobrada apareceu na consulta do gold.

#### 17. Plano de continuidade

"Terminei. E agora, estudo o quê?" O plano de continuidade é o próximo passo de cada perfil, ligado ao que vem depois na trilha.

##### 17.1 O próximo passo por perfil

| Se você | Próximo passo |
|---|---|
| quer só entender do que se trata | Guarde a frase guia: o orquestrador não é o código de limpeza, é quem roda o código. |
| gerencia e quer decidir | Leve ao time as perguntas do capítulo 11. |
| está começando na área | Refaça o laboratório sozinho. Se o medo é o SQL da silver, isso é Modelagem e transformação. |
| já trabalha com dados | Aprofunde o Airflow no laboratório desta apostila e, depois, no módulo da trilha dedicado a ele. Se o que falta é o SQL da silver, isso é Modelagem e transformação. |
| é engenheiro e mira o próximo nível | Produção e a versão 3.4, na seção 17.3. |

Para quem está começando: se o laboratório não subiu, volte à preparação do ambiente, no capítulo 13, antes de seguir. No Windows, o pré-requisito é espaço livre no disco físico onde mora o WSL ou o Docker Desktop, em geral o C:, e não o que o `df` do Linux mostra.

##### 17.2 O medo da silver é assunto de Modelagem e transformação

"E o SQL da silver, quem me ensina?" O gerente de TI do nosso caso tinha esse medo: nulos, colunas redundantes, datas, fuso, histórico do preço. Nada disso é orquestração. A Dag roda esse SQL na ordem, com a nova tentativa e o alerta que você configurar. Escrever o SQL, isso é Modelagem e transformação.

Guardar cada versão do preço, com início e fim de vigência, é a técnica chamada SCD tipo 2; o snapshot do dbt a implementa com `dbt_valid_from` e `dbt_valid_to`. Cabe à orquestração rodar a foto todo dia, no horário e no fuso certos, com alerta, porque o que mudou entre duas fotos não volta. O CDC, que lê o log do banco, é assunto de ingestão, não de orquestração.

O equívoco comum é achar que precisa dominar a silver antes de orquestrar. Escreva o SQL à mão. Quando a entrega virar recorrente, ele entra na Dag.

##### 17.3 Para o engenheiro: produção e a versão 3.4

"O laboratório vai para produção?" Não. O compose oficial serve para aprender, sem garantias de segurança de produção. Para produção, a documentação recomenda Kubernetes com o pacote oficial de instalação, o Helm chart.

A 3.4.0 está em versão candidata (release candidate) desde 2026-10-28, prevista para 2026-11-02. O que muda:

- Exige Python 3.11 ou mais. No Ubuntu 22.04, o `python3` padrão é o 3.10.6. Quem instala por pip ou uv num 22.04 sem trocar o Python fica na 3.3; pelo Docker, como no laboratório, o problema não existe.
- O psycopg3 vira o driver padrão do banco de metadados; o compose oficial troca `postgresql+psycopg2` por `postgresql+psycopg`. O `docker-compose.yaml` do laboratório (imagem 3.3.2) usa psycopg2. Por isso o compose tem de ser da mesma versão da imagem: ao subir para a 3.4, troque os dois juntos. Não verificado: o laboratório não foi testado na 3.4.
- Dag disparada por um dado (asset) cria uma execução por evento; `batch_asset_events=True` mantém o lote.
- Chega, experimental, a escrita da Dag inteira fora do Python, em TypeScript, Go, Java e YAML nativo; tarefas em Java e Go já existiam, experimentais, desde a 3.3.

O equívoco comum é trocar a tag da imagem e descobrir a mudança em produção. Leia as notas, teste num ambiente descartável e leve ao time a data da troca.

#### 18. Glossário

Leu um termo e travou? Volte aqui. Cada termo tem uma frase, na mesma grafia usada nos capítulos. Termo em inglês aparece na grafia usada nos capítulos e, quando o texto usa tradução, ela vem junto.

Um exemplo do formato: idempotência quer dizer que rodar de novo dá o mesmo resultado de rodar uma vez. Se a carga de ontem roda duas vezes e a contagem dobra, ela não é idempotente.

##### O que é orquestrar

- **Orquestração**: executar um fluxo definido de passos, na ordem, com estado, nova tentativa e histórico.
- **Orquestrador**: quem roda o código na ordem certa e guarda o estado; não é o código de limpeza.
- **Agendador**: ferramenta que dispara comandos por horário (alguns também por evento do sistema), como o cron e o Agendador de Tarefas do Windows; não guarda o estado do fluxo nem resolve a ordem entre passos.
- **cron**: agendador do Unix, uma lista de comandos com horários; dispara e esquece.

##### Peças do Airflow

- **Dag**: grafo dirigido sem ciclo de tarefas; no Airflow, a definição do fluxo.
- **Tarefa (task)**: um passo da Dag, criado a partir de um operador, de um sensor ou de uma função Python com `@task`.
- **Operador**: modelo de tarefa, como o que executa SQL num banco.
- **Sensor**: operador que só espera uma condição externa.
- **Dependência**: aresta do grafo; por padrão, uma tarefa só começa depois que todas as anteriores terminam com sucesso.
- **Pool**: limite de tarefas simultâneas contra um mesmo sistema.
- **Scheduler**: componente do Airflow que decide o que roda e quando, respeitando as dependências da Dag; não é o agendador do degrau 2.
- **Dag processor**: componente do Airflow 3 que lê os arquivos das Dags.
- **Executor**: o mecanismo que roda as tarefas, configurado no scheduler e rodando dentro do processo dele; o padrão, `LocalExecutor`, roda cada tarefa como subprocesso do scheduler.
- **Banco de metadados**: onde o orquestrador guarda execuções, estados e histórico.
- **XCom**: canal do Airflow para passar pouco dado entre tarefas; nunca a tabela inteira.
- **Connection**: credencial e endereço de um sistema externo, guardados fora do código da Dag.

##### Execução e tempo

- **Execução da Dag (Dag run)**: uma instância da Dag no tempo, com estado próprio.
- **Estado**: situação de cada tarefa numa execução, como na fila, rodando, sucesso, falha ou aguardando nova tentativa.
- **Disparo por horário**: execução criada pela agenda da Dag.
- **Disparo por evento**: execução criada quando uma tarefa atualiza um dado (asset) e termina com sucesso; desde o Airflow 3.0 também há disparo por evento externo.
- **Data lógica**: a data a que uma execução se refere; nem sempre igual ao momento em que roda.
- **Timetable**: a regra que transforma a agenda em execuções e, quando houver, janelas de dados.
- **Janela de dados**: o intervalo de tempo que uma execução deve processar; no Airflow 3, uma agenda em cron tem janela de duração zero, a menos que você declare `interval=` no timetable.
- **UTC**: tempo universal coordenado; fuso padrão do Airflow e três horas à frente de Brasília.
- **Catchup**: criar sozinho as execuções perdidas desde a data de início; desligado por padrão no Airflow 3.
- **Reprocessamento de datas passadas (backfill)**: criar execuções para dias que já passaram.

##### Quando dá errado

- **Nova tentativa (retry)**: rodar de novo uma tarefa que falhou; no Airflow 3.3.2, o padrão é zero tentativas, e você liga na Dag ou na tarefa.
- **Backoff**: esperar cada vez mais entre uma tentativa e outra.
- **Jitter**: um sorteio na espera entre tentativas, para elas não chegarem juntas.
- **Alerta**: aviso a uma pessoa quando algo falha; no Airflow, por callback ou notifier.
- **Callback**: função que o Airflow chama quando o estado de uma tarefa muda, como `on_failure_callback`.
- **Notifier**: notificador pronto que entra no lugar da função de callback.
- **Tarefa vigia (watcher)**: tarefa a jusante de todas as outras, com `TriggerRule.ONE_FAILED`, para a execução não terminar verde com uma falha no meio.
- **Trabalho penoso (toil)**: trabalho manual, repetitivo, automatizável, tático, sem valor duradouro e que cresce junto com o serviço.
- **Falha silenciosa**: carga que termina com sucesso e não traz dado, ou traz dado errado.
- **Idempotência**: rodar de novo dá o mesmo resultado de rodar uma vez.
- **UPSERT**: inserir ou atualizar pela chave, numa operação só.
- **Registro de carga**: tabela com cada carga, dizendo quando rodou, se foi agendada ou manual e quantas linhas trouxe.

##### Dado e banco

- **Réplica só leitura**: cópia do banco de produção que aceita consulta e não aceita escrita.
- **Bronze, silver e gold**: camadas da arquitetura medalhão, com dado cru, validado e enriquecido, pronto para o negócio; prática recomendada, não obrigatória.
- **CDC**: captura de mudanças; leva cada alteração da origem para outro lugar. Ferramentas de replicação como o AWS DMS e o Debezium fazem isso lendo o log de transações do banco de origem.
- **SCD tipo 1**: sobrescrever o valor e perder o histórico.
- **SCD tipo 2**: guardar cada versão de um valor com início e fim de vigência.

O equívoco comum é decorar o glossário antes de rodar a primeira Dag. Vamos pelo caminho inverso: rode, veja o termo na tela e volte aqui para fixar.

#### Referências

De onde veio cada afirmação desta apostila? Daqui. Referência é a documentação oficial que você abre para conferir o que leu. Memória não conta como fonte, nem a nossa.

O Airflow muda rápido. Um exemplo: no Airflow 3 o catchup vem desligado, e material escrito antes dizia que vinha ligado. Outro: o `schedule_interval` do Airflow 2 foi removido no 3. Por isso cada linha abaixo traz URL e data de consulta. Se a data ficou velha, confira de novo antes de repetir a afirmação.

Vamos ver como usar esta lista na prática:

1. Achou uma afirmação na apostila que parece estranha? Procure o tema abaixo.
2. Abra a URL e confira se a doc ainda diz o mesmo.
3. Mudou? Avise o mentor. Conteúdo errado publicado como certo é pior que conteúdo ausente.

O equívoco comum é confiar no primeiro tutorial que aparece na busca. Tutorial escrito para o Airflow 2 pode ensinar padrões que o 3 removeu, como `schedule_interval`, SubDAG, SLA e `execution_date`.

##### Documentação oficial principal

Todas consultadas em 2026-10-29: Airflow na versão 3.3.2 e PostgreSQL na 16.

- Apresentação do Airflow. https://airflow.apache.org/docs/apache-airflow/3.3.2/index.html
- Conceitos centrais. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/overview.html
- Referência de configuração. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- Execução da Dag (Dag run) e catchup. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/dag-run.html
- Reprocessamento de datas passadas (backfill). https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/backfill.html
- Boas práticas. https://airflow.apache.org/docs/apache-airflow/3.3.2/best-practices.html
- Fuso horário. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/timezone.html
- Timetable. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/timetable.html
- Migração para o Airflow 3. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/upgrading_to_airflow3.html
- Notas de versão. https://airflow.apache.org/docs/apache-airflow/3.3.2/release_notes.html
- Docker Compose oficial. https://airflow.apache.org/docs/apache-airflow/3.3.2/howto/docker-compose/index.html
- UPSERT no PostgreSQL. https://www.postgresql.org/docs/16/sql-insert.html

#### Fontes verificadas (2026-10-29)

Uma linha por afirmação factual que sustenta os capítulos, agrupadas por fonte. A data de consulta de todas é 2026-10-29.

##### Apache Airflow 3.3.2

- O Airflow é uma plataforma para orquestrar fluxos em lote, com início e fim claros, disparados por tempo ou por evento. https://airflow.apache.org/docs/apache-airflow/3.3.2/index.html
- Fluxo como código traz versionamento, trabalho em equipe e teste; pela interface se dispara Dag, lê log, faz backfill e roda de novo só as tarefas que falharam. https://airflow.apache.org/docs/apache-airflow/3.3.2/index.html
- A seção "Why not Airflow?" diz que, para quem prefere clicar a programar, ele talvez não seja a melhor escolha. https://airflow.apache.org/docs/apache-airflow/3.3.2/index.html
- A Dag não se importa com o que acontece dentro das tarefas, só com como executá-las: ordem, tentativas, tempo limite. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/dags.html ; https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/overview.html
- O termo vem do grafo dirigido acíclico, mas o sentido no Airflow foi além da estrutura de dados, e por isso a documentação adotou "Dag". https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/dags.html
- A Dag define as dependências e, com elas, a ordem; por padrão, uma tarefa espera todas as anteriores terminarem com sucesso. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/overview.html
- Operadores e sensores são modelos, e chamá-los numa Dag cria uma tarefa; `@task` empacota uma função Python como tarefa. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/overview.html
- Sensor é o operador que só espera um evento externo. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/overview.html
- Peças de uma instalação: scheduler, Dag processor, API server e banco de metadados; o executor é propriedade de configuração do scheduler e roda dentro do processo dele. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/overview.html
- Passar o retorno de uma tarefa para outra define a dependência e leva o valor por XCom; decorators e `DAG` vêm de `airflow.sdk`, e os operadores Python, do provider standard. https://airflow.apache.org/docs/apache-airflow/3.3.2/tutorial/taskflow.html
- Caminho ideal de uma instância de tarefa (`none`, `scheduled`, `queued`, `running`, `success`) e os estados `up_for_retry` e `upstream_failed`, entre outros. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/tasks.html
- `AirflowFailException` marca a tarefa como falha e ignora as tentativas restantes; as políticas de nova tentativa decidem entre RETRY, FAIL e DEFAULT e não passam do máximo configurado. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/tasks.html
- Dag run é uma instância da Dag no tempo; o estado da execução vem das tarefas folha, e uma folha com `all_done` pode deixar a execução em sucesso com falha antes dela. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/dag-run.html
- Catchup cria uma execução por intervalo não executado; limpar uma tarefa a faz rodar de novo, pela interface ou por `airflow tasks clear`. A mesma página ainda explica datas pelo modelo de intervalo e manda disparar com `-e`, o que não vale para a 3.3.2. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/dag-run.html
- XCom serve para pouco dado, nunca para a tabela inteira ou um dataframe; é limpo a cada nova tentativa e não guarda estado entre tentativas. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/xcoms.html
- O `LocalExecutor` roda as tarefas como subprocessos do scheduler, limitados pelo `parallelism`; em contêiner isso pode parecer memória alta do scheduler, e a documentação manda ajustar o `parallelism` ao limite do contêiner. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/executor/local.html
- Padrões de configuração: executor `LocalExecutor`, `parallelism` 32, `dags_are_paused_at_creation` True, `catchup_by_default` False e `default_timezone` UTC. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- O padrão do Airflow 3 é não tentar de novo (`default_task_retries` 0, ajustável na Dag ou na tarefa), e nenhuma tarefa tem tempo limite (`default_task_execution_timeout` vazio). https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- `create_cron_data_intervals` vem False, e a agenda cron vira `CronTriggerTimetable`. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- Sem limite, até 16 execuções da mesma Dag rodam juntas (`max_active_runs_per_dag`). https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- O Dag processor procura arquivos novos a cada 300 s (`refresh_interval`), e `min_file_process_interval` vale 30 s. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- O tempo limite padrão do sensor é de 604800 s, 7 dias (`[sensors] default_timeout`), e `[operators] default_deferrable` vem false. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- Desde a 3.2.0, `dag_version_inflation_check_level` vem em `warning` e avisa sobre versões infladas da Dag. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html
- A opção `rerun_with_latest_version` está na referência de configuração e chegou na 3.3.0. https://airflow.apache.org/docs/apache-airflow/3.3.2/configurations-ref.html ; https://airflow.apache.org/docs/apache-airflow/3.3.2/release_notes.html
- O Airflow guarda datas em UTC por dentro e no banco, e `default_timezone` vem `utc`, o recomendado; mesmo num fuso só, é boa prática guardar dado em UTC. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/timezone.html
- Data sem fuso recebe o fuso padrão, e o `start_date` deve levar fuso, criado com `pendulum`; cron com fuso segue o horário local. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/timezone.html
- Templates entregam datas com fuso, sem converter para o horário local, e cabe à Dag tratar isso; a página diz, em dois trechos, que a interface mostra UTC. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/timezone.html
- O timetable de disparo não tem janela de dados, e início e fim são iguais; com `interval=`, a janela tem essa duração e termina no disparo; com catchup desligado, os dias do período pausado não rodam. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/timetable.html
- Na migração para o 3, quem depende de `data_interval_start` e `data_interval_end` pode ligar `create_cron_data_intervals=True` antes do upgrade ou declarar `interval=`; mudar a configuração depois de existirem execuções no 3 pula uma execução agendada; a janela do disparo manual depende do timetable e do caminho do disparo. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/upgrading_to_airflow3.html
- `ds` é a data lógica da execução no formato AAAA-MM-DD e só existe quando a execução tem data lógica. https://airflow.apache.org/docs/apache-airflow/3.3.2/templates-ref.html
- `start_date` dinâmico confunde o agendamento: no Airflow 3 ele gera versão nova da Dag a cada leitura do arquivo; a correção é data fixa. https://airflow.apache.org/docs/apache-airflow/3.3.2/faq.html
- O FAQ ainda explica `ds` pelo modelo de intervalo e diz que a agenda padrão é de um dia. https://airflow.apache.org/docs/apache-airflow/3.3.2/faq.html
- Uma Dag pode rodar quando uma tarefa atualiza um dado (asset), e o asset só é marcado como atualizado se a tarefa terminar com sucesso. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/asset-scheduling.html
- O disparo por evento externo existe desde a 3.0. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/event-scheduling.html
- Backfill cria execuções de datas passadas e não faz sentido sem agenda por tempo; com catchup ligado, o scheduler cria uma execução para cada intervalo não executado. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/backfill.html
- O backfill tem os comportamentos de reprocessamento `none`, `failed` e `completed`; execução ainda em running ou queued não ganha outra, qualquer que seja a opção; o `max_active_runs` do backfill vale à parte do da Dag. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/backfill.html
- O backfill tem ensaio com `--dry-run`, que imprime as datas consideradas. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/backfill.html
- Só um backfill fica aberto por Dag: um segundo pedido logo depois foi recusado com a mensagem "There can be only one running backfill per Dag". Executado em ambiente descartável, Airflow 3.3.2, 2026-10-29.
- `airflow backfill create` tem `--from-date` e `--to-date` como início e fim inclusivos, `--dry-run`, `--max-active-runs` e `--reprocess-behavior` com padrão `none`; `airflow dags trigger` aceita `-l/--logical-date`. https://airflow.apache.org/docs/apache-airflow/3.3.2/cli-and-env-variables-ref.html
- `airflow dags test` executa uma execução da Dag para uma data lógica. https://airflow.apache.org/docs/apache-airflow/3.3.2/cli-and-env-variables-ref.html
- Pacotes de Dag versionados (Git) e não versionados (local, S3, GCS); ao limpar, o padrão é rodar a versão original, e no backfill, a mais recente. https://airflow.apache.org/docs/apache-airflow/3.3.2/administration-and-deployment/dag-bundles.html
- A tarefa é tratada como transação, com o mesmo resultado a cada reexecução; INSERT numa reexecução pode duplicar linhas e dá lugar ao UPSERT. https://airflow.apache.org/docs/apache-airflow/3.3.2/best-practices.html
- Gravar numa partição específica, com `data_interval_start` como partição, nunca o dado mais recente; `now()` fica fora de cálculo crítico. https://airflow.apache.org/docs/apache-airflow/3.3.2/best-practices.html
- Não guardar arquivo no disco local entre tarefas, porque a seguinte pode rodar em outro servidor; dado grande vai para armazenamento remoto, com o caminho no XCom. https://airflow.apache.org/docs/apache-airflow/3.3.2/best-practices.html
- Checagens dentro da própria Dag e tarefa vigia com `TriggerRule.ONE_FAILED`, a jusante de todas as outras. https://airflow.apache.org/docs/apache-airflow/3.3.2/best-practices.html
- Nada de banco, rede ou cálculo pesado no topo do arquivo da Dag; `Variable.get` no topo e o template `{{ var.value.<nome> }}`; teste de carga com `python` e homologação parametrizada. https://airflow.apache.org/docs/apache-airflow/3.3.2/best-practices.html
- O alerta vem de cinco callbacks, que aceitam notifier no lugar da função; marcar estado pela interface ou pela linha de comando não dispara callback; erro de callback vai para o log do Dag processor, fora da interface por padrão. https://airflow.apache.org/docs/apache-airflow/3.3.2/administration-and-deployment/logging-monitoring/callbacks.html
- Deadline Alerts são novos na 3.1, devem ser tratados como experimentais e chamam um callback quando o prazo estoura. https://airflow.apache.org/docs/apache-airflow/3.3.2/howto/deadline-alerts.html
- O código HTTP de `/api/v2/monitor/health` não indica saúde; o campo `status` de cada componente indica, e o scheduler fica `unhealthy` depois de 30 s sem heartbeat. https://airflow.apache.org/docs/apache-airflow/3.3.2/administration-and-deployment/logging-monitoring/check-health.html
- Pool serve para limitar tarefas simultâneas contra um sistema frágil; o `default_pool` começa com 128 vagas. https://airflow.apache.org/docs/apache-airflow/3.3.2/administration-and-deployment/pools.html
- No modo poke o sensor ocupa a vaga o tempo todo; no reschedule, só enquanto confere. https://airflow.apache.org/docs/apache-airflow/3.3.2/core-concepts/sensors.html
- Tarefa adiada não ocupa vaga, e a instalação precisa de ao menos um processo triggerer. https://airflow.apache.org/docs/apache-airflow/3.3.2/authoring-and-scheduling/deferring.html
- Senha fica em Connection, fora do código da Dag, e a Connection pode vir por variável de ambiente `AIRFLOW_CONN_{CONN_ID}`. https://airflow.apache.org/docs/apache-airflow/3.3.2/howto/connection.html
- O mascaramento é acionado por Connection e Variable; XCom não é mascarado. https://airflow.apache.org/docs/apache-airflow/3.3.2/security/secrets/mask-sensitive-values.html
- O Airflow 3 removeu SubDAG, SLA e `execution_date`; o SLA foi substituído por Deadline Alerts. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/upgrading_to_airflow3.html
- O Dag processor precisa ser iniciado à parte, mesmo em ambiente local (`airflow dag-processor`), e o webserver virou API server (`airflow api-server`). https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/upgrading_to_airflow3.html
- Caminhos de import antigos estão marcados para remoção numa versão futura. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/upgrading_to_airflow3.html
- O Airflow 3.0 removeu `schedule_interval` e `timetable` em favor de `schedule`, cujo padrão passou a ser `None`, e `catchup_by_default` passou a False. https://airflow.apache.org/docs/apache-airflow/3.3.2/release_notes.html
- A partir da 3.0, execução manual ou disparo pela API sem data lógica fica com `logical_date=None` e sem janela de dados. https://airflow.apache.org/docs/apache-airflow/3.3.2/release_notes.html
- As políticas de nova tentativa chegaram no Airflow 3.3.0. https://airflow.apache.org/docs/apache-airflow/3.3.2/release_notes.html
- As notas da 3.3.2 registram que a 3.3.0 trouxe SDKs de tarefa em Java e Go, experimentais, com a Dag e o agendamento ainda em Python. https://raw.githubusercontent.com/apache/airflow/3.3.2/RELEASE_NOTES.rst
- A 3.3.2 é a versão estável, publicada no PyPI em 2026-09-17. https://pypi.org/pypi/apache-airflow/json
- A linha 3 está em manutenção, sem data de fim; a linha 2 está em fim de vida desde 2026-04-22, e versão em fim de vida não recebe correção nem suporte. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/supported-versions.html
- O Airflow recomenda no mínimo 4 GB de memória; no Windows roda só por WSL2 ou contêiner Linux; produção só é suportada em Linux. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/prerequisites.html
- No Windows é obrigatório usar o WSL2, com os arquivos na home do Linux, não na montagem do Windows. https://airflow.apache.org/docs/apache-airflow/3.3.2/start.html
- Na instalação por imagem Docker, montagem, banco, schema, monitoramento e dimensionamento ficam com o usuário; o serviço gerenciado é para quem prefere tê-lo gerenciado e aceita pagar por isso. https://airflow.apache.org/docs/apache-airflow/3.3.2/installation/index.html
- O SQLite nunca deve ser usado em produção. https://airflow.apache.org/docs/apache-airflow/3.3.2/howto/set-up-database.html
- O Docker Compose oficial é para aprendizado, sem garantias de segurança de produção; pede ao menos 4 GB de memória para o Docker, 8 GB o ideal, e Compose v2.14.0 ou mais novo; para produção, a recomendação é Kubernetes com o Helm chart oficial. https://airflow.apache.org/docs/apache-airflow/3.3.2/howto/docker-compose/index.html
- No Linux, `AIRFLOW_UID=$(id -u)` vai no `.env`, senão os arquivos ficam com dono root; o valor 50000 serve para outros sistemas. https://airflow.apache.org/docs/apache-airflow/3.3.2/howto/docker-compose/index.html
- O compose oficial da 3.3.2 avisa, sem bloquear, abaixo de 10 GB de disco livre, 4000 MiB de memória ou 2 CPUs; checa o servidor de API por `/api/v2/monitor/health`; e usa `postgresql+psycopg2` na conexão do banco de metadados. https://airflow.apache.org/docs/apache-airflow/3.3.2/docker-compose.yaml
- A página da imagem Docker do Airflow cita Python 3.12 como padrão. https://airflow.apache.org/docs/docker-stack/index.html
- Como `"0 0 * * *"`, `"@daily"`, `"@hourly"` e `timedelta` viram timetable na 3.3.2. https://github.com/apache/airflow/blob/3.3.2/task-sdk/src/airflow/sdk/definitions/dag.py
- Os rótulos da interface para o reprocessamento (Missing Runs para `none`, Missing and Errored Runs para `failed`, All Runs para `completed`), que a página de backfill não declara, estão no formulário de backfill da 3.3.2. https://github.com/apache/airflow/blob/3.3.2/airflow-core/src/airflow/ui/src/constants/reprocessBehaviourParams.ts
- O botão Acionar preenche a data lógica com o instante atual e oferece janela inferida ou manual; os rótulos em português "Acionar", "Inferido da Data Lógica e do Timetable" e "Especificar Manualmente" estão no arquivo de tradução. https://github.com/apache/airflow/blob/3.3.2/airflow-core/src/airflow/ui/src/components/TriggerDag/TriggerDAGForm.tsx ; https://github.com/apache/airflow/blob/3.3.2/airflow-core/src/airflow/ui/public/i18n/locales/pt/components.json
- A interface toma o fuso padrão do navegador e guarda a escolha no armazenamento local; o seletor junta UTC, o fuso detectado e a lista IANA. https://github.com/apache/airflow/blob/3.3.2/airflow-core/src/airflow/ui/src/context/timezone/TimezoneProvider.tsx ; https://github.com/apache/airflow/blob/3.3.2/airflow-core/src/airflow/ui/src/layouts/Nav/TimezoneSelector.tsx

##### Providers e Task SDK do Airflow

Pacotes com versão própria, separada da versão do Airflow.

- `catchup` desligado por padrão e o significado de `max_active_runs` no `DAG`. https://airflow.apache.org/docs/task-sdk/stable/api.html
- O `SQLExecuteQueryOperator` do provider common-sql é o caminho atual para rodar SQL a partir da Dag e aceita `parameters` e `split_statements`, desligado por padrão. https://airflow.apache.org/docs/apache-airflow-providers-common-sql/stable/operators.html ; https://airflow.apache.org/docs/apache-airflow-providers-postgres/stable/changelog.html
- `PostgresOperator` saiu no provider postgres 6.0.0, e `MsSqlOperator`, no microsoft-mssql 4.0.0, os dois com indicação do `SQLExecuteQueryOperator`. https://airflow.apache.org/docs/apache-airflow-providers-postgres/stable/changelog.html ; https://airflow.apache.org/docs/apache-airflow-providers-microsoft-mssql/stable/changelog.html
- `SQLColumnCheckOperator`, `SQLTableCheckOperator`, `SQLValueCheckOperator` e `SQLThresholdCheckOperator`, com limites que podem ser número ou consulta SQL; provider common-sql na versão 2.4.0. https://airflow.apache.org/docs/apache-airflow-providers-common-sql/stable/operators.html
- O provider Amazon tem operadores para criar, iniciar, parar e apagar tarefas do DMS e um sensor que espera a tarefa; provider na versão 9.39.0. https://airflow.apache.org/docs/apache-airflow-providers-amazon/stable/operators/dms.html

##### Apache Airflow 3.4.0, versão candidata

- A 3.4.0 teve rc1 publicada no PyPI em 2026-10-28, sem versão final publicada na data da consulta. https://pypi.org/pypi/apache-airflow/json
- As notas da rc1 datam a 3.4.0 em 2026-11-02, data prevista; exigem Python 3.11 ou mais; tornam o psycopg3 o driver padrão do banco de metadados; criam uma execução por evento em Dags disparadas por asset, com `batch_asset_events=True` para manter o lote. https://raw.githubusercontent.com/apache/airflow/3.4.0rc1/RELEASE_NOTES.rst
- As notas da rc1 trazem, experimentais, a escrita da Dag inteira fora do Python, pelos SDKs de TypeScript, Go e Java e pelo formato YAML nativo de Dag. https://raw.githubusercontent.com/apache/airflow/3.4.0rc1/RELEASE_NOTES.rst
- O compose oficial da rc1 usa `postgresql+psycopg` na conexão do banco de metadados. https://raw.githubusercontent.com/apache/airflow/3.4.0rc1/airflow-core/docs/howto/docker-compose/docker-compose.yaml

##### PostgreSQL 16

- `ON CONFLICT DO UPDATE` garante resultado atômico de inserir ou atualizar, mesmo com concorrência, desde que não haja erro independente; também chamado de UPSERT. https://www.postgresql.org/docs/16/sql-insert.html
- Conexões a um PostgreSQL em hot standby são estritamente só leitura; nem tabelas temporárias podem ser gravadas. https://www.postgresql.org/docs/16/hot-standby.html
- Servidor estrangeiro guarda os dados de conexão que o foreign-data wrapper usa para acessar um recurso externo. https://www.postgresql.org/docs/16/sql-createserver.html
- O `postgres_fdw` acessa dados guardados em servidores PostgreSQL externos e exige senha, ou credencial GSSAPI delegada, para usuário comum. https://www.postgresql.org/docs/16/postgres-fdw.html
- `AT TIME ZONE` sobre horário sem fuso interpreta o valor naquele fuso e devolve `timestamptz`. https://www.postgresql.org/docs/16/functions-datetime.html

##### Microsoft Learn

- Por padrão, a VM do WSL 2 recebe 50% da memória do Windows e swap de 25%, arredondado para o GB acima; `.wslconfig` fica em `%UserProfile%` e só vale depois que a VM para; `localhostForwarding` é `true` por padrão. https://learn.microsoft.com/en-us/windows/wsl/wsl-config
- No WSL, a distribuição desliga depois de 15 segundos ociosa, e o usuário padrão recebe UID 1000 na primeira instalação. https://learn.microsoft.com/en-us/windows/wsl/wsl-config
- O disco de cada distribuição do WSL 2 é um arquivo `ext4.vhdx` no disco do Windows, e o `df` dentro do Linux mostra o máximo alocado ao disco virtual, não o espaço livre do disco físico. https://learn.microsoft.com/en-us/windows/wsl/disk-space
- `wsl --install` roda em PowerShell de administrador, exige Windows 10 versão 2004 (build 19041) ou Windows 11, instala o Ubuntu em WSL 2 e pede reinício. https://learn.microsoft.com/en-us/windows/wsl/install
- Usuário e senha do Linux são criados no primeiro uso e não têm relação com o usuário do Windows. https://learn.microsoft.com/en-us/windows/wsl/setup/environment
- Para comandos Linux, guarde os arquivos no sistema de arquivos do WSL. https://learn.microsoft.com/en-us/windows/wsl/filesystems
- O Agendador de Tarefas do Windows dispara por horário e por evento, tenta de novo em falha com contagem e intervalo, e deixa desligada por padrão a execução de horário perdido, que vale só para tarefas por horário com fim definido ou repetição infinita. https://learn.microsoft.com/en-us/windows/win32/taskschd/task-triggers ; https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-restartonfailure-settingstype-element ; https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-restartcount ; https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-startwhenavailable
- `schtasks /create /sc` é o equivalente de linha de comando ao cron. https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- O SQL Server Agent roda trabalhos de um ou mais passos, por agenda, alerta ou sob demanda, avisa por e-mail via Database Mail e vem desligado na instalação. https://learn.microsoft.com/en-us/ssms/agent/sql-server-agent
- O SQL Server Agent não existe na edição Express; grupos de disponibilidade Always On completos são da Enterprise, e os básicos, da Standard. https://learn.microsoft.com/en-us/sql/sql-server/editions-and-components-of-sql-server-2022 ; https://learn.microsoft.com/en-us/sql/sql-server/editions-and-components-of-sql-server-2025
- Na réplica legível do SQL Server, as consultas usam isolamento por snapshot, sem disputa entre leitura e escrita; não se grava nos bancos secundários, mas sim em outros bancos da mesma instância. https://learn.microsoft.com/en-us/sql/database-engine/availability-groups/windows/active-secondaries-readable-secondary-replicas-always-on-availability-groups
- O grupo de disponibilidade básico não permite leitura na réplica secundária. https://learn.microsoft.com/en-us/sql/database-engine/availability-groups/windows/basic-availability-groups-always-on-availability-groups
- A atualização agendada do Power BI permite oito por dia na capacidade compartilhada e até 48 em Premium, PPU ou Fabric; fonte na sua rede exige gateway; a falha vai por e-mail ao dono. https://learn.microsoft.com/en-us/power-bi/connect-data/refresh-data
- O Power BI desativa a agenda após quatro falhas seguidas e inicia a atualização em até 15 minutos do horário, com atraso possível de até uma hora. https://learn.microsoft.com/en-us/power-bi/connect-data/refresh-scheduled-refresh
- O Airflow do Azure Data Factory não cria instância nova desde 2026-01-01. https://learn.microsoft.com/en-us/azure/data-factory/concepts-workflow-orchestration-manager
- O Airflow do Fabric suporta só a versão 2.10.5 e não aceita rede privada nem rede virtual. https://learn.microsoft.com/en-us/fabric/data-factory/apache-airflow-jobs-concepts

##### Docker

- O `docker info` expõe `MemTotal`, o total de memória física disponível no host do Docker, em bytes. https://docs.docker.com/reference/cli/docker/system/info/ ; https://docs.docker.com/reference/api/engine/version/v1.51.yaml
- Requisitos do Docker Desktop no Windows com WSL 2: Windows 10 22H2 ou Windows 11 23H2 nas edições Enterprise, Pro ou Education, 8 GB de RAM e virtualização ligada. https://docs.docker.com/desktop/setup/install/windows-install/
- O Docker Desktop é grátis para empresas com menos de 250 funcionários e menos de 10 milhões de dólares de receita anual, entre outros usos; organização maior e governo exigem assinatura. https://docs.docker.com/subscription/desktop-license/
- Arquivos montados em contêiner rendem muito mais no sistema de arquivos do Linux, por isso evite `/mnt/c`; o WSL mínimo é o 2.1.5, e WSL antigo pode fazer o `vmmem.exe` consumir toda a memória. https://docs.docker.com/desktop/features/wsl/best-practices/
- Porta publicada pelo Docker Desktop pode ser restrita a `127.0.0.1`. https://docs.docker.com/desktop/features/networking/
- Nos perfis do Compose, serviço citado na linha de comando roda sem ativar o perfil. https://docs.docker.com/compose/how-tos/profiles/
- A imagem `apache/airflow:3.3.2-python3.13` está publicada e ativa no Docker Hub, e a `apache/airflow:3.3.2` tem o mesmo digest. https://hub.docker.com/v2/repositories/apache/airflow/tags/3.3.2-python3.13 ; https://hub.docker.com/v2/repositories/apache/airflow/tags?name=3.3.2

##### Git

- Com `core.autocrlf=true`, o Git converte LF em CRLF no checkout, e `.gitattributes` com `eol=lf` força LF; `*.sh text eol=lf` mantém LF na cópia de trabalho (Git 2.56.0). https://git-scm.com/book/en/v2/Customizing-Git-Git-Configuration ; https://git-scm.com/docs/gitattributes

##### SRE do Google

- O cron é uma lista de comandos com horários, sem dependência entre eles nem nova tentativa, e dispara e esquece. https://pubs.opengroup.org/onlinepubs/9799919799/utilities/crontab.html ; https://sre.google/sre-book/distributed-periodic-scheduling/
- Pular uma execução é preferível a dobrar, porque a pulada se recupera e a dobrada às vezes não; o dono deve acompanhar o efeito da rotina. https://sre.google/sre-book/distributed-periodic-scheduling/
- O pipeline periódico fica frágil quando o volume cresce, e com intervalo curto as execuções se empilham. https://sre.google/sre-book/data-processing-pipelines/
- Definição de toil. https://sre.google/sre-book/eliminating-toil/
- Não convém automatizar todo componente; automação sem critério cria tantos problemas quanto resolve. https://sre.google/sre-book/automation-at-google/
- Agendas legíveis concentram tarefas na hora cheia e à meia-noite; a correção foi um horário espalhado de forma determinística pelo hash do `dag_id`. https://shopify.engineering/lessons-learned-apache-airflow-scale ; https://sre.google/sre-book/distributed-periodic-scheduling/

##### RFC 9110

- Um método é idempotente quando várias requisições idênticas têm o mesmo efeito de uma só, e o cliente não deve repetir automaticamente uma requisição não idempotente. A RFC trata de HTTP; a aplicação a cargas de dados é extrapolação didática. https://www.rfc-editor.org/rfc/rfc9110.html#section-9.2.2

##### AWS

- O AWS DMS migra dados uma vez ou replica as mudanças contínuas para manter origem e destino em sincronia. https://docs.aws.amazon.com/dms/latest/userguide/Welcome.html
- No DMS, replicação contínua e CDC são o mesmo processo, que lê os logs do banco de origem e não é replicação em tempo real. https://docs.aws.amazon.com/dms/latest/userguide/CHAP_Task.CDC.html
- Novas tentativas são egoístas: pedem espera crescente (backoff) exponencial com teto, variação aleatória (jitter) e limite no número de tentativas; API com efeito colateral só é segura de repetir se for idempotente. Artigo de 2019-12-05. https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter/
- O MWAA `mw1.micro` comporta até 25 Dags e 3 tarefas simultâneas, sem autoescala. https://docs.aws.amazon.com/mwaa/latest/userguide/environment-class.html
- O MWAA oferece até a 3.3.1, disponível desde 2026-09-01, e a 2.11.2, disponível desde julho de 2026; só troca versão menor; o suporte é de ao menos 12 meses por versão, com aviso de 180 dias. https://docs.aws.amazon.com/mwaa/latest/userguide/airflow-versions.html
- O MWAA Serverless cobra pelo tempo de tarefa, usa definição em YAML com operadores da AWS e não dá acesso direto à interface do Airflow; operador próprio pede o MWAA provisionado. https://docs.aws.amazon.com/mwaa/latest/mwaa-serverless-userguide/what-is-mwaa-serverless.html
- Preço de tabela público: a máquina de 8 GB e 2 vCPU do Lightsail, Linux com IPv4, custa US$ 0,05913 por hora em us-east-1 e sa-east-1. https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonLightsail/current/us-east-1/index.json ; https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonLightsail/current/sa-east-1/index.json
- Preço de tabela público: o MWAA `mw1.micro` custa US$ 0,29 por hora em us-east-1 e cerca de US$ 0,4986 em sa-east-1; o MWAA Serverless custa US$ 0,08 por hora de tarefa em us-east-1 e US$ 0,104 em sa-east-1. https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonMWAA/current/us-east-1/index.json ; https://pricing.us-east-1.amazonaws.com/offers/v1.0/aws/AmazonMWAA/current/sa-east-1/index.json

##### Google Cloud

- Em 2026-04-15, o Google anunciou que o Cloud Composer está se tornando o Managed Service for Apache Airflow. https://docs.cloud.google.com/composer/docs/release-notes
- A imagem mais nova traz o Airflow 3.3.1, e a imagem padrão é a 2.11.1. https://docs.cloud.google.com/composer/docs/composer-versions
- A geração 3 custa US$ 0,06 por DCU-hora em us-central1; a DCU (Data Compute Unit) é uma unidade abstrata de medida dos recursos de computação alocados ao ambiente. https://cloud.google.com/composer/pricing

##### dbt

- O dbt transforma dado que já está no banco a partir de consultas SELECT, cria tabelas e views e resolve a ordem entre os modelos, com um DAG próprio. https://docs.getdbt.com/docs/introduction
- Quem decide quando o dbt roda é a plataforma do próprio dbt ou uma ferramenta externa, como o Airflow. https://docs.getdbt.com/docs/deploy/deployments ; https://docs.getdbt.com/docs/deploy/deployment-tools
- Snapshots do dbt implementam SCD tipo 2 com `dbt_valid_from` e `dbt_valid_to`; a estratégia `check` usa o horário corrente sem `updated_at`; snapshots não podem ser reconstruídos, com sugestão de schema separado; rodam em agenda, entre de hora em hora e diariamente. https://docs.getdbt.com/docs/build/snapshots
- Snapshot é captura de mudanças em lote: a cada execução, o dbt compara a origem com o último snapshot e não recupera mudanças sobrescritas entre duas execuções. https://docs.getdbt.com/best-practices/how-we-handle-cdc/1-intro ; https://docs.getdbt.com/best-practices/how-we-handle-cdc/2-choosing-incremental-or-snapshots

##### Kimball

- SCD tipo 1 sobrescreve e perde o histórico. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-1/
- SCD tipo 2 guarda cada versão numa linha nova, com início e fim de vigência e indicador de linha atual. https://www.kimballgroup.com/data-warehouse-business-intelligence-resources/kimball-techniques/dimensional-modeling-techniques/type-2/

##### Debezium

- O Debezium grava as mudanças de linha de cada tabela num fluxo ordenado de eventos; documentação estável 3.7. https://debezium.io/documentation/reference/stable/index.html ; https://debezium.io/documentation/faq/
- CDC lê o log de transações do banco de origem e leva cada mudança adiante. https://debezium.io/documentation/reference/stable/index.html ; https://debezium.io/documentation/reference/stable/features.html

##### Outras fontes primárias

- Orquestrar é executar um fluxo definido: primeiro A, depois B, depois C; a frase aparece onde a documentação diz que o Kubernetes não é só um sistema de orquestração. https://kubernetes.io/docs/concepts/overview/
- Os cinco campos de horário do crontab são minuto, hora, dia do mês, mês e dia da semana, e a única reação a erro descrita é mandar por e-mail a saída não redirecionada. https://pubs.opengroup.org/onlinepubs/9799919799/utilities/crontab.html
- No cronie, `CRON_TZ` define o fuso da tabela. https://man7.org/linux/man-pages/man5/crontab.5.html
- No pacote `cron` do Debian, o daemon roda num fuso definido e não há fuso por usuário. https://manpages.debian.org/trixie/cron/crontab.5.en.html
- `flock -n` falha em vez de esperar pela trava, com saída 1 por padrão. https://man7.org/linux/man-pages/man1/flock.1.html
- O `pg_cron` agenda dentro do Postgres, uma instância de cada trabalho por vez, com fuso padrão GMT e histórico numa tabela. https://github.com/citusdata/pg_cron
- O `numfmt --to=iec` escala por potências de 1024, então o "G" da saída é GiB. https://www.gnu.org/software/coreutils/manual/html_node/numfmt-invocation.html
- O Brasil não tem horário de verão desde 2019: a última regra Brazil com mudança na base de fusos é de fevereiro de 2019, e `America/Sao_Paulo` fica em -3:00, três horas atrás de UTC. https://data.iana.org/time-zones/tzdb/southamerica ; https://data.iana.org/time-zones/tzdb/version
- O psycopg 3 não executa várias instruções com parâmetros num mesmo `execute()`. https://www.psycopg.org/psycopg3/docs/basic/from_pg2.html
- O `python3` padrão do Ubuntu 22.04 é o 3.10.6. https://launchpad.net/ubuntu/+source/python3-defaults
- Um grafo dirigido acíclico é um grafo dirigido sem ciclos dirigidos. https://en.wikipedia.org/wiki/Directed_acyclic_graph
- O Luigi cuida de resolução de dependências, gestão do fluxo, visualização e tratamento de falhas, e não substitui os motores de processamento. https://luigi.readthedocs.io/en/stable/
- O Prefect promete rastreamento de estado, tratamento de falha e monitoramento. https://docs.prefect.io/v3/get-started
- As etapas do ciclo de vida são gerar, armazenar, ingerir, transformar e servir, e orquestração está entre as seis correntes subjacentes. Texto de Joe Reis de 2026-07-27. https://joereis.substack.com/p/the-data-engineering-lifecycle-and
- Seguir a arquitetura medalhão é prática recomendada, não requisito; bronze recebe o dado cru, silver o validado, gold o enriquecido. https://docs.databricks.com/aws/en/lakehouse/medallion
- Padrões Fast Metadata Cleaner, Data Overwrite, Merger, Stateful Merger e Keyed Idempotency, no repositório de código do livro. https://github.com/bartosz25/data-engineering-design-patterns-book
- Backup com `pg_dump` 9.2 contra PostgreSQL 9.6, e-mails de erro do cron rejeitados por falta de DMARC e falha descoberta só na hora de restaurar. https://about.gitlab.com/blog/postmortem-of-database-outage-of-january-31/
- Na Astronomer, a versão do Airflow 3.3 tem manutenção até julho de 2028, e a do 2.11, até abril de 2027. https://www.astronomer.io/docs/runtime/runtime-version-lifecycle-policy

##### Saídas capturadas em ambiente descartável

Nível 3: executadas em 2026-10-29, com a saída capturada, em Linux nativo, salvo onde a linha diz
outra coisa. Versões: Airflow 3.3.2 nas imagens `apache/airflow:3.3.2` e
`apache/airflow:3.3.2-python3.13`, que têm o mesmo digest (Python 3.13.15); PostgreSQL 16.15
(`postgres:16.15-alpine`); Docker Engine 28.3.3 e Compose 2.39.1. Dados sintéticos. Os arquivos de
Dag e de compose passaram no validador (nível 2): `ruff check` e `ruff format --check`, com ruff
0.12.12, e `docker compose config -q`. O comportamento do backfill descrito nos capítulos, como as
execuções simultâneas e a recusa do segundo backfill, vem destas saídas, não da documentação.

- Máquina: `docker compose version` respondeu `Docker Compose version v2.39.1`, e o `numfmt` da
  memória do Docker deu `31G`; a imagem do Airflow ocupa 2,33 GB em disco e não traz o provider do
  SQL Server.
- Ambiente principal: saudável em cerca de 1 min 21 s a 1 min 27 s na primeira subida e 53 s nas
  seguintes; contêineres com cerca de 0,7 GiB ociosos e pico de 1,1 GiB; cenário completo sob teto
  rígido de 1,8 GiB, sem swap, e saudável em 91 s com duas CPUs.
- Windows 11 (versão 10.0.26200) com WSL 2.7.13.0 e Docker Engine dentro do Ubuntu: subida em 41 a
  42 s; registro de carga igual ao do Linux; contêineres somando de 1,1 a 1,3 GiB; VM do WSL em
  9,2 GB e memória livre do Windows perto de 2 GB no pior momento; `df` com cerca de 205 GiB livres
  no disco virtual enquanto o C: tinha cerca de 2,3 GiB; `AIRFLOW_UID` 50000 com
  `Permission denied`; leitura de arquivo de 120 a 170 vezes mais lenta em `/mnt/c`, com a opção
  `metadata` ligada; Dag nova gravada pelo caminho `\\wsl.localhost` visível em cerca de 29 s; `.sh`
  com LF no Git do Ubuntu; `Get-PSDrive` com o espaço livre do C:, em bytes.
- Fim de linha: `.sh` com CRLF falhou com `bash\r` e saída 127, sem criar o `.env`; o script de
  inicialização do Postgres com CRLF falhou com `bad interpreter`, e a subida seguinte deixou o
  Postgres pronto sem a base `loja`.
- Degraus lado a lado: script à mão com cerca de 3 s por dia, contando a subida do contêiner, e
  primeira tentativa desfeita por um comentário com ponto e vírgula; cron do busybox na imagem
  `python:3.13.15-alpine3.24`, na casa de 5 MiB, com o erro da réplica derrubada só num arquivo de
  log do contêiner, sem nova tentativa nem linha no registro de carga, e relógio em UTC (16:38 em
  UTC às 13:38 de Brasília); degraus 1 e 2 na casa de 34 MiB de memória, com imagem de 72,7 MB;
  Airflow com LocalExecutor subindo em 1 min 17 s, em quatro contêineres, na casa de 680 MiB logo
  depois de subir e de 0,86 GiB depois dos experimentos.
- `flock -n` com duas execuções sobrepostas: a segunda saiu com 1, e a terceira rodou depois de a
  trava ser liberada; util-linux 2.39.3.
- Réplica só leitura: o papel `replica_leitura`, criado pelo script de inicialização com a senha
  passada ao psql por `-v`, aceita `BEGIN READ WRITE` apesar do `default_transaction_read_only`, e
  só o GRANT apenas de SELECT barra a escrita, com `permission denied for table pedidos`; a imagem
  oficial deixa `127.0.0.1` entrar pela regra `trust`, e o `postgres_fdw` de usuário comum por esse
  endereço falha com "Non-superuser cannot connect if the server does not request a password or use
  GSSAPI with delegated credentials".
- Mesmo SQL, outro executor: o `silver_pedidos.sql` rodado à mão e pela Dag `loja_idempotente` deu
  4 pedidos e 430,90 no gold do dia 20; o registro de carga mostrou os mesmos números à mão e em
  dois reprocessos pela Dag, com o executor `airflow:backfill`.
- Airflow 3 na prática: `TypeError` com `schedule_interval`, `ModuleNotFoundError` nos imports
  antigos e o import de `airflow.decorators` ainda funcionando; Dags nascendo com `is_paused` em
  `True`; `No data found` em `airflow dags list-import-errors`; Dag mínima `ola_orquestracao` em
  `success`, com `Total do dia: 245.5` no log; `airflow dags test` da Dag mínima em cerca de 33 s,
  com SQLite; `docker compose down --volumes --remove-orphans` removendo o volume do banco e a rede
  do laboratório.
- Idempotência: a versão que apaga e regrava o dia ficou em 4 linhas e 430,90 a cada reexecução; o
  INSERT sem chave, sobre o dia já carregado, levou a 8 linhas e 861,80, depois a 12 e 1.292,70,
  com 3 cópias de cada pedido, sempre com sucesso, e a versão que apaga e regrava consertou o dia;
  na tabela de rascunho, sem chave, 3 linhas viraram 6, com chave primária a segunda carga falhou
  com `duplicate key value violates unique constraint`, e com `ON CONFLICT DO UPDATE` ficaram 3.
- Nova tentativa, reprocesso e limpeza, com a queda simulada de propósito: na versão ingênua, a
  nova tentativa deixou o gold em 8 pedidos e 861,80, com `attempt=1.log` e `attempt=2.log`; o
  reprocesso de três dias, rodado duas vezes, levou 430,90, 111,90 e 293,30 a 861,80, 223,80 e
  586,60; a limpeza da tarefa do bronze e das seguintes levou o dia de 111,90 a 223,80, com o
  efeito capturado e o comando transcrito à mão. Na versão idempotente, nova tentativa e
  reprocessos mantiveram os números.
- Datas: data lógica, janela e `ds` por timetable e por caminho de disparo (CLI, API e botão
  Acionar); partição gravada por disparo manual na CLI e na API; `UndefinedError` em `{{ ds }}` no
  disparo sem data lógica; ensaio com limites em 00:00 UTC listando só `2026-10-22 09:00:00+00:00`;
  três execuções do reprocesso começando com menos de 2 milissegundos de diferença numa Dag com
  `max_active_runs=1`, e o reprocesso registrado com limite 10; segundo reprocesso recusado com
  `AlreadyRunningBackfill` ("There can be only one running backfill per Dag"); despausar com
  catchup desligado criando só a execução mais recente; execução das 6h de Brasília com a data
  `2026-10-29T09:00:00+00:00`.
- Fuso: cron `"0 0 * * *"` sem fuso disparando às 21h de Brasília; `ds=2026-10-29` na execução das
  22h de Brasília do dia 28; janela diária em UTC lendo dois atendimentos do dia local anterior e
  perdendo o das 21h30; janela em Brasília lendo o dia local; pedido das 21h30 de 20/10 gravado
  como 00:30 UTC de 21/10 e contado no dia 20 da gold; interface com 29/10 no identificador e
  28/10 21:00 na coluna Executar Depois; `-03:00` para `America/Sao_Paulo` em janeiro e outubro de
  2026; `airflow config get-value core default_timezone` devolvendo `utc`.
- Registro de carga e alerta: 5, 7 e 7 linhas, com a terceira carga em falha em `checar_repeticao`
  e `ALERTA` no log; `run_type` gravado como `DagRunType.MANUAL` com `str()` e como `manual` com
  `.value`; dependência mal declarada com `UndefinedTable`, escondida pela nova tentativa, e alerta
  falso com 5 linhas em vez de 7; carga com zero linhas terminando em sucesso no cron e no
  Airflow; `/api/v2/version` com 200 sem token e `/api/v2/dags` com 401 no compose oficial;
  `No alive jobs found` quando o `$HOSTNAME` expande no shell da máquina.
- Mini-desafio, com o Airflow 3.3.2 instalado por `uv` em Python 3.12.3 e banco SQLite novo:
  limites sem hora impressos como 00:00 UTC e padrão de reprocesso `None`; ensaio de 23 a 25 sem
  hora listando as datas lógicas 22 e 23, e de 24 a 26 listando 23 e 24; limites com hora, em UTC
  ou com `-03:00`, listando 23, 24 e 25.
- Nível 2: a checagem do Exercício 8 carregou sem erro de importação, com os providers postgres
  7.0.2 e common-sql 2.1.1, e o `airflow tasks render` mostrou as duas consultas no dia anterior à
  data lógica, sem rodar contra o banco; o `docker-compose.yaml` do laboratório usa
  `postgresql+psycopg2`, conferido na leitura do arquivo.
- Laboratório do capítulo 13, em `engenharia_de_dados/orquestracao/airflow/lab/`: Lab 0 a Lab 5
  rodados em sequência num ambiente só, com a saída de cada lab em `saidas/`; Airflow saudável em
  46 s com o Postgres já no ar e em 54 s e 82 s partindo do zero; `python dags/pipeline_loja.py`
  sem saída e com código 0; `airflow dags test loja_idempotente 2026-10-22` em `success` em cerca
  de 15 s; contêineres somando cerca de 0,9 GiB no fim do Lab 5; o `down` final sem contêiner nem
  volume do projeto; `.gitattributes` com `*.sh text eol=lf` mantendo o `.sh` com LF num clone com
  `core.autocrlf=true`, no Git 2.55.0.

#### Reconferência na 3.4.0

A apostila foi escrita e conferida na 3.3.2. A 3.4.0 estava em versão candidata na data da
pesquisa, com a rc1 no PyPI em 2026-10-28 e a versão final prevista para 2026-11-02; as fontes
estão no grupo "Apache Airflow 3.4.0, versão candidata", acima.

Antes de publicar, confira de novo, na versão final:

- o ciclo de vida e as versões dos serviços gerenciados, no capítulo 11;
- as mudanças da 3.4 listadas no capítulo 17: Python 3.11 ou mais, psycopg3 como driver padrão do
  banco de metadados e uma execução por evento em Dags disparadas por asset;
- os padrões de configuração citados nos capítulos 5 a 9, que podem mudar de uma versão para
  outra.

Data da reconferência na 3.4.0: pendente. Até lá, vale a 3.3.2.
