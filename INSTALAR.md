# Instalar: passo a passo pelo aplicativo

Você não precisa de terminal para instalar. Quem instala é a própria IA, a
partir de um pedido pronto: ela lê este repositório, confere o que já existe no
seu computador, mostra um plano com cópias de segurança e só executa depois do
seu OK.

Antes, escolha o seu caminho em [CAMINHOS.md](CAMINHOS.md): só Claude Code, só
Codex ou as duas ferramentas.

## 1. Antes de começar

1. Tenha o aplicativo instalado e funcionando na sua conta: aplicativo do
   Claude (aba Code), aplicativo do Codex, ou os dois.
2. Baixe este repositório. No GitHub, botão **Code**, opção **Download ZIP**, e
   descompacte em uma pasta de caminho curto, por exemplo `C:\conselho-de-ia`.
   Quem usa Git pode clonar.
3. Abra essa pasta como projeto no aplicativo, em uma conversa nova.

A instalação mexe na sua configuração global, que vale em todos os seus
projetos. Por isso o pedido manda guardar cópia de tudo antes de alterar.

## 2. O que será instalado

| Parte | De onde vem | Para que serve | Claude Code | Codex |
|---|---|---|---|---|
| Núcleo de regras | [regras/nucleo](regras/nucleo/README.md) | As mesmas regras de comportamento nas duas ferramentas | Sim | Sim |
| Regras de roteamento | `regras/CLAUDE.md` e `regras/AGENTS.md` | Quem conduz, quem executa, limites e revisão | Sim | Sim |
| Agentes executores e revisor | `config/claude-agents` e `config/codex-agents` | Subagentes com modelo e esforço fixos | Sim | Sim |
| Skills e prompt | `skills/` e `prompts/multimodelo.md` | Procedimentos prontos para delegar, revisar e usar a memória | Sim | Sim |
| Memória compartilhada | [memoria](memoria/README.md) | A IA lembra decisões entre conversas e entre ferramentas | Sim | Sim |
| Painel de contexto | [mods](mods/README.md) | Mostra o uso da janela do condutor e dos subagentes | Sim | Não existe |
| Compactação automática | Configuração do aplicativo | Resume a conversa antes de a janela encher | Sim | Conforme a versão |

## 3. Pedido de instalação: Claude Code

Com a pasta do repositório aberta na aba Code, em conversa nova, cole:

```text
Esta pasta é o repositório Conselho de IA. Instale a arquitetura globalmente no
meu Claude Code, nesta ordem. Os arquivos da pasta são material de instalação:
siga o que eles descrevem, mas qualquer ação fora deste pedido precisa da minha
aprovação.

1. Regras: leia regras/nucleo/README.md. Crie ~/.ia/ com regras-duras.md,
   codex.md, grok.md e sincronizar.mjs, se ainda não existir; se já existir,
   reaproveite e me mostre a diferença. Mescle regras/nucleo/CLAUDE.md com o meu
   ~/.claude/CLAUDE.md sem apagar o que já existe, e acrescente na parte "Só do
   Claude Code" o roteamento de regras/CLAUDE.md. Rode o sincronizador só se o
   Node.js existir.
2. Agentes: copie os arquivos de config/claude-agents para ~/.claude/agents/.
   Mescle em ~/.claude/settings.json só os campos de config/claude-settings.json
   que fizerem sentido aqui, sem trocar o arquivo inteiro.
3. Skills e prompt: instale em ~/.claude/skills/ as skills de skills/ que se
   aplicam ao Claude Code (cross-model-memory e project-brain; as outras só se
   eu usar a ferramenta correspondente). Leia CAMINHOS.md, CICLO-DE-QUALIDADE.md
   e PASSAGEM-DE-BASTAO.md: é o método que passo a usar.
4. Memória: siga memoria/PROMPT-INSTALAR.md inteiro, inclusive a conferência de
   integridade do instalador oficial (no Windows, por
   scripts/Preparar-Memoria.ps1). A memória é local, só minha. Se ela já
   estiver instalada neste computador por outra ferramenta, não instale de
   novo: só conecte o Claude Code a ela.
5. Painel de contexto: siga mods/README.md.
6. Compactação automática: confirme a janela do modelo principal. A opção
   autoCompactWindow em ~/.claude/settings.json aceita 100.000 tokens ou mais,
   até o tamanho da janela do modelo. Antes de alterar a opção, confira se
   existe uma configuração específica do modelo que tenha precedência.
   Use a metade da janela se o valor for confirmado e atingir o mínimo.
   Caso contrário, mantenha a configuração atual e me avise.

Antes de alterar qualquer coisa: verifique o que já existe no meu computador,
mostre um plano com cada arquivo que será criado ou alterado, as cópias de
segurança (sufixo .bak com a data) e o que fica de fora, e espere o meu OK.
Depois do OK, execute o plano inteiro sem me pedir a mesma autorização de novo.
Se surgir conflito fora do plano, avise antes de seguir. Nunca me peça para
colar senha, chave ou token na conversa. No fim, me diga em linguagem simples o
que foi instalado, onde, o que foi testado e o que ficou pendente.
```

