#!/usr/bin/env bash
# Envia um arquivo de texto ao Slack. Uso: slack/enviar.sh analise.md
set -euo pipefail
pasta="$(cd "$(dirname "$0")/.." && pwd)"
arquivo="${1:?informe o arquivo com a análise}"
set -a; source "$pasta/.env"; set +a

# o Python monta o JSON e escapa aspas e quebras de linha
python3 -c 'import json, os, sys
texto = open(sys.argv[1], encoding="utf-8").read()
aluno = os.environ.get("GITHUB_USER", "aluno")
print(json.dumps({"text": f"🤖 *[{aluno}] Análise do Copilot*\n\n{texto}"}))' "$arquivo" |
  curl -sS --fail-with-body -X POST -H 'Content-type: application/json' --data @- "$SLACK_WEBHOOK_URL"
echo
