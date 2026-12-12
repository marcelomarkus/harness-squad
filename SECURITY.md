# Política de Segurança

## Escopo

Este repositório contém skills de processo (`SKILL.md`), comandos, templates e scripts de instalação (`install.sh` e `install.ps1`) do **harness-squad**.

## Versões suportadas

Apenas a branch principal (`main`) recebe correções de segurança e atualizações.

## Como reportar uma vulnerabilidade

**Não abra uma issue pública** para relatar falhas de segurança.

Se você encontrar um problema de segurança (por exemplo, execução indevida em scripts de instalação, manipulação insegura de caminhos ou vazamento acidental de dados sensíveis):

1. Utilize o canal privado do repositório (**Security → Advisories → Report a vulnerability** no GitHub) ou entre em contato diretamente com o mantenedor.
2. Inclua na descrição:
   - arquivo(s) afetado(s);
   - passos claros para reproduzir o problema;
   - impacto esperado e, se possível, sugestão de mitigação.

## Boas práticas ao usar o harness

- **Nunca** registre segredos, tokens, senhas, chaves de API ou PII em `AGENTS.md`, `docs/agent-lessons.md` ou skills.
- **Sempre** revise o conteúdo de `install.sh` / `install.ps1` e o `AGENTS.md` gerado antes de rodar comandos no seu ambiente.