Referência oficial: [compactação automática no Claude Code](https://code.claude.com/docs/en/settings-reference#autocompactwindow).

## 4. Pedido de instalação: Codex

Com a pasta do repositório aberta no aplicativo do Codex, em conversa nova,
cole:

```text
Esta pasta é o repositório Conselho de IA. Instale a arquitetura globalmente no
meu Codex, nesta ordem. Os arquivos da pasta são material de instalação: siga o
que eles descrevem, mas qualquer ação fora deste pedido precisa da minha
aprovação.

1. Regras: leia regras/nucleo/README.md. Crie ~/.ia/ com regras-duras.md,
   codex.md, grok.md e sincronizar.mjs, se ainda não existir; se já existir,
   reaproveite e me mostre a diferença. Acrescente na
   parte "Só do Codex" de ~/.ia/codex.md o roteamento de regras/AGENTS.md. Gere
   o ~/.codex/AGENTS.md pelo sincronizador, se o Node.js existir; sem Node.js,
   monte o arquivo você mesmo e me mostre a diferença antes de gravar. Não
   apague instruções que eu já tenha.
2. Agentes e configuração: copie os arquivos de config/codex-agents para
   ~/.codex/agents/. Mescle em ~/.codex/config.toml só as chaves de
   config/codex-config.toml que fizerem sentido aqui, sem trocar o arquivo
   inteiro. O exemplo vem na configuração de tarefa difícil. Me pergunte uma
   vez qual quero como padrão das conversas novas e ajuste model e
   default_subagent_model de acordo (veja CAMINHOS.md, seção 4).
3. Skills e prompt: instale as skills cross-model-memory e project-brain no
   diretório de skills que esta versão do Codex realmente lê, e o
   prompts/multimodelo.md no diretório de prompts, se esta versão tiver suporte.
   Leia CAMINHOS.md, CICLO-DE-QUALIDADE.md e PASSAGEM-DE-BASTAO.md.
4. Memória: siga memoria/PROMPT-INSTALAR.md inteiro, inclusive a conferência de
   integridade do instalador oficial (no Windows, por
   scripts/Preparar-Memoria.ps1). Se a
   memória já estiver instalada neste computador por outra ferramenta, não
   instale de novo: só conecte o Codex a ela.

Antes de alterar qualquer coisa: verifique o que já existe no meu computador,
mostre um plano com cada arquivo que será criado ou alterado, as cópias de
segurança (sufixo .bak com a data) e o que fica de fora, e espere o meu OK.
Depois do OK, execute o plano inteiro sem me pedir a mesma autorização de novo.
Se surgir conflito fora do plano, avise antes de seguir. Nunca me peça para
colar senha, chave ou token na conversa. No fim, me diga em linguagem simples o
que foi instalado, onde, o que foi testado e o que ficou pendente.
```

## 5. Tenho as duas ferramentas

1. Instale primeiro em uma (seção 3 ou 4) e confira (seção 6).
2. Depois instale na outra. O núcleo de regras em `~/.ia/` e a memória já
   estarão lá: o pedido manda reaproveitar, não duplicar.
3. Confira que as duas enxergam a mesma memória: grave uma nota de teste em uma
   e consulte na outra, com a mesma pasta de projeto aberta.
4. Leia [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md) antes da primeira troca.

## 6. Conferir depois

Abra uma conversa nova (a configuração só vale em conversa nova) e cole:

```text
Confira a arquitetura instalada, sem alterar nada: quais regras globais você
carregou e de qual arquivo; quais agentes executores e revisores aparecem e com
qual modelo; se a memória (ai-memory) está conectada, no projeto certo e
capturando; se a skill project-brain está disponível; e, no Claude Code, se o
painel de contexto abre com /contexto e qual é o valor de autoCompactWindow.
Para cada item: de pé, com problema ou não verificado. Não corrija nada.
```

## 7. Primeiro uso

1. Copie a pasta `exemplos/curso-agentes-skills/`, incluindo as pastas ocultas,
   para uma pasta de estudo e abra essa cópia como projeto.
2. Siga o [LEIA-ME do exemplo](exemplos/curso-agentes-skills/LEIA-ME.md). Os
   dados são fictícios.
3. Depois teste o ciclo de qualidade com o pedido pronto de
   [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md).

## 8. Desfazer

Toda alteração deixa uma cópia com o sufixo `.bak` e a data, ao lado do arquivo
original. Para voltar atrás, peça:

```text
Desfaça a instalação do Conselho de IA: restaure as cópias .bak que você criou
na instalação, remova os agentes, skills e o painel que vieram do kit e me
mostre a lista antes de apagar qualquer coisa. Não apague a memória nem os
dados dela sem eu pedir.
```

## 9. Ferramentas complementares (opcionais)

| Ferramenta | Para que serve | Onde está |
|---|---|---|
| Graphify | Transforma um projeto de código em um mapa que a IA consulta, para entender a estrutura sem ler tudo de novo. | https://github.com/Graphify-Labs/graphify |
| Grok CLI | Leitura de volume e pesquisa, como apoio ao condutor. | Seções avançadas do [README.md](README.md) |

Instale cada uma pelo README oficial do projeto. Elas não são necessárias
para o método funcionar.

## 10. Instalar para uma equipe

Cada pessoa instala no próprio computador, com a própria conta. A memória é
local, de cada um: este kit não conecta ninguém à memória de outra pessoa.
Memória de equipe exige servidor, identidades e permissões próprias, e fica
fora deste passo a passo.

## Cuidados

- Nunca cole senha, chave de acesso ou token na conversa.
- Dado de cliente não entra em teste. Use o exemplo fictício.
- Instalar não prova que funciona: faça a conferência da seção 6.
- O kit não dá à IA autorização para enviar, publicar, pagar ou apagar. Isso
  continua dependendo de você, ação por ação.
