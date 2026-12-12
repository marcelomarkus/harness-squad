<p align="center">
  <img src="assets/readme/hero.gif" alt="harness-squad — 3 skills de harness para agentes de código: farejar (Investigação), tirateima (Raciocínio) e memorizar (Inteligência)" width="100%" />
</p>

<p align="center">
  <img alt="skills" src="https://img.shields.io/badge/skills-3-7c3aed" />
  <img alt="OpenCode" src="https://img.shields.io/badge/OpenCode-compatible-111111" />
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-compatible-d97706" />
  <img alt="Antigravity" src="https://img.shields.io/badge/Antigravity%2Fagy-compatible-2563eb" />
  <img alt="Agent Skills" src="https://img.shields.io/badge/format-Agent_Skills_(SKILL.md)-16a34a" />
  <img alt="license" src="https://img.shields.io/badge/license-MIT-6b7280" />
</p>

---

Melhore o **harness** ao redor do modelo (regras, skills, verificação e memória) sem mexer nos pesos. Em vez de depender de um prompt gigante, versione um conjunto enxuto de skills de processo e um registro de lições comprovadas em qualquer repositório.

> **Regra de ouro:** sem evidência, não vira regra. Sem verificação executada, não está pronto.

## Início rápido

Instale no projeto alvo em um comando:

```bash
# Linux / macOS
./install.sh /caminho/do/seu-projeto
```

```powershell
# Windows (PowerShell)
./install.ps1 C:\caminho\do\seu-projeto
```

Depois, use no agente como comando (`/`) ou linguagem natural:

1. **Começou num repo?** Rode `/farejar` — mapeia comandos reais, estrutura e monta o `AGENTS.md`.
2. **Travou ou tem 2 caminhos?** Rode `/tirateima` — duas abordagens disputam e vence a que provar em teste/diff.
3. **Resolveu algo difícil?** Rode `/memorizar` — destila a lição com evidência em `docs/agent-lessons.md`.

## O time e o ciclo

```text
  farejar ──▶ tirateima ──▶ memorizar
```

| Skill | Comando | Papel no squad | Quando usar | Em uma frase |
|---|---|---|---|---|
| **`farejar`** 🐕 | `/farejar` | **Investigação** — descobre comandos (`build`/`test`/`lint`), estrutura, riscos e gera `AGENTS.md` + gaps. | Início de projeto, repo novo ou agente errando por falta de contexto. | *"Fareja o codebase antes de mexer."* |
| **`tirateima`** ⚖️ | `/tirateima` | **Raciocínio** — coloca 2 abordagens em disputa na mesma tarefa e decide por evidência objetiva. | Bug persistente, trade-off de arquitetura ou falha na 1ª tentativa. | *"Duas entram, a prova decide."* |
| **`memorizar`** 🧠 | `/memorizar` | **Inteligência** — registra regras reutilizáveis no formato `contexto → ação → evidência → regra`. | Após resolver bug difícil ou quando um padrão se repetir. | *"Sem prova, não vira regra."* |

## Compatibilidade

As skills seguem o padrão aberto **Agent Skills** (`SKILL.md` com frontmatter `name` + `description`):

| Agente | Onde este repo instala/lê | Status |
|---|---|---|
| **OpenCode** | `.opencode/skills/` (nativo), `.agents/skills/`, `.claude/skills/` | compatível |
| **Claude Code** | `.claude/skills/` | compatível |
| **Antigravity / `agy`** | `.agents/skills/` + `AGENTS.md` | compatível |
| Outros (Cursor, Codex, Gemini CLI, Copilot etc.) | `.agents/skills/` (padrão Agent Skills) | compatível |

> **Fonte canônica:** `.agents/skills/`. As pastas `.claude/skills/` e `.opencode/skills/` são espelhos para compatibilidade imediata ao clonar.

## Licença

MIT — veja [LICENSE](LICENSE).
