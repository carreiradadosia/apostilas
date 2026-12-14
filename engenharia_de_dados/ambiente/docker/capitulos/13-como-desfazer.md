---
title: "13. Como desfazer"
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

[Índice](../README.md#capítulos) · [Anterior: 12. O volume que guarda o dado](12-o-volume-que-guarda-o-dado.md) · [Próximo: 14. Laboratório](14-laboratorio.md)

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

---

[Índice](../README.md#capítulos) · [Anterior: 12. O volume que guarda o dado](12-o-volume-que-guarda-o-dado.md) · [Próximo: 14. Laboratório](14-laboratorio.md)
