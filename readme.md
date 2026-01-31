# Disable Wi-Fi Service — Ansible Playbook

Este repositório contém um **playbook Ansible** responsável por instalar, configurar e habilitar um serviço `systemd` que **desativa o Wi‑Fi automaticamente** em máquinas Linux.

O playbook foi pensado para ambientes corporativos (ex.: PDVs) onde o uso de Wi‑Fi precisa ser bloqueado de forma contínua.

---

## 📌 Visão Geral

O playbook realiza as seguintes ações:

* Copia um arquivo de serviço `systemd` (`disable-wifi.service`)
* Copia um script de monitoramento (`disable-wifi-watch.sh`)
* Move os arquivos para os diretórios corretos do sistema
* Ajusta permissões e proprietário
* Recarrega o `systemd`
* Habilita o serviço para iniciar com o sistema
* Reinicia o serviço
* Exibe o status final no console

---

## 📁 Estrutura do Projeto

```bash
.
├── disable-wifi-linux.yml
├── disable-wifi.service
├── disable-wifi-watch.sh
└── README.md
```

---

## ⚙️ Pré-requisitos

Antes de executar o playbook, verifique:

* Ansible instalado (versão 2.9+ recomendada)
* Acesso SSH às máquinas de destino
* Usuário com permissão `sudo`
* Máquinas Linux com `systemd`

---

## 🖥️ Inventário

O playbook utiliza o grupo **`pdvs`**. Exemplo de inventário:

```ini
[pdvs]
pdv01 ansible_host=192.168.1.10
pdv02 ansible_host=192.168.1.11
```

---

## 🚀 Execução

Para executar o playbook:

```bash
ansible-playbook disable-wifi.yml -i inventory.ini
```

Caso necessário, informe o usuário remoto:

```bash
ansible-playbook disable-wifi.yml -i inventory.ini -u usuario
```

---

## 🧩 Variáveis Utilizadas

```yaml
service_src: "./disable-wifi.service"
script_src:  "./disable-wifi-watch.sh"

service_dest: "/etc/systemd/system/disable-wifi.service"
script_dest:  "/usr/local/bin/disable-wifi-watch.sh"
```

Essas variáveis facilitam a manutenção e reutilização do playbook.

---

## 🔐 Permissões Aplicadas

* **Service (`.service`)**

  * Owner: `root`  
  * Group: `root`
  * Mode: `0644`

* **Script (`.sh`)**

  * Owner: `root` ou qualquer usuário com permissão de SUDO
  * Group: `root` ou qualquer usuário com permissão de SUDO
  * Mode: `0644`

> ⚠️ Observação: Caso o script precise de execução direta, considere alterar para `0755`.

---

## 🔄 Gerenciamento do Serviço

Após a execução do playbook, o serviço será:

* Habilitado para iniciar no boot
* Reiniciado automaticamente

Comandos úteis no host:

```bash
systemctl status disable-wifi.service
systemctl restart disable-wifi.service
systemctl stop disable-wifi.service
```

---

## 🧪 Validação

O status final do serviço é exibido no console via Ansible:

```yaml
- name: Mostrar status no console
  debug:
    var: status_output.stdout
```

---

## 📄 Observações Finais

* Ideal para ambientes controlados (empresas, PDVs, laboratórios)
* Pode ser facilmente adaptado para outros serviços `systemd`
* Recomenda-se testar em ambiente de homologação antes de produção

---

## 👨‍💻 Autor

**Bryan Botelho**

---

## 📜 Licença

Este projeto pode ser utilizado e modificado livremente para fins internos ou educacionais.
