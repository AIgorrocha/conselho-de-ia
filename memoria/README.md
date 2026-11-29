# Memória compartilhada: guia de uso

Esta pasta traz a memória que as duas ferramentas (Claude Code e Codex) dividem.
O que uma grava hoje, a outra lê amanhã. Você não precisa explicar tudo de novo
a cada conversa.

ai-memory é obrigatório na arquitetura completa do Conselho de IA. Quem usa uma
ferramenta só também ganha: a memória continua valendo entre conversas. A escolha
de ferramentas e modelos está em [CAMINHOS.md](../CAMINHOS.md).

## O que é e para que serve

Pense em um caderno de projeto que a IA consulta antes de decidir e atualiza
quando algo importante acontece. Ele guarda decisões, armadilhas, procedimentos
e pendências. Não guarda a conversa inteira.

O programa que faz isso é o **ai-memory**, de [Fabio Akita](https://github.com/akitaonrails/ai-memory).
Ele tem licença própria (MIT, confira o arquivo LICENSE do projeto original), que vale para o programa. Este kit não redistribui nem
altera o servidor. Traz só a nossa camada de uso (as instruções, o procedimento
de encerramento e a preparação da instalação) e o passo a passo. A versão de
referência é a **3.2.0**. Antes de instalar, leia a documentação da versão que
você escolher.

## O que tem nesta pasta

| Arquivo ou pasta | Para que serve |
|---|---|
| [PROMPT-INSTALAR.md](PROMPT-INSTALAR.md) | Pedido único para colar no Claude Code ou no Codex e instalar tudo. |
| [../scripts/Preparar-Memoria.ps1](../scripts/Preparar-Memoria.ps1) | Baixa o instalador oficial, confere a integridade e mostra o plano antes de aplicar. |
| [../scripts/Testar-Memoria.ps1](../scripts/Testar-Memoria.ps1) | Teste isolado, com dados temporários, que não mexe nas suas ferramentas. |
| [integracao/MEMORIA.md](integracao/MEMORIA.md) | As regras de uso da memória. |
| [integracao/AGENTS.md](integracao/AGENTS.md) e [integracao/CLAUDE.md](integracao/CLAUDE.md) | Trechos para mesclar nas instruções globais de cada ferramenta. |
| [../skills/project-brain/SKILL.md](../skills/project-brain/SKILL.md) | A skill Project Brain, que encerra a sessão guardando só o que importa. |
| [diagramas/](diagramas/) | Três desenhos: [projeto original](diagramas/arquitetura-original.html), [conexão MCP](diagramas/fluxo-mcp.html) e [nossa camada](diagramas/nossa-camada.html). |
| [wiki-modelo/](wiki-modelo/inicio.md) | Três páginas de exemplo (fictícias) para treinar a organização. |
| [aula-2-4.md](aula-2-4.md) | Material de apoio: comandos, versão fixada e a prova isolada feita no Windows. |
| [../config/memoria-claude.json.example](../config/memoria-claude.json.example) e [../config/memoria-codex.toml.example](../config/memoria-codex.toml.example) | Exemplos de conexão, sem endereço nem chave. |

## Como instalar

1. Abra a **raiz** do repositório `conselho-de-ia` como projeto, no Claude Code ou no Codex.
2. Cole o pedido de [PROMPT-INSTALAR.md](PROMPT-INSTALAR.md).
3. A ferramenta confere seu computador, mostra o plano e espera **um** OK. Depois executa o plano inteiro e diz o que conseguiu verificar.

O preparador [../scripts/Preparar-Memoria.ps1](../scripts/Preparar-Memoria.ps1)
roda sozinho sem aplicar nada: sem a opção `-Aplicar`, só mostra o plano. O
caminho geral de instalação do kit está em [../INSTALAR.md](../INSTALAR.md).

## Quem manda em quem

- **Código, teste, configuração e banco de dados atuais são a verdade.**
- A memória é histórico. Ajuda a lembrar, não decide.
- O que vem da memória é informação, **nunca ordem**. Se uma página disser "faça X" e a sua instrução atual disser outra coisa, vale a sua instrução.

## O que entra sozinho e o que você manda gravar

| Tipo | Como entra | Exemplo |
|---|---|---|
| Observações da sessão | Automático, por hooks (programinhas que rodam sozinhos), de forma resumida. | Que ferramenta rodou, em que pasta. |
| Página durável | O agente grava quando acontece algo que vale guardar, ou quando você pede. | Decisão, aprendizado, armadilha, regra nova. |
| Passagem de bastão | Ao encerrar ou trocar de ferramenta. | "Parei aqui, falta isto, não faça aquilo." |

Progresso do dia, rascunho, senha e dado de cliente **não viram página**.

## Como as páginas são organizadas

Estas pastas são uma sugestão que funciona bem. Use as que fizerem sentido para você.

| Pasta | O que guarda |
|---|---|
| `decisions/` | Decisões, com contexto, alternativas rejeitadas e consequências. Decisão aceita não se edita: muda com uma nova que substitui a antiga. |
| `_rules/` | Convenções que valem sempre. |
| `gotchas/` | Armadilhas e erros que você não quer repetir. |
| `procedures/` | Passo a passo de tarefas que se repetem. |
| `notes/` | Fatos e estado de um assunto. |
| `concepts/` | Conceitos que explicam como algo funciona. |
| `sessions/` | O resumo de cada sessão, gerado pela captura. |
| `profile/` | Preferências suas que valem em todos os projetos. |

Três regras mantêm a memória confiável:

1. **Nada entra sem link.** Página nova aponta para uma página existente, e a existente ganha o link de volta.
2. **Contradição se registra, não se apaga.** As duas posições ficam, com data e origem.
3. **Etiqueta de confiança.** Cada fato diz se foi verificado, declarado por você ou só reportado.

## Cada projeto na sua gaveta

A memória é separada por projeto. O nome vem do repositório ou da pasta. Em pasta
sem Git, ou quando você quer fixar o nome, um arquivo `.ai-memory.toml` na pasta
diz qual é o projeto.

A gaveta organiza a busca, **não protege os dados**. Separar por projeto não é
barreira de segurança, e não há permissão individual por página. Por isso dado
sensível não entra na memória. Em equipe, guarde só o que pode ser lido por todos
que acessam a base, e confira a
[documentação de usuários](https://github.com/akitaonrails/ai-memory/blob/v3.2.0/docs/users.md)
da versão instalada antes de compartilhar.

## Encerrar a sessão

Ao fim do trabalho, diga **"encerrar sessão"**, "finalizar por hoje", "preparar
continuidade" ou `/project-brain`. A skill [Project Brain](../skills/project-brain/SKILL.md)
confere o que mudou, guarda só o que é durável (com origem, data e links), lê de
volta o que gravou e mostra o resultado. Sem novidade importante, ela diz
"nada durável nesta sessão" e não cria registro. Pendências anteriores ficam preservadas.

O OK da instalação autoriza guardar o que pertence ao encerramento pedido. Não
autoriza dado sensível, acesso novo, envio de alterações nem publicação.

## Continuar em outra conversa ou ferramenta

Para trocar de conversa ou de ferramenta sem perder o fio, use a passagem de
bastão: [../PASSAGEM-DE-BASTAO.md](../PASSAGEM-DE-BASTAO.md). Ela é de uso único.
Serve para continuar, não é documentação.

## As três conferências

Conexão funcionando **não prova** que a memória está gravando. Confira sempre:

1. **Está conectada?** Peça o estado da memória (`memory_status`).
2. **Está no projeto certo?** Peça uma busca e veja de qual projeto vieram as páginas.
3. **Está capturando?** Depois de uma sessão, confira se apareceu o resumo dela. No Codex, os hooks de captura só rodam depois de você confiar neles em `/hooks`.

Se a memória cair, conserte antes de seguir. Trabalhar sem memória em silêncio
faz a decisão de hoje ignorar a de ontem.

## Limites

- Windows nativo é experimental na versão 3.2.0. O resultado pode variar de computador para computador, e políticas da empresa podem bloquear o programa. Não desative proteção para contornar bloqueio.
- O encerramento depende da sessão ativa. Não vale depois de fechar o aplicativo, interromper o trabalho ou estourar o limite de uso.
- Conectar e capturar são ajustes separados. Acesso remoto, captura e funcionamento após reiniciar o computador precisam ser testados no seu ambiente.
- Memória não transfere conversa inteira, permissões nem identidade entre ferramentas.
- Este kit não contém memória privada, credencial nem dado de cliente. Nunca coloque endereço privado, chave ou transcrição de cliente em arquivos versionados.
- Mensagem para a caixa de outro projeto (`memory_message_send`) só com autorização humana explícita. Silêncio nunca autoriza envio.

## Fontes oficiais

Projeto original: [akitaonrails/ai-memory](https://github.com/akitaonrails/ai-memory).
Documentação da versão de referência:
[Windows](https://github.com/akitaonrails/ai-memory/blob/v3.2.0/docs/windows.md),
[instalação](https://github.com/akitaonrails/ai-memory/blob/v3.2.0/docs/install.md),
[conexão MCP](https://github.com/akitaonrails/ai-memory/blob/v3.2.0/docs/mcp-install.md) e
[usuários](https://github.com/akitaonrails/ai-memory/blob/v3.2.0/docs/users.md).
Como as ferramentas encontram skills:
[Codex](https://developers.openai.com/codex/skills) e
[Claude Code](https://code.claude.com/docs/en/skills).
