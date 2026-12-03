#!/usr/bin/env bash
# Sincronização dinâmica dos dados do estudante com o repositório privado no GitHub.
# Uso (rodar a partir da raiz do workspace de estudos):
#   bash .agents/skills/prof-heitor/scripts/sync-dados.sh --pull
#   bash .agents/skills/prof-heitor/scripts/sync-dados.sh "feat(calculo-2): nota P1 registrada"
#
# Saídas padronizadas (1 linha):
#   NO_REPO            -> pasta atual não é um repositório Git
#   NO_REMOTE          -> repositório sem remoto 'origin' configurado
#   SKILL_NOT_IGNORED  -> .agents/skills/prof-heitor/ não está no .gitignore (bloqueado por segurança)
#   PULLED             -> pull inicial concluído com sucesso
#   UP_TO_DATE         -> nada novo para commitar nem enviar
#   SYNCED             -> pull --rebase + push concluídos com sucesso
#   OFFLINE            -> sem conexão no pull inicial (falha segura)
#   OFFLINE_COMMITTED  -> alterações salvas localmente; push pendente por falta de rede
#   CONFLICT           -> conflito detectado no pull --rebase (rebase abortado com segurança)

set -u

MODE="sync"
MSG="chore: atualiza acompanhamento academico"

if [ "${1:-}" = "--pull" ]; then
  MODE="pull"
elif [ -n "${1:-}" ]; then
  MSG="$1"
fi

# 1. Confirma que estamos em um repo Git (e não dentro da pasta da skill)
TOP="$(git rev-parse --show-toplevel 2>/dev/null || true)"
if [ -z "$TOP" ]; then
  echo "NO_REPO"
  exit 0
fi

# 2. Garante que existe remoto 'origin'
if ! git remote get-url origin >/dev/null 2>&1; then
  echo "NO_REMOTE"
  exit 0
fi

# 3. Trava de segurança: skill precisa estar ignorada pelo .gitignore
if [ -d "$TOP/.agents/skills/prof-heitor" ]; then
  if ! git check-ignore -q ".agents/skills/prof-heitor" 2>/dev/null; then
    echo "SKILL_NOT_IGNORED"
    exit 0
  fi
fi

BRANCH="$(git symbolic-ref --short HEAD 2>/dev/null || echo main)"

run_with_timeout() {
  if command -v timeout >/dev/null 2>&1; then
    timeout 8 "$@"
  else
    "$@"
  fi
}

# Modo --pull: usado silenciosamente no início da conversa
if [ "$MODE" = "pull" ]; then
  if run_with_timeout git -c http.lowSpeedLimit=1 -c http.lowSpeedTime=5 pull --rebase --autostash --quiet origin "$BRANCH" >/dev/null 2>&1; then
    echo "PULLED"
  else
    # Se entrou em estado de rebase por conflito, aborta com segurança
    if [ -d "$TOP/.git/rebase-merge" ] || [ -d "$TOP/.git/rebase-apply" ]; then
      git rebase --abort >/dev/null 2>&1 || true
      echo "CONFLICT"
    else
      echo "OFFLINE"
    fi
  fi
  exit 0
fi

# Modo sync: commita mudanças locais (se houver), SEMPRE faz pull --rebase antes do push
COMMITTED=0
if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
  git add -A >/dev/null 2>&1
  # Dupla segurança: garante que a skill nunca entre no staging
  git reset -q HEAD -- .agents/skills/prof-heitor >/dev/null 2>&1 || true
  if [ -n "$(git diff --cached --name-only 2>/dev/null)" ]; then
    git commit -m "$MSG" --quiet >/dev/null 2>&1 && COMMITTED=1
  fi
fi

# Sempre faz pull --rebase antes de enviar para evitar divergência/perda
if ! run_with_timeout git -c http.lowSpeedLimit=1 -c http.lowSpeedTime=5 pull --rebase --quiet origin "$BRANCH" >/dev/null 2>&1; then
  if [ -d "$TOP/.git/rebase-merge" ] || [ -d "$TOP/.git/rebase-apply" ]; then
    git rebase --abort >/dev/null 2>&1 || true
    echo "CONFLICT"
  else
    if [ "$COMMITTED" -eq 1 ]; then
      echo "OFFLINE_COMMITTED"
    else
      echo "OFFLINE"
    fi
  fi
  exit 0
fi

# Verifica se há commits locais à frente do remoto
AHEAD="$(git rev-list --count "origin/$BRANCH..HEAD" 2>/dev/null || echo 1)"
if [ "$COMMITTED" -eq 0 ] && [ "$AHEAD" = "0" ]; then
  echo "UP_TO_DATE"
  exit 0
fi

# Envia para o GitHub privado
if run_with_timeout git -c http.lowSpeedLimit=1 -c http.lowSpeedTime=5 push --quiet origin "$BRANCH" >/dev/null 2>&1; then
  echo "SYNCED"
else
  echo "OFFLINE_COMMITTED"
fi

exit 0
