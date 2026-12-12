---
name: tirateima
description: Coloca 2 abordagens para disputar na mesma tarefa e escolhe a vencedora por evidência. Use quando houver dúvida, trade-off, bug persistente ou a primeira tentativa falhar.
---

# Tirateima (2 abordagens, 1 vencedora)

Objetivo: evitar "achismo". Quando há mais de um caminho, testar variações pequenas na mesma tarefa e decidir pelo comportamento observado. Comparar execuções, não depender de palpite.

> Fase do ciclo: **Probe → Compose**.

## Quando usar
- Bug persistente ou causa-raiz incerta.
- Duas implementações plausíveis (ex.: mudar A vs B).
- A primeira tentativa não resolveu ou quebrou algo.

## Procedimento
1. **Definir alvo e critério de sucesso (antes de mexer):**
   - Qual o comportamento esperado?
   - Como verificar: teste, comando, reprodução, saída, métrica.
2. **Propor 2 abordagens pequenas (A e B):**
   - Mude uma coisa por vez; mantenha o resto igual.
   - Exemplos: "corrige na origem" vs "corrige no consumidor"; "teste primeiro" vs "patch direto"; "busca focada" vs "busca ampla".
3. **Probar cada abordagem na mesma tarefa:**
   - Execute a verificação (test/lint/build/repro).
   - Colete evidência: comando + resultado, erro, diff, arquivos afetados.
4. **Comparar comportamentos (contraste):**
   - O que A fez que B não fez? Onde B falhou?
   - Custo: tamanho do diff, risco, aderência à convenção do projeto.
5. **Compor a solução final:**
   - Escolha a vencedora ou combine o melhor de A e B.
   - Revalide o critério de sucesso na versão final.
6. **Registrar 1 lição (handoff para `memorizar`):**
   - contexto → ação → evidência → regra.

## Formato de registro (curto)
- Objetivo:
- Critério de sucesso:
- Abordagem A: (mudança / evidência / resultado)
- Abordagem B: (mudança / evidência / resultado)
- Decisão: (por quê, com evidência)
- Lição:

## Regras
- Não declarar sucesso sem verificação executada.
- Não mudar muitas variáveis ao mesmo tempo.
- Prefira a menor mudança que satisfaz o critério.
- Se nenhuma abordagem passar, reporte o bloqueio com a evidência (não esconda o erro).
- Não exponha segredos/PII nos registros. 
