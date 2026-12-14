---
title: "5. Instalar no Windows: WSL2"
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

[Índice](../README.md#capítulos) · [Anterior: 4. Instalar no Linux (Ubuntu)](04-instalar-no-linux-ubuntu.md) · [Próximo: 6. Mac: só a documentação oficial](06-mac.md)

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

---

[Índice](../README.md#capítulos) · [Anterior: 4. Instalar no Linux (Ubuntu)](04-instalar-no-linux-ubuntu.md) · [Próximo: 6. Mac: só a documentação oficial](06-mac.md)
