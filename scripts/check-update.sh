#!/usr/bin/env bash
# Checa silenciosamente se há atualizações para a skill prof-heitor.
# Cooldown padrão: 7 dias (604800s). Pode ser alterado via PROF_HEITOR_UPDATE_INTERVAL.
# Saída:
#   - Vazia: atualizado, dentro do cooldown, ou offline/erro (falha silenciosa).
#   - UPDATE_AVAILABLE:<N>: há N commits novos disponíveis no remoto.

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
STAMP_FILE="$SKILL_DIR/.last-update-check"
INTERVAL="${PROF_HEITOR_UPDATE_INTERVAL:-604800}"
NOW="$(date +%s)"

# 1. Cooldown: sai imediatamente sem usar rede se checou recentemente
if [ -f "$STAMP_FILE" ]; then
  LAST="$(cat "$STAMP_FILE" 2>/dev/null || echo 0)"
  if [[ "$LAST" =~ ^[0-9]+$ ]] && [ $((NOW - LAST)) -lt "$INTERVAL" ]; then
    exit 0
  fi
fi

# 2. Garante que é um repo git com remoto configurado
if ! git -C "$SKILL_DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  exit 0
fi

# Atualiza timestamp antes do fetch para não ficar tentando em loop se estiver offline
echo "$NOW" > "$STAMP_FILE" 2>/dev/null || true

# 3. Fetch leve com timeout curto e falha silenciosa
if command -v timeout >/dev/null 2>&1; then
  timeout 5 git -C "$SKILL_DIR" fetch --quiet >/dev/null 2>&1 || exit 0
else
  git -C "$SKILL_DIR" -c http.lowSpeedLimit=1 -c http.lowSpeedTime=4 fetch --quiet >/dev/null 2>&1 || exit 0
fi

# 4. Conta commits à frente no upstream
AHEAD="$(git -C "$SKILL_DIR" rev-list --count HEAD..@{u} 2>/dev/null || echo 0)"
if [[ "$AHEAD" =~ ^[0-9]+$ ]] && [ "$AHEAD" -gt 0 ]; then
  echo "UPDATE_AVAILABLE:$AHEAD"
fi

exit 0
