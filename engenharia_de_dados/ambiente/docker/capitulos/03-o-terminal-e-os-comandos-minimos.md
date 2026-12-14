---
title: "3. O terminal e os comandos mínimos"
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

[Índice](../README.md#capítulos) · [Anterior: 2. Contexto de negócio](02-contexto-de-negocio.md) · [Próximo: 4. Instalar no Linux (Ubuntu)](04-instalar-no-linux-ubuntu.md)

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

---

[Índice](../README.md#capítulos) · [Anterior: 2. Contexto de negócio](02-contexto-de-negocio.md) · [Próximo: 4. Instalar no Linux (Ubuntu)](04-instalar-no-linux-ubuntu.md)
