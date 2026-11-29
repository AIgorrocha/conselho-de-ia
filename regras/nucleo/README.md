# Núcleo de regras: uma regra, um lugar

Claude Code, Codex e Grok leem arquivos de instrução diferentes. Sem cuidado,
você acaba com três versões da mesma regra, e uma delas sempre fica para trás.
Esta pasta resolve isso: as regras de comportamento ficam em um arquivo só, e
cada ferramenta recebe a sua cópia a partir dele.

## O que tem aqui

| Arquivo | O que é |
|---|---|
| `regras-duras.md` | O núcleo: regras que valem em toda conversa, em qualquer ferramenta. É um modelo. Troque, tire e acrescente o que for seu. |
| `CLAUDE.md` | Modelo do arquivo global do Claude Code. Importa o núcleo e guarda o que vale só no Claude Code. |
| `codex.md` | Modelo do arquivo global do Codex. O núcleo entra no lugar de `{{REGRAS_DURAS}}`. |
| `grok.md` | Modelo equivalente para o Grok CLI. Opcional. |
| `sincronizar.mjs` | Script opcional (pede Node.js) que gera as cópias do Codex e do Grok e confere se estão iguais à fonte. |

## Como se encaixa com as regras de roteamento

Este repositório tem duas camadas de regra. Elas se somam:

| Camada | Onde está | Do que trata |
|---|---|---|
| Núcleo de comportamento | Esta pasta | Como a IA deve agir: discordar quando o pedido está errado, não inventar dado, conferir antes de dizer "pronto", segurança, subagentes. |
| Roteamento de modelos | [`../AGENTS.md`](../AGENTS.md) e [`../CLAUDE.md`](../CLAUDE.md) | Qual modelo conduz, quais executam, limites de delegação, revisão e memória. |

Na instalação, o roteamento entra na parte "Só do Claude Code" do seu
`~/.claude/CLAUDE.md` e na parte "Só do Codex" do seu `~/.ia/codex.md`. O
núcleo fica em `~/.ia/regras-duras.md`. O pedido pronto de
[INSTALAR.md](../../INSTALAR.md) faz essa montagem e mostra o plano antes.

## Onde cada arquivo fica no computador

| Ferramenta | Arquivo que ela lê | Como recebe o núcleo |
|---|---|---|
| Claude Code | `~/.claude/CLAUDE.md` | Importa direto, com a linha `@~/.ia/regras-duras.md` |
| Codex | `~/.codex/AGENTS.md` | Cópia gerada pelo script |
| Grok CLI | `~/.grok/rules/01-regras-duras.md` | Cópia gerada pelo script |

No Windows, `~` é a sua pasta de usuário.

## Mudar uma regra

1. Edite `~/.ia/regras-duras.md` (nunca a cópia gerada).
2. Rode `node ~/.ia/sincronizar.mjs`. Ele guarda uma cópia do arquivo anterior
   quando esse arquivo não tinha sido gerado por ele.
3. Abra uma conversa nova em cada ferramenta e confirme que a regra foi lida.

Para só conferir, sem gravar: `node ~/.ia/sincronizar.mjs --check`.

Sem Node.js, peça ao próprio aplicativo: "Atualize a cópia das minhas regras no
Codex a partir de `~/.ia/regras-duras.md` e me mostre a diferença antes de
gravar."

## Cuidados

- Regra global vale em todos os seus projetos. Leia antes de instalar e mescle
  com o que você já usa. Não substitua um arquivo existente sem cópia de
  segurança.
- Regra de um projeto só fica no `AGENTS.md` da pasta do projeto, não aqui.
- Arquivo de regra curto funciona melhor. Mantenha o núcleo abaixo de 200
  linhas e leve o detalhe para arquivos ligados por link.
- O script recusa texto com travessão porque essa é uma das regras de escrita
  do modelo. Se você não usa essa regra, remova a linha de conferência dele.
