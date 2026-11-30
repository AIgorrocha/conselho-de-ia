# Conselho de IA

O jeito de trabalhar com IA que usamos no dia a dia, em um repositório só:
um agente principal que conduz, subagentes que executam, um revisor que só lê,
regras em um lugar só, memória compartilhada entre conversas e ferramentas, e a
passagem de bastão para continuar de onde parou. Vale para o Claude Code e para
o Codex, nos aplicativos ou no terminal, usando uma ferramenta só ou as duas.

Revisão **v2026.11.29**, de **29 de novembro de 2026**. É uma preferência de
trabalho, não um ranking entre fornecedores. Os nomes de modelo mudam com o
tempo; os papéis ficam.

[Abrir o site](https://aigorrocha.github.io/conselho-de-ia/) ·
[Escolher o caminho](CAMINHOS.md) · [Instalar](INSTALAR.md) ·
[Ler o método](GUIA.md) · [Ver o diagrama](diagrama/arquitetura-multimodelo.html)

## Comece por aqui

| Passo | O que fazer | Arquivo |
|---|---|---|
| 1 | Escolher: só Claude Code, só Codex ou as duas ferramentas | [CAMINHOS.md](CAMINHOS.md) |
| 2 | Instalar pelo aplicativo, com um pedido pronto | [INSTALAR.md](INSTALAR.md) |
| 3 | Treinar com dados fictícios | [exemplos/curso-agentes-skills](exemplos/curso-agentes-skills/LEIA-ME.md) |
| 4 | Usar no trabalho real, com revisão e passagem de bastão | [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md) e [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md) |

## O que tem aqui

| Assunto | Em uma frase | Onde está |
|---|---|---|
| Caminhos e modelos | Qual ferramenta usar, quem conduz e quem executa em cada caso | [CAMINHOS.md](CAMINHOS.md) |
| Método | A divisão de trabalho, os limites e o porquê de cada regra | [GUIA.md](GUIA.md) |
| Regras | Um núcleo de comportamento e o roteamento de modelos, iguais nas duas ferramentas | [regras/nucleo](regras/nucleo/README.md), `regras/CLAUDE.md`, `regras/AGENTS.md` |
| Subagentes | Executores e revisor com modelo e esforço fixos | `config/claude-agents`, `config/codex-agents` |
| Ciclo de qualidade | Revisor somente leitura e verificação do condutor | [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md) |
| Contexto | Condutor leve, limite de janela e painel de uso | [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md), [mods](mods/README.md) |
| Memória | Decisões e aprendizados que valem entre conversas e entre ferramentas | [memoria](memoria/README.md) |
| Passagem de bastão | Continuar em outra conversa ou na outra ferramenta, nos dois sentidos | [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md) |
| Segurança e operação | Continuidade, testes e cópias de segurança | [SEGURANCA-E-OPERACAO.md](SEGURANCA-E-OPERACAO.md) |
| Qualidade, contexto e dados | Critérios para validar memória, RAG e conectores | [QUALIDADE-CONTEXTO-DADOS.md](QUALIDADE-CONTEXTO-DADOS.md) |

## Quem conduz e quem executa

| Ferramenta | Dia a dia | Tarefa muito difícil | Revisão |
|---|---|---|---|
| Claude Code | Opus conduz, Sonnet executa | Fable, escolhido no seletor, conduz; Opus e Sonnet executam | `native-reviewer`, somente leitura |
| Codex | Sol conduz, Terra executa | Astra conduz; Sol e Terra executam | Revisor independente, em contexto novo |
| As duas | Cada uma com seu condutor; memória comum e passagem de bastão ligam as duas | Uma planeja ou faz, a outra executa ou revisa | Revisão cruzada opcional, somente leitura |

Regras que valem sempre: no máximo três subagentes ao mesmo tempo, um dono por
arquivo, resumo de até 400 palavras, subagente não cria subagente, quem fez não
aprova o próprio trabalho, e a execução continua no escopo autorizado enquanto
houver progresso ou alternativa permitida. Limites explícitos da tarefa, custo
aprovado e limites reais de serviço continuam valendo. O detalhe, com os nomes
exatos de modelo e de agente, está em
[CAMINHOS.md](CAMINHOS.md).

Delegação é política de instrução, não um mecanismo que inicia processos
sozinho. Arquivo de configuração não prova execução: confira o modelo e o
agente efetivos na atividade do aplicativo.

## Memória compartilhada

A memória comum é o [ai-memory](https://github.com/akitaonrails/ai-memory),
projeto open source de Fabio Akita, com licença MIT própria. Este repositório não
é um fork do servidor e não o redistribui: traz a camada de integração, o
pedido de instalação e a skill Project Brain, na pasta [memoria](memoria/README.md).
O ai-memory é obrigatório na arquitetura completa. Sem ele dá para estudar o
método com a passagem de bastão por arquivo, declarando a memória como pendente.

Memória é histórico, não ordem: código, teste e configuração atuais são a
verdade. Ela não transfere conversa, permissões nem autorizações.

## Trabalhar com as duas ferramentas

O caminho padrão é a passagem de bastão manual: você fecha a etapa em uma
ferramenta, deixa a passagem e continua na outra, em conversa nova, com a mesma
pasta aberta. Funciona nos dois sentidos e em qualquer versão dos aplicativos.
O passo a passo está em [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md).

O exemplo de estudo em `exemplos/curso-agentes-skills/` planeja com Opus e
Sonnet e executa com Sol e Terra, com revisão independente do Astra. É uma
sequência para treinar a passagem, não uma obrigação de planejar em uma
ferramenta e executar na outra.

Conectores para uma ferramenta chamar a outra sem trocar de janela existem e
são opcionais. Estão nas seções avançadas abaixo.

## O que este kit não faz

- Não instala aplicativos nem CLIs e não inclui autenticação.
- Não substitui as suas configurações: os exemplos são para mesclar.
- Não altera modelo ou esforço de uma conversa já aberta.
- Não concede autorização para enviar, publicar, pagar, apagar, fazer commit,
  push ou deploy.

O protocolo reutilizável está em `prompts/multimodelo.md`. Pode ser colado na
conversa ou instalado como prompt personalizado, se a sua versão tiver suporte.
O [roteador experimental para CLIs](roteadores/README.md) usa papéis explícitos
e não é ativado por este kit.

## Configuração avançada e adaptadores opcionais de terminal

### Regras

| Arquivo do kit | Destino |
|---|---|
| `regras/AGENTS.md` | `~/.codex/AGENTS.md` |
| `regras/CLAUDE.md` | `~/.claude/CLAUDE.md` |
| `regras/grok-rules-routing.md` | `~/.grok/rules/00-routing.md` |
| `regras/nucleo/` | `~/.ia/`, o núcleo de comportamento comum às ferramentas ([como funciona](regras/nucleo/README.md)) |

Leia e mescle com as instruções existentes. No Windows, `~` representa o diretório
do usuário. Ajuste os caminhos para sua instalação.

### Configurações e agentes

| Arquivo do kit | Destino ou uso |
|---|---|
| `config/codex-config.toml` | Mesclar em `~/.codex/config.toml` |
| `config/claude-settings.json` | Mesclar os campos públicos em `~/.claude/settings.json` |
| `config/grok-config.toml` | Mesclar em `~/.grok/config.toml` |
| `config/grok-delegation-config.toml` | Perfil isolado em `~/.grok-delegation/config.toml` |
| `config/claude-agents/native-worker.md` | `~/.claude/agents/native-worker.md`, Sonnet em `high` |
| `config/claude-agents/native-worker-medium.md` | `~/.claude/agents/native-worker-medium.md`, Sonnet em `medium` |
| `config/claude-agents/native-reviewer.md` | `~/.claude/agents/native-reviewer.md`, revisor somente leitura, Sonnet em `high` |
| `config/claude-agents/opus-worker.md` | `~/.claude/agents/opus-worker.md`, execução média em Opus quando Fable conduz |

No Claude, escolha esses agentes customizados para fixar modelo e esforço, em vez
de um agente embutido que force outro modelo. No Codex, o exemplo de
`config.toml` vem na configuração de tarefa difícil: Astra abre as conversas e
`[agents]` define Sol como trabalhador nativo padrão, com Terra para tarefas
simples. Para o dia a dia (Sol conduz, Terra executa), veja a seção 4 de
[CAMINHOS.md](CAMINHOS.md). Confira o modelo efetivo no seletor e na atividade do aplicativo. Ao usar um adaptador de terminal, confira também os registros da CLI.
Disponibilidade e nomes podem variar conforme versão e assinatura.

Para agentes Codex nomeados, há Sol, Terra e Astra em `config/codex-agents/`.
Copie-os para `~/.codex/agents/` e use o mecanismo de agentes da sua versão.

### Ciclo de qualidade

Em mudança de risco médio ou alto, o resultado de quem implementou passa por um
revisor de contexto limpo e somente leitura, com critérios de aceite escritos:
`native-reviewer` no Claude Code, `astra_reviewer` no Codex. Reprovou, os achados
voltam para correção e nova revisão enquanto houver caminho viável dentro do
escopo autorizado. O condutor faz o papel de crítico e prova o resultado com
teste local antes de aceitar. O passo a passo e os pedidos prontos estão em `CICLO-DE-QUALIDADE.md`.

### Skills

Copie as pastas ativas de `skills/` para o diretório da ferramenta, por exemplo
`~/.agents/skills/` ou `~/.claude/skills/`:

- `cross-model-memory`: planejamento, execução, revisão e memória comum obrigatória.
- `grok-delegation`: leitura isolada, PTY no Windows, limites e síntese.
- `claude-worker`: chamada delimitada ao Sonnet ou revisão pelo Opus.
- `project-brain`: fechamento de sessão, que grava na memória só o que é durável.

O ai-memory é obrigatório na arquitetura ensinada e não vem instalado no kit.
MCP (Model Context Protocol, protocolo de contexto e ferramentas) conecta cada
cliente compatível e autorizado ao servidor escolhido. Não conecta qualquer
aplicativo universalmente. Instalação, organização pessoal/empresarial e testes
ficam em [memoria/README.md](memoria/README.md).
Não publique endpoints ou credenciais.

### Claude para Codex, plugin opcional

O caminho padrão para trocar de ferramenta é a passagem manual de
[PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md). O plugin abaixo é uma opção
para quem quer delegar sem trocar de janela.

O [plugin oficial `openai/codex-plugin-cc`](https://github.com/openai/codex-plugin-cc)
oferece `/codex:rescue` para delegar trabalho e `/codex:transfer` para criar uma
sessão Codex continuável no App/TUI. `/codex:review` é somente leitura e não
implementa o plano. A auditoria local do autor em 23/10/2026 encontrou a versão
1.0.6 instalada e habilitada; isso não comprova disponibilidade no aluno.

Para estudar a passagem opcional de 23/10/2026 com Sol/Terra/Astra, use a passagem
sanitizada e sessão nova no Codex App. Verifique comandos, modelo, esforço e subagentes efetivos
antes de usar o plugin. Não presuma que uma chamada rescue permita toda a cadeia
nativa. Transfer importe somente sessão sintética, sem transcrição privada.
Se o plugin não estiver disponível, use `PASSAGEM.md` manualmente. O plugin não
instala memória nem transfere permissões; ai-memory é uma consulta separada.

### Conector Claude por CLI, opcional

Este adaptador chama um executável de terminal. O exercício inicial no aplicativo pode usar a passagem manual descrita acima. Confira os requisitos abaixo ao escolher experimentar o conector.

Copie `bin/claude-worker.ps1` para uma pasta local de scripts. Exemplo de revisão:

```powershell
powershell -NoProfile -File .\bin\claude-worker.ps1 -TaskFile .\pacote.md -Workspace C:\trabalho\projeto -Model claude-opus-5-5 -Effort high -TimeoutSeconds 180
```

O padrão é somente leitura. `-Write` autoriza escrita apenas com Sonnet, dentro do
workspace atribuído. O prompt segue pela entrada padrão (STDIN), preservando
aspas e acentos no PowerShell 5.1. O conector desativa hooks, MCP e redelegação
para essa chamada. Exige Claude Code instalado e autenticado; ajuste o executável
com `-ClaudeExecutable <caminho-do-binario>` quando necessário. No Windows, use
o `claude.exe` nativo; shims `.cmd`, `.bat` e `.ps1` são recusados.

O contador de turnos do CLI não garante orçamento. O timeout limita o tempo e
retorna `124` ao encerrar o processo iniciado. Confira também resultado,
ferramentas negadas e uso reportado. `--bare` pode desativar a autenticação por
assinatura esperada; não é usado neste conector.

`bin/grok-prompt-clean.py` é um filtro local opcional para quem configura hooks de
memória. O kit não instala hooks nem conecta servidores por conta própria.

## Validação

No aplicativo, confirme a leitura das instruções e a chamada dos agentes do
exemplo. Compare a entrega com `contexto.md`, `casos.md` e o gabarito. Registre
modelo, esforço e resultado observado. Uma configuração presente em disco
precisa dessa conferência na versão instalada.

### Verificação local dos adaptadores, opcional

O comando abaixo usa PowerShell para conferir os arquivos do kit.

```powershell
powershell -NoProfile -File .\bin\test-multimodel-routing.ps1
```

O teste padrão confere coerência e proteções sem chamar modelos ou publicar.
Testes sintéticos não comprovam autenticação, disponibilidade, consumo ou
estabilidade da sua instalação. Faça um smoke test delimitado em workspace
descartável antes de usar em trabalho real.

## Publicação

O site estático usa GitHub Pages com a branch `main` e a raiz do repositório.
`index.html` e `diagrama/arquitetura-multimodelo.html` distinguem a orquestração
da memória comum, que tem servidor próprio. O diagrama preserva o exemplo opcional de
passagem de 23/10/2026. O PNG antigo é um registro histórico
de 07/10/2026 e não acompanha as revisões atuais. O site não tem backend nem coleta
de formulários. O preparador Windows só instala o binário quando executado
com `-Aplicar`.

## Limites e segurança

- Cada pacote tem objetivo, escopo, dono, entrega verificável e condições de parada.
- Continue o trabalho autorizado enquanto houver progresso ou alternativa permitida.
  Respeite cancelamento, limites explícitos da tarefa, recursos, custo financeiro
  aprovado e limites reais do serviço. O conector Claude mantém timeout de 180 segundos.
- Repetição improdutiva exige diagnóstico e mudança de abordagem. Bloqueio real
  deve trazer evidência e recuperação tentada. Sínteses até 400 palavras.
- Credenciais e dados de clientes ficam fora de Git e dos pacotes de revisão.
- Ações públicas, financeiras, destrutivas ou irreversíveis exigem autorização
  explícita. O kit não concede autorização de commit, push ou deploy.
- Subagentes podem aumentar tokens. Economia depende de medição do custo total,
  incluindo coordenação, tempo humano, retrabalho e risco.

## Referências

[Subagentes do Codex](https://learn.chatgpt.com/docs/agent-configuration/subagents),
[subagentes do Claude Code](https://code.claude.com/docs/en/sub-agents) e
[modelos do Claude Code](https://code.claude.com/docs/en/model-config).

A revisão tem data e base de comparação; o commit que a entregar deve ser
conferido no histórico Git. Não há promessa de sincronização automática entre
este kit público, instalações pessoais, plugins e servidores dos alunos.
