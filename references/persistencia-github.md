# Persistência no GitHub — Guia de Referência

Este guia detalha o funcionamento da persistência de dados do aluno no **GitHub** (Workflow 9 do `SKILL.md`), mantendo **os dados pessoais separados da skill do Professor Heitor**.

---

## Arquitetura de Dois Repositórios

| Repositório | Onde fica no disco | Visibilidade | O que armazena |
| :--- | :--- | :--- | :--- |
| **Skill (`prof-heitor`)** | `<pasta-estudos>/.agents/skills/prof-heitor/` | Público / Template | `SKILL.md`, `references/`, `templates/` |
| **Dados do Aluno** | `<pasta-estudos>/` (raiz) | **Privado** | `painel-geral.md`, `matriz-curricular.md`, `semestres/`, matérias, listas, fotos, notas, faltas e relatórios |

### Por que a skill fica no `.gitignore` do aluno?
1. Evita conflito de repositório Git aninhado (submódulo acidental).
2. Permite atualizar a skill do Professor Heitor com `git -C .agents/skills/prof-heitor pull` sem nunca dar conflito com os dados do aluno.
3. Permite restaurar tudo em outro computador em 2 comandos (clonar dados + clonar skill).

---

## 1. Setup Inicial (Primeira Configuração)

Sempre rode os comandos a partir da **raiz da pasta de estudos do aluno** (nunca dentro de `.agents/skills/prof-heitor/`):

```bash
# 1. Garanta que o .gitignore já ignora .agents/skills/prof-heitor/
git init -b main
git remote add origin <URL-DO-REPO-PRIVADO>

# 2. Conferência obrigatória: a pasta da skill NÃO pode aparecer aqui
git status

# 3. Primeiro commit e envio
git add -A
git commit -m "chore: inicializa acompanhamento academico com Prof. Heitor"
git push -u origin main
```

### Se o aluno ainda não criou o repositório privado
- **Pelo navegador (30s):** abrir `https://github.com/new`, escolher um nome (ex.: `faculdade-dados`), marcar **Private**, deixar **sem** README/`.gitignore` inicial e copiar a URL.
- **Pelo GitHub CLI (`gh`), se autenticado:**
  ```bash
  gh repo create faculdade-dados --private --source=. --remote=origin --push
  ```

### Se o repositório privado já tinha um README inicial
Se o `git push` rejeitar porque o remoto já tem commits iniciais:
```bash
git pull --rebase origin main
git push -u origin main
```

---

## 2. Sincronização Dinâmica no Dia a Dia (Pull Inicial + Auto-Sync por Marcos)

Os scripts em `scripts/` encapsulam todo o fluxo seguro (checam `.gitignore`, fazem commit, rodam **`git pull --rebase` obrigatório antes do `push`** e abortam o rebase automaticamente se houver conflito):

### Pull automático no início da conversa
- **Linux / macOS:** `bash .agents/skills/prof-heitor/scripts/sync-dados.sh --pull`
- **Windows (PowerShell):** `powershell -ExecutionPolicy Bypass -File .agents/skills/prof-heitor/scripts/sync-dados.ps1 -PullOnly`

### Sync automático em marcos (ou manual)
- **Linux / macOS:** `bash .agents/skills/prof-heitor/scripts/sync-dados.sh "feat(calculo-2): nota P1 registrada"`
- **Windows (PowerShell):** `powershell -ExecutionPolicy Bypass -File .agents/skills/prof-heitor/scripts/sync-dados.ps1 -Message "feat(calculo-2): nota P1 registrada"`

### Sugestões de mensagens de commit
- `feat(calculo-2): avaliacao 02 corrigida e relatorio atualizado`
- `feat(semestre-2026-2): adiciona materia estrutura-de-dados`
- `feat(matriz): cadastra matriz curricular e processa extrato 2026-2`
- `feat(grade): define grade estrategica para 2027-1`
- `chore(faltas): registra falta em redes`
- `chore(notas): lanca nota da P1 em calculo-2`
- `chore(sprint): ativa modo sprint para P1 de calculo-2`
- `chore(sprint): encerra sprint da P1 e retorna ao estudo continuo`

### Marcos que disparam auto-sync (quando `Sincronização GitHub: automatica`)
- Abrir ou encerrar semestre; criar matéria.
- Cadastrar/atualizar matriz curricular, processar histórico escolar ou fechar planejamento de grade.
- Registrar falta, nota ou prazo.
- Ativar ou encerrar um Sprint.
- Concluir correção de avaliação e gerar relatório.
- Mapear materiais novos ou gerar lista guiada.

---

## 3. Restauração em Outro Computador

Quando o aluno trocar de máquina ou formatar o PC, basta rodar:

```bash
# 1. Clonar o repositório privado de dados
git clone <URL-DO-REPO-PRIVADO> minha-faculdade
cd minha-faculdade

# 2. Clonar a skill do Professor Heitor na pasta ignorada
git clone https://github.com/HeitorTrindade-dev/prof-heitor.git .agents/skills/prof-heitor
```

Pronto: `painel-geral.md` já estará lá, o `.gitignore` já ignorará a skill e o Professor Heitor retomará exatamente de onde o aluno parou.

---

## 4. Atualização da Skill (Checagem Leve + Resumo de Mudanças)

### Checagem silenciosa (cooldown de 7 dias)
Os scripts em `scripts/` verificam `.last-update-check` antes de tocar na rede (falha silenciosa se estiver offline):
- **Linux / macOS:** `bash .agents/skills/prof-heitor/scripts/check-update.sh`
- **Windows (PowerShell):** `powershell -ExecutionPolicy Bypass -File .agents/skills/prof-heitor/scripts/check-update.ps1`

*(Para alterar o intervalo de 7 dias, defina `PROF_HEITOR_UPDATE_INTERVAL` em segundos.)*

### Atualizar e explicar o que mudou
```bash
# 1. Guardar commit anterior e atualizar
git -C .agents/skills/prof-heitor rev-parse HEAD
git -C .agents/skills/prof-heitor pull --ff-only

# 2. Inspecionar CHANGELOG.md, commits e arquivos alterados para explicar em linguagem simples
git -C .agents/skills/prof-heitor log --stat <COMMIT_ANTERIOR>..HEAD
```

---

## 5. Cuidados com Arquivos Grandes
- As fotos de resolução e `.zip` em `avaliacoes/` são **apagados automaticamente após o OK na transcrição** (Workflow 6), mantendo o repositório sempre enxuto.
- Evite versionar vídeos ou arquivos acima de **50 MB** em `materiais/` (o GitHub bloqueia arquivos $> 100\text{ MB}$).
