#!/usr/bin/env pwsh
# Instala o harness-squad no projeto alvo (compatível com OpenCode, Claude Code e Antigravity/agy).
# Uso:
#   ./install.ps1 C:\caminho\do\projeto
#   ./install.ps1                 # instala no diretório atual
param(
  [string]$Target = "."
)

$ErrorActionPreference = "Stop"
$Target = (Resolve-Path -LiteralPath $Target).Path
$Src = (Resolve-Path -LiteralPath (Split-Path -Parent $MyInvocation.MyCommand.Path)).Path

Write-Host "Instalando harness-squad em: $Target"
Write-Host "Fonte: $Src"

New-Item -ItemType Directory -Force -Path (Join-Path $Target ".agents/skills") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $Target "docs") | Out-Null

function Copy-Skill($name) {
  $srcDir = Join-Path $Src ".agents/skills/$name"
  $dstDir = Join-Path $Target ".agents/skills/$name"
  if (Test-Path -LiteralPath $dstDir) {
    Write-Host "  - skill já existe, pulando: .agents/skills/$name"
  } else {
    Copy-Item -LiteralPath $srcDir -Destination $dstDir -Recurse
    Write-Host "  + skill instalada: .agents/skills/$name"
  }
}

Copy-Skill "farejar"
Copy-Skill "tirateima"
Copy-Skill "memorizar"

$lessonsSrc = Join-Path $Src "docs/agent-lessons.md"
$lessonsDst = Join-Path $Target "docs/agent-lessons.md"
if (Test-Path -LiteralPath $lessonsDst) {
  Write-Host "  - já existe, pulando: docs/agent-lessons.md"
} else {
  Copy-Item -LiteralPath $lessonsSrc -Destination $lessonsDst
  Write-Host "  + criado: docs/agent-lessons.md"
}

$agentsDst = Join-Path $Target "AGENTS.md"
if (Test-Path -LiteralPath $agentsDst) {
  Write-Host "  - já existe, pulando: AGENTS.md"
} else {
  Copy-Item -LiteralPath (Join-Path $Src "templates/AGENTS.project.md") -Destination $agentsDst
  Write-Host "  + criado: AGENTS.md (preencha os comandos reais)"
}

function Mirror-Dir($from, $to) {
  New-Item -ItemType Directory -Force -Path $to | Out-Null
  foreach ($n in @("farejar","tirateima","memorizar")) {
    $d = Join-Path $to $n
    if (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force }
    Copy-Item -LiteralPath (Join-Path $from $n) -Destination $d -Recurse
  }
  Write-Host "  + espelho atualizado: $to"
}

Mirror-Dir (Join-Path $Target ".agents/skills") (Join-Path $Target ".claude/skills")
Mirror-Dir (Join-Path $Target ".agents/skills") (Join-Path $Target ".opencode/skills")

function Copy-Commands($to) {
  New-Item -ItemType Directory -Force -Path $to | Out-Null
  foreach ($n in @("farejar","tirateima","memorizar")) {
    Copy-Item -LiteralPath (Join-Path $Src ".opencode/commands/$n.md") -Destination (Join-Path $to "$n.md") -Force
  }
  Write-Host "  + comandos atualizados: $to (/farejar /tirateima /memorizar)"
}

Copy-Commands (Join-Path $Target ".opencode/commands")
Copy-Commands (Join-Path $Target ".claude/commands")

Write-Host ""
Write-Host "Pronto. Skills em .agents/skills (+ espelhos .claude/.opencode) e comandos /farejar /tirateima /memorizar instalados."
Write-Host "Revise o AGENTS.md e preencha os comandos reais do projeto."
