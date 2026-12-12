---
name: farejar
description: Fareja o repo e monta o harness do agente (AGENTS.md, comandos, verificação, skills e memória). Use no início de um projeto, ao onboardar um agente, ou quando faltam regras/comandos claros.
---

# Farejar (mapear o projeto)

Objetivo: farejar um repositório "cru" e transformá-lo num projeto fácil para um agente trabalhar, com regras claras e verificação observável. Não mexe no modelo — só no harness (instruções, skills, scripts, memória).

> Fase do ciclo: **Propose** (montar o harness).

## Quando usar
- Primeira vez trabalhando neste projeto.
- O projeto não tem `AGENTS.md` / comandos de test/build / convenções claras.
- O agente está errando por falta de contexto do repo.

## Procedimento
1. **Inventariar o projeto** (leitura rápida, sem mudar nada):
   - Leia `README*`, `CONTRIBUTING*`, `Makefile`, `package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pom.xml`, `build.gradle`, CI (`.github/workflows`), scripts.
   - Identifique linguagem, estrutura de pastas, entrypoints, testes, lint/format.
2. **Descobrir comandos canônicos** (os que realmente existem):
   - build / test / lint / format / run / smoke.
   - Prefira comandos declarados pelo projeto; não invente.
3. **Mapear riscos e invariantes**:
   - O que não pode quebrar (API pública, migrações, auth, dados).
   - Segredos: nunca ler/expor `.env` real, chaves, tokens.
   - Áreas sensíveis (infra, pagamentos, segurança).
4. **Produzir o harness mínimo** (saída):
   - Um bloco pronto para `AGENTS.md` com: visão do projeto, estrutura, comandos (com caminho de trabalho), convenções, definição de pronto, limites.
   - Lista de gaps: comando faltando, teste ausente, skill de domínio que vale criar.
5. **Separar invariantes vs domínio**:
   - Invariantes: aplicam a qualquer projeto (verificar antes de declarar pronto, não inventar comandos, não vazar segredo).
   - Domínio: específicos deste repo (framework, convenção de nome, padrão de pastas).

## Saída esperada (formato)
- `Comandos`: build/test/lint/format/run (copiáveis).
- `Definição de pronto`: o que deve passar antes de concluir.
- `Riscos/limites`: o que não tocar sem pedir.
- `Gaps`: até 5 itens acionáveis (ex.: "criar skill X", "adicionar script de smoke").

## Regras
- Não declarar que algo funciona sem executar a verificação.
- Não inventar comando: se não encontrou, marque como gap.
- Não registrar segredo/PII em arquivos do harness.
- Prefira harness pequeno e verificável a um documento longo. 

## Referências (copiar para o projeto)
- `templates/AGENTS.project.md`
- `docs/agent-lessons.md`
