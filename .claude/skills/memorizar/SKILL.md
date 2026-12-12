---
name: memorizar
description: Destila uma tarefa em uma lição reutilizável com evidência e atualiza a memória do harness. Use ao final de uma correção, após bug difícil, ou quando um padrão se repetir.
---

# Memorizar (lição só com prova)

Objetivo: melhorar o harness ao longo do tempo, mas só com lições sustentadas por evidência. Evita "folclore" de agente.

> Fase do ciclo: **Reflect**.

## Quando usar
- Depois de resolver um bug não-trivial.
- Quando um comando/abordagem falhou e você descobriu o jeito certo.
- Quando um padrão se repetiu (candidato a invariante).

## Procedimento
1. **Coletar evidência** (o que realmente aconteceu):
   - comando executado, mensagem de erro, teste que passou/falhou, diff relevante.
2. **Escrever a lição no formato acionável:**
   - **Contexto** (quando aparece)
   - **Ação** (o que fazer / o que evitar)
   - **Evidência** (prova observável)
   - **Regra** (uma frase, imperativa)
   - **Escopo**: `invariante` (vale em geral) ou `domínio` (só neste projeto)
3. **Guardar no lugar certo:**
   - lição de projeto → `docs/agent-lessons.md` (ou equivalente do repo).
   - regra estável de trabalho → propor atualização no `AGENTS.md`.
   - procedimento repetível → propor nova skill em `.agents/skills/<nome>/SKILL.md`.
4. **Podar ruído:**
   - não duplicar; se já existe, refine a lição existente com nova evidência.
   - promover a `invariante` só se repetiu em mais de um projeto/tarefa.

## Modelo de entrada (para docs/agent-lessons.md)
```md
### YYYY-MM-DD - <titulo curto>
- Contexto:
- Ação:
- Evidência:
- Regra:
- Escopo: invariante | domínio
```

## Regras
- Sem evidência, não vira regra (registre como hipótese, separado, ou descarte).
- Uma lição = uma regra acionável (curta).
- Não registrar segredos, tokens, PII ou dados sensíveis.
- Preferir atualizar uma regra existente a criar outra contraditória.
