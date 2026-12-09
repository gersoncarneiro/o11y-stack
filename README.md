# o11y-stack

Repositório de referência para os labs da disciplina de Observabilidade.

| Caminho | Para que serve |
|---|---|
| `aula-2/k6/carga.js` | Teste de carga do k6, com os cenários `normal`, `latencia`, `erros` e `saturacao` |
| `aula-2/grafana/dashboards/golden-signals.json` | Dashboard dos 4 golden signals para o Grafana |
| `aula-2/grafana/dashboards/sloth-slo-detail.json` | Dashboard oficial do Sloth (SLO / Detail) com os SLOs da Loja |
| `aula-2/sloth/slos.yml` | SLOs da Loja: disponibilidade 99,5% e latência do checkout 95% em até 1 s |
| `aula-2/sloth/regras.yml` | Regras do Prometheus geradas pelo Sloth a partir do `slos.yml` |
| `aula-3/` | A stack da Aula 02 pronta, com alertas no Slack e o MCP do Grafana |
| `.mcp.json` | Conecta o GitHub Copilot ao MCP do Grafana |
| `.github/skills/investigar-incidente/` | Skill do Copilot para investigar incidentes |

O passo a passo está em [gersoncarneiro.dev/obs-aulas](https://gersoncarneiro.dev/obs-aulas/).
