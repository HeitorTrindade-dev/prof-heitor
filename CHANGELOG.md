# Changelog — Professor Heitor

Todas as mudanças relevantes da skill **Professor Heitor** são documentadas aqui em linguagem simples, para que o resumo de atualização seja sempre claro para quem usa.

## [1.2.0] — 2027-01-01

### Novidades
- **Gestão de Matriz Curricular, Histórico Escolar e Planejamento Estratégico de Grade (Workflow 10):**
  - **Matriz curricular persistida (`matriz-curricular.md`):** cadastro 100% genérico para qualquer curso e universidade a partir de PDF, imagem/print ou texto do PPC/fluxograma — estruturando obrigatórias por período (código, CH/créditos, oferta, pré/correquisitos e status), regras acadêmicas da instituição e requisitos extras (optativas específicas e complementares, extensão/horas complementares, estágio e TCC).
  - **Atualização automática via extrato/histórico escolar:** recalcula aprovações, pendências, disciplinas recém-destravadas, evolução do CR/IRA, carga horária integralizada (`%`) e saldos restantes, atualizando também o novo bloco **Progresso Curricular** em `painel-geral.md`.
  - **Planejamento estratégico de grade (`references/planejamento-grade.md`):** analisa caminho crítico (efeito dominó + oferta anual par/ímpar), identifica matérias "folha", equilibra o peso real com base no histórico recente usando coringas leves, propõe 2 a 3 cenários práticos (*Equilibrado*, *Ritmo Cheio* e *Recuperação/CR*), valida choques de horário (opcional), estima impacto no CR e dispara alertas silenciosos de gargalos de formatura.
  - **Ponte direta com os workflows existentes:** após aprovar o combo de matérias, o Professor Heitor oferece criar o semestre (`Workflow 1`), gerar todas as fichas das matérias (`Workflow 2`) e sincronizar no GitHub (`Workflow 9`), além de integrar a atualização da matriz no fechamento de semestre (`Workflow 8`) e opcionalmente na inicialização (`Workflow 0`).

## [1.1.0] — 2026-12-02

### Novidades
- **Sincronização dinâmica com o GitHub (Workflow 9):**
  - **Pull automático no início da sessão:** puxa novidades do seu repositório privado antes de começar (ideal para quem usa notebook + PC de casa), com falha silenciosa se estiver offline.
  - **Auto-sync por marcos:** commita e envia automaticamente ao concluir marcos reais (criar/fechar semestre, criar matéria, registrar faltas/notas/prazos, ativar/encerrar Sprint, corrigir avaliação ou gerar listas), avisando em 1 linha discreta (`☁️ Sincronizado no GitHub`).
  - **Sempre faz `git pull --rebase` antes do `push`:** evita sobrescrever ou divergir histórico entre dispositivos, abortando o rebase com segurança caso detecte conflito.
  - **Scripts multiplataforma:** adicionados `scripts/sync-dados.sh` (Linux/macOS) e `scripts/sync-dados.ps1` (Windows PowerShell), além do campo `Sincronização GitHub` (`automatica` | `manual`) no `painel-geral.md`.

## [1.0.2] — 2026-12-02

### Melhorias
- **Escolha de plano ao criar matéria (Workflow 2):** ao criar uma disciplina nova, o Professor Heitor agora pergunta explicitamente se você prefere manter `plano-de-estudos.md` como **modelo em branco** ou já montar um **cronograma de estudos** personalizado na hora.

## [1.0.1] — 2026-12-02

### Melhorias
- **Limpeza automática de fotos após a transcrição (Workflow 6):** assim que você der o **OK** em `respostas_estudante.md`, o Professor Heitor apaga automaticamente as fotos da resolução e eventuais `.zip` temporários dentro da pasta da avaliação, mantendo apenas os arquivos em markdown (`prova.md`, `respostas_estudante.md` e `correcao.md`) para evitar acumular arquivos pesados no repositório.

## [1.0.0] — 2026-12-02

### Novidades
- **Inicialização amigável (Workflow 0):** o Professor Heitor se apresenta, pergunta nome, **pronomes** (com regra rígida de respeito em todas as interações), curso, instituição, semestre atual e configura o espaço de estudos automaticamente.
- **Acompanhamento geral da graduação + página por semestre:** `painel-geral.md` na raiz e `semestres/<ano>-<periodo>/semestre.md` para cada período letivo.
- **Gestão multi-matérias (Workflows 1, 2 e 8):** criação de semestres, onboarding completo de matérias sob demanda e fechamento de semestre com consolidação de médias e aprovações.
- **Controle de faltas, notas e prazos (Workflow 7):** histórico de faltas com semáforo automático (🟢/🟡/🔴), fórmula de média configurável por disciplina e simulação de quanto falta tirar nas próximas avaliações.
- **Dois modos de estudo configuráveis (Workflow 4):** alternância fluida entre **Estudo Contínuo (`acompanhamento`)** e **Estudo Focado (`sprint`)** com histórico preservado de sprints.
- **Didática genérica e adaptável (Workflows 3 e 5):** guia de adaptação para matérias de `exatas`, `computacao`, `teorica` e `projeto`, mapeamento de materiais e listas guiadas.
- **Avaliações em 5 etapas + relatórios vivos (Workflow 6):** provas cumulativas (65–70% foco atual / 30–35% revisão), entrega por fotos/zip (com transcrição + OK antes da correção), texto ou código, e trava de qualidade ($\ge 7{,}0$).
- **Persistência no GitHub + checagem leve de atualizações (Workflow 9):** dados pessoais em repositório privado separado da skill (`.agents/skills/prof-heitor/` no `.gitignore`), checagem multiplataforma silenciosa a cada 7 dias (`check-update.sh` e `check-update.ps1`) e explicação amigável das mudanças ao atualizar.
