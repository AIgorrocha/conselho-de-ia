# Painel de contexto dos agentes (só Claude Code)

A janela de contexto é a memória de trabalho de uma conversa. Quanto mais
cheia, mais a IA esquece o começo e erra. Este painel mostra quanto da janela o
condutor e cada subagente já usaram, e avisa quando o condutor passa do limite.

É uma extensão (mod) do Claude Code. Não existe equivalente pronto no Codex:
lá, use o pedido pronto da seção "Condutor leve" de
[CICLO-DE-QUALIDADE.md](../CICLO-DE-QUALIDADE.md).

## O que ele mostra

- Uma linha para o condutor e uma para cada subagente, com tokens usados,
  tamanho da janela e porcentagem.
- A marca "acima do limite" quando um agente passa de 40% da janela.
- Um aviso, uma vez por conversa, quando o condutor cruza esse limite.

O valor de 40% é de calibragem, não uma lei. Ele está na constante `LIMITE`,
no começo de `contexto-agentes/hooks/register.tsx`. O ponto certo varia por
modelo.

## Instalar

1. Copie a pasta `contexto-agentes` para `~/.claude/mods/contexto-agentes`.
2. No arquivo `~/.claude/settings.json`, dentro do bloco `"env"`, acrescente
   o caminho completo dessa pasta a `CLAUDE_CODE_PLUGIN_DIRS` (Claude Code
   2.1.280 ou mais recente). Preserve os caminhos existentes. Use `;` no
   Windows e `:` no macOS ou Linux.
3. Feche e abra o Claude Code.
4. Numa conversa nova, digite `/contexto`.

Se o comando `claude` existir no seu terminal, dá para conferir antes de usar:

```powershell
claude plugin validate "$env:USERPROFILE\.claude\mods\contexto-agentes"
```

O pedido pronto de [INSTALAR.md](../INSTALAR.md) faz esses passos e guarda uma
cópia do `settings.json` antes de alterar.

## Desinstalar

Retire o caminho de `contexto-agentes` de `CLAUDE_CODE_PLUGIN_DIRS` no
`settings.json` e apague a pasta `~/.claude/mods/contexto-agentes`.

Referência oficial: [diretórios de plugins no Claude Code](https://code.claude.com/docs/en/env-vars).

## Limites

- Depende da versão do Claude Code ter suporte a mods. Se o comando `/contexto`
  não aparecer, o resto do método funciona igual: o painel só mostra números.
- O painel mede a janela de contexto, não o limite de uso da sua assinatura.
- Os números vêm do próprio aplicativo. Quando ele não informa o uso do
  condutor, o painel mostra só os subagentes.
