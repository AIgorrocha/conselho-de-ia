# Static coherence checks for the public multimodel kit. Never calls a model.
# Run from any directory: pwsh -File bin\test-multimodel-routing.ps1
$ErrorActionPreference = 'Stop'

function Assert-True([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
}

$root = Split-Path -Parent $PSScriptRoot
$files = @{
    codexRules = Join-Path $root 'regras\AGENTS.md'
    claudeRules = Join-Path $root 'regras\CLAUDE.md'
    grokRules = Join-Path $root 'regras\grok-rules-routing.md'
    crossSkill = Join-Path $root 'skills\cross-model-memory\SKILL.md'
    grokSkill = Join-Path $root 'skills\grok-delegation\SKILL.md'
    claudeSkill = Join-Path $root 'skills\claude-worker\SKILL.md'
    fableSkill = Join-Path $root 'skills\fable-advisor\SKILL.md'
    claudeWorker = Join-Path $root 'bin\claude-worker.ps1'
    fableCommand = Join-Path $root 'bin\fable-advisor.cmd'
    codexConfig = Join-Path $root 'config\codex-config.toml'
    claudeConfig = Join-Path $root 'config\claude-settings.json'
    grokConfig = Join-Path $root 'config\grok-config.toml'
    grokIsolated = Join-Path $root 'config\grok-delegation-config.toml'
    codexAgent = Join-Path $root 'config\codex-agents\terra-worker.toml'
    solAgent = Join-Path $root 'config\codex-agents\sol-worker.toml'
    astraAgent = Join-Path $root 'config\codex-agents\astra-reviewer.toml'
    claudeAgentHigh = Join-Path $root 'config\claude-agents\native-worker.md'
    claudeAgentMedium = Join-Path $root 'config\claude-agents\native-worker-medium.md'
    memoryGuide = Join-Path $root 'memoria\README.md'
    memoryCodex = Join-Path $root 'config\memoria-codex.toml.example'
    memoryClaude = Join-Path $root 'config\memoria-claude.json.example'
    opusAgent = Join-Path $root 'config\claude-agents\opus-worker.md'
    reviewerAgent = Join-Path $root 'config\claude-agents\native-reviewer.md'
}
$requiredFiles = @(
    'CAMINHOS.md', 'INSTALAR.md', 'PASSAGEM-DE-BASTAO.md', 'CICLO-DE-QUALIDADE.md',
    'memoria\PROMPT-INSTALAR.md', 'skills\project-brain\SKILL.md'
)
foreach ($relative in $requiredFiles) {
    Assert-True (Test-Path -LiteralPath (Join-Path $root $relative) -PathType Leaf) "Arquivo ausente: $relative"
}
foreach ($path in $files.Values) {
    Assert-True (Test-Path -LiteralPath $path -PathType Leaf) "Arquivo ausente: $path"
}

$text = @{}
foreach ($key in $files.Keys) { $text[$key] = Get-Content -LiteralPath $files[$key] -Raw -Encoding UTF8 }
$claudeConfigObject = Get-Content -LiteralPath $files.claudeConfig -Raw | ConvertFrom-Json
$memoryClaudeObject = $text.memoryClaude | ConvertFrom-Json
Assert-True ($memoryClaudeObject.mcpServers.'ai-memory'.command -eq 'ai-memory') 'Bridge Claude incorreto'
Assert-True ($memoryClaudeObject.mcpServers.'ai-memory'.args -contains '--no-session-id') 'Bridge Claude sem modo explicito'
Assert-True ($text.memoryCodex.Contains('[mcp_servers.ai-memory]')) 'Registro de memoria Codex ausente'
Assert-True ($text.memoryCodex.Contains('"mcp-bridge", "--no-session-id"')) 'Bridge Codex incorreto'
Assert-True ([regex]::IsMatch($text.memoryGuide, 'ai-memory.{0,32}obrigat', 'IgnoreCase')) 'Memoria nao marcada como obrigatoria'


foreach ($rules in @($text.codexRules, $text.claudeRules, $text.crossSkill)) {
    Assert-True ($rules.Contains('grok-4.7')) 'Grok 4.7 ausente no roteamento'
    Assert-True ($rules.Contains('xhigh')) 'Regra de justificativa xhigh ausente'
    Assert-True ([regex]::IsMatch($rules, 'fable-advisor[\s\S]{0,80}(legado|legacy)', 'IgnoreCase')) 'Conector fable-advisor nao marcado como legado'
    Assert-True ([regex]::IsMatch($rules, 'opcional|optional', 'IgnoreCase')) 'Revisao cruzada nao indicada como opcional'
}
Assert-True ($text.codexRules.Contains('gpt-6.1-sol') -and $text.codexRules.Contains('gpt-6.1-terra')) 'Matriz Codex incorreta'
Assert-True ($text.claudeRules.Contains('claude-opus-5-5') -and $text.claudeRules.Contains('claude-sonnet-5-5')) 'Matriz Claude incorreta'
Assert-True ($text.crossSkill.Contains('Maximum three concurrent children')) 'Limite de tres agentes ausente'
Assert-True ($text.crossSkill.Contains('No loops')) 'Regra sem loops ausente'
Assert-True ($text.codexAgent.Contains('developer_instructions')) 'TOML de agente Codex sem instrucoes'
Assert-True ($text.codexAgent.Contains('gpt-6.1-terra') -and $text.codexAgent.Contains('high')) 'Agente Codex nao usa Terra high'
foreach ($agent in @($text.claudeAgentHigh, $text.claudeAgentMedium)) {
    Assert-True ($agent.Contains('claude-sonnet-5-5')) 'Agente Claude nao usa Sonnet 5.5'
    Assert-True ($agent.Contains('Agent') -and $agent.Contains('Task')) 'Agente Claude permite delegacao recursiva'
}
Assert-True ($text.claudeAgentHigh.Contains('effort: high')) 'Agente Claude high incorreto'
Assert-True ($text.claudeAgentMedium.Contains('effort: medium')) 'Agente Claude medium incorreto'
Assert-True ($text.opusAgent.Contains('claude-opus-5-5') -and $text.opusAgent.Contains('Agent') -and $text.opusAgent.Contains('Task')) 'Agente opus-worker incorreto'
Assert-True ($text.reviewerAgent.Contains('tools: Read, Grep, Glob')) 'Revisor Claude nao e somente leitura'
foreach ($rules in @($text.codexRules, $text.claudeRules)) {
    Assert-True ($rules.Contains('CAMINHOS.md') -and $rules.Contains('CICLO-DE-QUALIDADE.md')) 'Regras sem referencia a CAMINHOS.md e CICLO-DE-QUALIDADE.md'
}
Assert-True ($claudeConfigObject.model -eq 'claude-opus-5-5') 'Config Claude nao usa Opus 5.5'
Assert-True ($claudeConfigObject.effortLevel -eq 'medium') 'Config Claude padrao nao e medium'
Assert-True ($claudeConfigObject.env.CLAUDE_CODE_SUBAGENT_MODEL -eq 'claude-sonnet-5-5') 'Subagente Claude incorreto'
Assert-True ($text.codexConfig.Contains('model = "gpt-6-astra"') -and $text.codexConfig.Contains('[profiles.curso-sol]')) 'Config Codex desatualizada'
foreach ($role in @('solAgent', 'astraAgent')) {
    foreach ($field in @('name =', 'description =', 'developer_instructions =', 'model_reasoning_effort = "high"')) {
        Assert-True ($text[$role].Contains($field)) "Campo ausente em ${role}: $field"
    }
    Assert-True ([regex]::IsMatch($text[$role], 'n[aã]o crie subagentes')) "Recursao nao proibida em $role"
    Assert-True ($text[$role].Contains('herdadas')) "Heranca de permissoes ausente em $role"
}
Assert-True ($text.solAgent.Contains('model = "gpt-6.1-sol"')) 'Modelo Sol incorreto'
Assert-True ($text.astraAgent.Contains('model = "gpt-6-astra"')) 'Modelo Astra incorreto'
Assert-True ([regex]::IsMatch($text.astraAgent, 'N[aã]o altere arquivos')) 'Revisor sem limite de escrita'
Assert-True ($text.grokConfig.Contains('default = "grok-4.7"')) 'Config Grok interativa desatualizada'
Assert-True ($text.grokIsolated.Contains('default = "grok-4.7"')) 'Config Grok isolada desatualizada'
Assert-True ($text.grokSkill.Contains('"--model", "grok-4.7"')) 'Skill Grok sem modelo 4.7'
Assert-True ($text.grokSkill.Contains('tty: true')) 'Skill Grok sem requisito PTY'
Assert-True ($text.grokSkill.Contains('existing subscription OAuth login')) 'Skill Grok nao fixa OAuth de assinatura'
Assert-True ($text.grokSkill.Contains('Never falls back to a paid API key')) 'Skill Grok permite API paga como fallback'
Assert-True ($text.grokSkill.Contains("`$env:USERPROFILE = `$isolatedProfile")) 'Isolamento nao define perfil de usuario'
Assert-True (-not $text.grokSkill.Contains('$env:HOME =')) 'Skill Grok modifica HOME'
Assert-True ($text.fableSkill.Contains('explicitly request Fable')) 'Fable nao limitado a pedido explicito'
Assert-True ([regex]::IsMatch((Get-Content -LiteralPath $files.fableCommand -Raw -Encoding UTF8), 'LEGADO: use somente quando o usu[aá]rio pedir Fable explicitamente')) 'Wrapper Fable nao marcado como legado'
Assert-True ($text.claudeWorker.Contains("TimeoutSeconds = 180")) 'Adaptador Claude sem timeout padrao real'
Assert-True ($text.claudeWorker.Contains('$process.Kill()')) 'Adaptador Claude sem corte de processo'
Assert-True ($text.claudeWorker.Contains("'claude-opus-5-5'")) 'Adaptador nao suporta Opus 5.5'
Assert-True ($text.claudeWorker.Contains("'claude-sonnet-5-5'")) 'Adaptador nao suporta Sonnet 5.5'

$noHooksPath = Join-Path $root 'config\claude-nohooks.json'
Assert-True (Test-Path -LiteralPath $noHooksPath) 'Configuracao anti-hooks ausente'
$noHooks = Get-Content -LiteralPath $noHooksPath -Raw | ConvertFrom-Json
Assert-True ($noHooks.disableAllHooks -eq $true) 'Hooks legados nao desativados'
Assert-True ($text.fableCommand.Contains('--settings') -and $text.fableCommand.Contains('claude-nohooks.json')) 'Wrapper legado sem settings anti-hooks'
Assert-True ($text.fableCommand.Contains('--restricted') -and -not $text.fableCommand.Contains('--max-turns')) 'Wrapper legado sem restricao ou com teto de turnos por padrao'
$activeText = $text.GetEnumerator() | Where-Object { $_.Key -notin @('fableSkill', 'fableCommand') } | ForEach-Object { $_.Value }
$publicText = ($activeText -join "`n") + (Get-Content -LiteralPath $files.codexConfig -Raw) + (Get-Content -LiteralPath $files.grokConfig -Raw) + (Get-Content -LiteralPath $files.grokIsolated -Raw)
$privatePatterns = @('C:\\Users\\[^\\]+\\', 'claude-fable-5-1', 'api[_-]?key\s*=\s*"[^" ]+"', '100\.\d+\.\d+\.\d+')
foreach ($pattern in $privatePatterns) {
    Assert-True (-not [regex]::IsMatch($publicText, $pattern, 'IgnoreCase')) "Padrao privado ou legado ativo encontrado: $pattern"
}

Write-Output "OK|arquivos_verificados=$($files.Count)|model_calls=0|grok=4.7/high|claude_timeout_default=180"
