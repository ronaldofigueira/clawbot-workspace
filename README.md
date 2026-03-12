# Clawbot Workspace

Backup automático da configuração do **Clawbot** — assistente pessoal rodando via [OpenClaw](https://docs.openclaw.ai).

---

## 📁 Estrutura dos Arquivos

| Arquivo | Descrição |
|---|---|
| `SOUL.md` | Personalidade e valores do assistente |
| `IDENTITY.md` | Nome, vibe e emoji do assistente |
| `USER.md` | Informações sobre o usuário (Ronaldo) |
| `AGENTS.md` | Regras de comportamento e startup |
| `TOOLS.md` | Notas de ferramentas e configurações locais |
| `HEARTBEAT.md` | Tarefas periódicas do assistente |
| `memory/` | Memórias diárias e de longo prazo |

---

## 🚀 Deploy em Novo Computador ou VPS

### 1. Instalar o OpenClaw

```bash
npm install -g openclaw
```

### 2. Iniciar o daemon

```bash
openclaw gateway start
```

### 3. Clonar este repositório no workspace

```bash
# O workspace fica em ~/.openclaw/workspace por padrão
cd ~/.openclaw/workspace

# Se já existir, faça backup antes:
# mv ~/.openclaw/workspace ~/.openclaw/workspace.bak

git init
git remote add origin https://github.com/ronaldofigueira/clawbot-workspace.git
git pull origin master
```

### 4. Configurar o token do GitHub (para backups futuros)

```bash
git remote set-url origin https://SEU_USUARIO:SEU_TOKEN@github.com/ronaldofigueira/clawbot-workspace.git
```

### 5. Restaurar o cron de backup automático

```bash
crontab -e
```

Adicionar a linha:
```
0 3 * * * /root/.openclaw/workspace/scripts/backup.sh >> /var/log/clawbot-backup.log 2>&1
```

### 6. Conectar canais (Telegram, etc.)

Siga a documentação oficial: https://docs.openclaw.ai

---

## 🔄 Backup Manual

```bash
/root/.openclaw/workspace/scripts/backup.sh
```

---

## ⚠️ Segurança

- Este repositório deve ser **privado**
- Nunca commite tokens ou senhas diretamente nos arquivos
- O token do GitHub fica salvo no git remote config local (não no repo)
