---
title: "10. O comando de checagem"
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

[Índice](../README.md#capítulos) · [Anterior: 9. Compose](09-compose.md) · [Próximo: 11. Dockerfile mínimo: a sua própria imagem](11-dockerfile-minimo.md)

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

---

[Índice](../README.md#capítulos) · [Anterior: 9. Compose](09-compose.md) · [Próximo: 11. Dockerfile mínimo: a sua própria imagem](11-dockerfile-minimo.md)
