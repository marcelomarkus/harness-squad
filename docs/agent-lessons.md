# Agent Lessons (memória do harness)

Registro curto de lições reutilizáveis. **Só entra aqui o que tiver evidência.**

Formato por item: contexto → ação → evidência → regra. Escopo = `invariante` (geral) ou `domínio` (este projeto).

---

## Invariantes (gerais)

### 2026-12-12 - Verificar antes de declarar pronto
- Contexto: qualquer mudança de código ou config.
- Ação: executar a verificação relevante (teste/lint/build/repro) antes de afirmar que funciona.
- Evidência: princípio base deste kit (Propose/Probe/Compose exige comportamento observado).
- Regra: não declarar sucesso sem verificação executada.
- Escopo: invariante

### 2026-12-12 - Não inventar comandos
- Contexto: onboard em projeto novo.
- Ação: descobrir comandos em README/Makefile/package scripts/CI; se não existir, registrar gap.
- Evidência: comandos inventados falham ou mascaram a ausência de verificação.
- Regra: usar só comandos confirmados no repo; ausência vira gap explícito.
- Escopo: invariante

## Domínio (deste projeto)

<!-- Adicione lições específicas deste repo abaixo, com data e evidência. -->
