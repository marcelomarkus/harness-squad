#!/usr/bin/env sh
set -eu

# Instala o harness-squad no projeto alvo (compatível com OpenCode, Claude Code e Antigravity/agy).
# Uso:
#   ./install.sh /caminho/do/projeto
#   ./install.sh            # instala no diretório atual

TARGET="${1:-.}"
TARGET="$(CDPATH= cd -- "$TARGET" && pwd)"
SRC="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

echo "Instalando harness-squad em: $TARGET"
echo "Fonte: $SRC"

mkdir -p "$TARGET/.agents/skills" "$TARGET/docs"

copy_skill() {
  name="$1"
  if [ -e "$TARGET/.agents/skills/$name" ]; then
    echo "  - skill já existe, pulando: .agents/skills/$name"
  else
    cp -R "$SRC/.agents/skills/$name" "$TARGET/.agents/skills/$name"
    echo "  + skill instalada: .agents/skills/$name"
  fi
}

copy_skill farejar
copy_skill tirateima
copy_skill memorizar

# Memória de lições (não sobrescreve)
if [ -e "$TARGET/docs/agent-lessons.md" ]; then
  echo "  - já existe, pulando: docs/agent-lessons.md"
else
  cp "$SRC/docs/agent-lessons.md" "$TARGET/docs/agent-lessons.md"
  echo "  + criado: docs/agent-lessons.md"
fi

# AGENTS.md só como sugestão (nunca sobrescreve)
if [ -e "$TARGET/AGENTS.md" ]; then
  echo "  - já existe, pulando: AGENTS.md"
else
  cp "$SRC/templates/AGENTS.project.md" "$TARGET/AGENTS.md"
  echo "  + criado: AGENTS.md (preencha os comandos reais)"
fi

# Compatibilidade: espelhos para agentes que só leem seu diretório nativo.
# Usamos cópia simples (portável). Reexecute o install.sh para atualizar os espelhos.
mirror_dir() {
  from="$1"; to="$2"
  mkdir -p "$to"
  cp -R "$from"/farejar "$from"/tirateima "$from"/memorizar "$to"/
  echo "  + espelho atualizado: $to"
}

mirror_dir "$TARGET/.agents/skills" "$TARGET/.claude/skills"
mirror_dir "$TARGET/.agents/skills" "$TARGET/.opencode/skills"

# Comandos (atalhos /slash) para OpenCode e Claude Code
copy_commands() {
  to="$1"
  mkdir -p "$to"
  for name in farejar tirateima memorizar; do
    cp "$SRC/.opencode/commands/$name.md" "$to/$name.md"
  done
  echo "  + comandos atualizados: $to (/farejar /tirateima /memorizar)"
}

copy_commands "$TARGET/.opencode/commands"
copy_commands "$TARGET/.claude/commands"

echo
echo "Pronto. Skills instaladas em .agents/skills (canônico) + espelhos .claude/skills e .opencode/skills."
echo "Revise o AGENTS.md e preencha os comandos reais do projeto."
