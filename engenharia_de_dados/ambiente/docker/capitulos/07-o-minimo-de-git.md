---
title: "7. O mínimo de git"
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

[Índice](../README.md#capítulos) · [Anterior: 6. Mac: só a documentação oficial](06-mac.md) · [Próximo: 8. O primeiro contêiner](08-o-primeiro-conteiner.md)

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

---

[Índice](../README.md#capítulos) · [Anterior: 6. Mac: só a documentação oficial](06-mac.md) · [Próximo: 8. O primeiro contêiner](08-o-primeiro-conteiner.md)
