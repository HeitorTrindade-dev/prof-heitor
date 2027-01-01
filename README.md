<p align="center">
  <img src="./logo.png" alt="Prof. Heitor — Skill de Tutoria e Gestão Acadêmica" width="100%" />
</p>

# Professor Heitor — Skill de Tutoria e Gestão Acadêmica

Skill genérica que transforma seu agente no **Professor Heitor**: um tutor particular e gestor acadêmico multi-matérias para toda a graduação, com persistência dos seus dados em um **repositório privado seu no GitHub**.

---

## Como Começar (Instalação em 2 passos)

### 1. Crie sua pasta de estudos e clone o Professor Heitor dentro dela
```bash
mkdir minha-faculdade
cd minha-faculdade
git clone https://github.com/HeitorTrindade-dev/prof-heitor.git .agents/skills/prof-heitor
```

### 2. Abra a pasta `minha-faculdade` no seu agente e diga "Oi, Professor Heitor!"
Como `painel-geral.md` ainda não existe, o **Professor Heitor** vai iniciar automaticamente o **Workflow de Inicialização**:
- Se apresenta de forma amigável;
- Faz as perguntas essenciais (seu nome, pronomes, curso, instituição, semestre atual e matérias);
- Cria seu `.gitignore` (ignorando `.agents/skills/prof-heitor/` para não misturar a skill com seus dados);
- Cria `painel-geral.md` e `semestres/`;
- Conecta a pasta ao seu **repositório privado no GitHub** e faz o primeiro backup.

---

## Como Funciona a Persistência no GitHub

A arquitetura separa **a skill** dos **seus dados pessoais**:

```text
minha-faculdade/                             # Seu repositório PRIVADO no GitHub
├── .gitignore                               # Ignora .agents/skills/prof-heitor/
├── painel-geral.md                          # Visão geral do curso, progresso curricular, médias, prazos e alertas
├── matriz-curricular.md                     # Matriz do curso, pré-requisitos, histórico e integralização (opcional)
├── semestres/
│   └── <ano>-<periodo>/                     # Ex.: 2026-2/
│       ├── semestre.md                      # Página do semestre: matérias, notas, faltas e foco
│       └── materias/
│           └── <slug-da-materia>/
│               ├── materia.md               # Ficha, perfil, modo, notas, faltas e ementa
│               ├── plano-de-estudos.md      # Estudo Contínuo + Sprint Ativo + Histórico de Sprints
│               ├── materiais/               # PDFs, listas, slides e provas antigas do professor
│               ├── referencias/             # mapa-materiais.md + folha-resumo.md / folha-formulas.md
│               ├── exercicios/              # Listas guiadas de treino (01-..., 02-...)
│               ├── avaliacoes/              # Provas cumulativas, entregas, transcrições e correções
│               └── relatorios/              # Relatórios vivos de desempenho e erros recorrentes
└── .agents/
    └── skills/
        └── prof-heitor/                     # Este repositório (clonado separado e ignorado no Git)
```

### Restaurar em outro computador
```bash
git clone <URL-DO-SEU-REPO-PRIVADO> minha-faculdade
cd minha-faculdade
git clone https://github.com/HeitorTrindade-dev/prof-heitor.git .agents/skills/prof-heitor
```

### Atualizar a skill do Professor Heitor (sem tocar nos seus dados)
Peça *"atualiza o professor heitor"* ou rode na raiz da sua pasta de estudos:
```bash
git -C .agents/skills/prof-heitor pull
```

---

## Exemplos de Comandos no Dia a Dia

- **Inicialização e GitHub:**
  - *"Oi, Professor Heitor!"* (inicia o setup guiado na primeira vez)
  - *"Salva no GitHub"* / *"Sincroniza meu progresso"*
  - *"Atualiza o Professor Heitor"*
- **Semestres e Matérias:**
  - *"Cria o semestre 2026-2"*
  - *"Cria a matéria Cálculo 2"*
  - *"Fecha o semestre 2026-2"*
- **Matriz Curricular, Histórico e Planejamento de Grade:**
  - *"Aqui está a matriz curricular/PPC do meu curso, cadastra pra mim"*
  - *"Atualiza meu progresso com este extrato escolar"*
  - *"Me ajuda a planejar a grade do próximo semestre (caminho crítico, equilíbrio e cenários)"*
- **Faltas, Notas e Prazos:**
  - *"Faltei hoje em Redes (2 aulas)"*
  - *"Tirei 7,5 na P1 de Cálculo 2"*
  - *"Como estou de faltas e notas no semestre?"*
- **Estudo Contínuo vs. Modo Sprint:**
  - *"Ativa modo sprint em Cálculo 2 para a P1 dia 15/05"*
  - *"Encerra o sprint de Cálculo 2, fiz a prova — volta pro normal"*
- **Materiais, Exercícios e Provas:**
  - *"Subi as listas e slides em `materiais/` de Cálculo 2, mapeia tudo e monta a folha de fórmulas"*
  - *"Cria uma lista guiada de exercícios sobre árvores binárias em Estrutura de Dados"*
  - *"Gera uma avaliação de desempenho de Cálculo 2"*
