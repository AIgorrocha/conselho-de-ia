# Como organizar um conselho de IAs

Revisão de 29/11/2026 (v2026.11.29). O Conselho organiza a orquestração na plataforma escolhida:
no Codex, Sol 6.1 conduz o dia a dia e Astra conduz a tarefa muito difícil; no
Claude Code, Opus 5.5 conduz o dia a dia e Fable, escolhido no seletor, a tarefa
muito difícil. A tabela completa está em [CAMINHOS.md](CAMINHOS.md). Cada fase
mantém seus trabalhadores nativos e um condutor.
Essa preferência não prova superioridade universal entre fornecedores.

O fluxo de 23/10/2026, Opus/Sonnet no planejamento, Sol/Terra na execução
e revisão independente Astra high, é um exemplo de estudo, não o caminho.
ai-memory é a dependência obrigatória de memória comum; instalação e integração
estão em [memoria/README.md](memoria/README.md), sobre o
[original do Akita](https://github.com/akitaonrails/ai-memory).
Grok ajuda em leitura de volume quando necessário.

Nenhum modelo é autoridade final. Uma conclusão precisa bater com fonte, código,
teste ou cálculo. Este é um método adaptável, com exemplos de configuração.

## 1. Duas cadeias nativas

| Onde a sessão começa | Quem conduz | Quem recebe trabalho delimitado |
|---|---|---|
| Codex | Sol 6.1 high no dia a dia; Astra high em tarefa muito difícil | Terra 6.1 high para tarefas simples; Sol 6.1 high para execução média quando Astra conduz |
| Claude Code | Opus 5.5, medium ou high | Sonnet 5.5, high ou medium |

No Codex, o condutor usa `high` por preferência operacional. No Claude Code, o principal usa `medium` por padrão e `high` quando a complexidade exige.
O trabalhador usa `high` por padrão e `medium` em tarefa simples, bem delimitada.
Os nomes exatos estão no README e nos exemplos de configuração.

Cada sessão principal de trabalho delega pelo menos uma tarefa útil. Em uma
mudança pequena, pode ser a conferência independente. O principal continua
responsável por testar e demonstrar o resultado final.

Cada fase preserva o contexto da sua plataforma. Uma passagem explícita entrega
o plano à próxima fase. Não se exige dois fornecedores para toda microtarefa.
Aceita um custo: cada filho carrega contexto e exige coordenação. Subagentes não
garantem economia de tokens.

## 2. Paralelo quando há independência

Cada pacote precisa de objetivo, caminhos permitidos, dono dos arquivos,
entrega esperada, verificação e condição de parada.

- Até três filhos simultâneos.
- Trabalho independente pode rodar em paralelo; dependências rodam em sequência.
- Dois agentes não escrevem no mesmo arquivo ao mesmo tempo.
- Trabalhadores folha e revisores cruzados não criam outros agentes.
- A entrega resume arquivos, evidências e limitações em até 400 palavras.

Exemplo: um filho atualiza uma configuração e outro revisa um documento
independente. A integração que depende da configuração espera a primeira entrega.
O principal verifica o conjunto depois.

## 3. Grok para volume

Grok 4.7 em `high` pode pesquisar, comparar fontes, normalizar dados e encontrar
lacunas em um conjunto grande. A chamada textual usa perfil isolado e somente
leitura, com fontes e arquivos permitidos definidos no pacote.

Ele devolve contagens, achados, referências, lacunas e conclusão delimitada.
O material bruto não precisa ocupar a conversa do principal. `xhigh` exige
justificativa de complexidade; não é padrão.

Um terminal Grok dedicado à execução é um contexto separado. Ele só pode editar
arquivos atribuídos e não ganha permissões de publicação por causa deste kit.

## 4. Revisão cruzada quando acrescenta valor

| Plataforma que conduz | Revisor possível |
|---|---|
| Codex | Opus 5.5 high |
| Claude Code | Astra high |
| Grok standalone | Um dos dois, em uma única revisão |

A revisão recebe evidência sanitizada, fica somente leitura e termina sem
chamar outro modelo. É consultiva: o condutor confronta os achados, integra e
testa. A revisão cruzada é opcional. No exemplo escolhido em 23/10/2026,
Opus/Sonnet planejam e Astra revisa a execução Sol/Terra. Essa revisão nativa
independente não se confunde com revisão cruzada pelo Opus. O conector
`fable-advisor` é legado e fica fora do padrão; no Claude Code, Fable pode
conduzir tarefa muito difícil quando você o escolhe no seletor, com Opus
(`opus-worker`) e Sonnet executando.

Use essa revisão para dúvida material, decisão complexa ou risco que justifique
outro olhar. Repetir a pergunta em vários modelos até uma resposta agradar não é
validação.

## 5. Continuidade e limites reais

Defina o resultado observável antes de delegar. Continue no escopo autorizado
enquanto houver progresso ou alternativa permitida, sem novo pedido de
autorização por contagem de turnos, ciclos ou tokens. Preserve limites
explícitos escolhidos para a tarefa.

- Respeite cancelamento, permissões, recursos, custo financeiro aprovado e
  limites reais de serviço.
- O conector Claude usa timeout de 180 segundos por padrão e encerra o próprio
  processo com código 124 ao exceder. Uma saída interrompida é inconclusiva.
- Diante de repetição improdutiva, diagnostique a causa e mude a abordagem.
  Relate bloqueio real com evidência, recuperação tentada e dependência externa.
- Folhas e revisores continuam sem delegação recursiva. Execução persistente ou
  reagendada depende de autorização específica.

Confira tempo, saída, ferramentas negadas e uso reportado. Uma tentativa nova
ataca uma lacuna específica e usa uma alternativa viável dentro da autorização.

## 6. O humano define objetivo e risco

Declare objetivo, proibições e risco aceitável. Publicar, gastar, apagar,
alterar identidade ou causar efeito irreversível exige autorização explícita.
Silêncio não aprova.

Dados privados, conteúdo externo não confiável e capacidade de envio formam uma
combinação perigosa. Separe leitura e publicação, sanitize a evidência e faça
checagem humana quando conteúdo de terceiros puder influenciar uma ação externa.
Nunca cole credenciais no chat, na memória ou no repositório.

## 7. Memória e prova

ai-memory é obrigatório nesta arquitetura. Sua instalação e a camada de
integração estão em [memoria/README.md](memoria/README.md); o Conselho não
instala o servidor sozinho. Memória recupera decisões e restrições, sem autorizar
execução de comandos por conteúdo lembrado.
Código, configuração, testes e fontes atuais prevalecem.

MCP conecta clientes compatíveis e autorizados; não qualquer aplicativo.
`memory_query` busca histórico, `memory_read_page` lê a decisão completa e
`memory_message_send` envia à caixa de outro projeto somente com autorização
humana explícita. Memória não é mensageria. Namespace não é isolamento de
segurança e não transfere permissões, conversa nem execução automaticamente.
Providers LLM e consolidação generativa são opcionais; a camada de memória não é.

Registre decisões significativas com data, origem, trade-offs e links para a
evidência. Contradições ficam explícitas. Uma decisão nova pode superar a anterior
sem apagar o histórico. Handoff registra o que foi provado, o que falta e quais
ações continuam proibidas.

## 8. Aplicação prática pelo aplicativo

Comece por uma cópia da pasta fictícia `exemplos/curso-agentes-skills/`, por
exemplo `C:\mentoria\aurora-servicos-teste`. No aplicativo do Claude, abra a aba
Code e selecione a cópia como projeto. No Codex, abra essa pasta como projeto
no aplicativo. Os adaptadores de terminal são opcionais e têm requisitos
próprios descritos no README.

1. Leia o LEIA-ME do exemplo e abra uma conversa nova no aplicativo para conferir a configuração.
2. Na plataforma escolhida, declare objetivo, escopo, donos e aceite.
3. Delegue trabalho aos agentes nativos. No Codex, Sol conduz com Terra no dia
   a dia e Astra conduz com Sol e Terra em tarefa muito difícil; no Claude
   Code, Opus conduz com Sonnet (seções 3 e 4 de [CAMINHOS.md](CAMINHOS.md)).
4. Integre e teste. Se trocar de plataforma, fixe `PASSAGEM.md`, encerre a
   escrita anterior e abra sessão nova; não sobreponha implementações.
5. Fixe resultado e evidências para revisão independente. Revisão cruzada
   entre fornecedores é opcional, consultiva e somente leitura.
6. Recupere e mantenha memória no escopo autorizado, sem copiar dados privados.
7. Relate provas e limites. Use Grok ou revisão cruzada quando acrescentarem valor.

A delegação obrigatória depende das instruções e do comportamento do agente.
Não é um serviço em segundo plano. O teste do kit detecta divergências de
configuração; um teste real na sua instalação confirma as rotas.

## 9. Prática do curso

O [exemplo dos alunos de 23/10/2026](exemplos/curso-agentes-skills/LEIA-ME.md)
traz planejamento Opus/Sonnet e execução Sol/Terra, com revisão Astra separada.
É um exemplo de estudo, não o caminho: o caminho depende das ferramentas que
você tem, e está em [CAMINHOS.md](CAMINHOS.md). Neste exemplo Sol conduz a
execução no Codex, como no dia a dia da seção 4 do CAMINHOS.

Uma passagem entre plataformas usa um pacote com objetivo, arquivos, evidências,
pendências e próximo passo. O aluno pode transferir esse arquivo manualmente.
ai-memory é obrigatório na arquitetura completa, com configuração em
[memoria/README.md](memoria/README.md). Sem instalação, o aluno ensaia a passagem manual e registra a
memória como etapa pendente, sem declarar a arquitetura instalada.

O [plugin oficial Claude para Codex](https://github.com/openai/codex-plugin-cc)
oferece rescue para tarefas e transfer para continuar uma sessão no Codex.
Review é só leitura. Verifique disponibilidade e runtime; não presuma a cadeia
Sol/Terra dentro de rescue. O exemplo de passagem de 23/10/2026 abre o Codex App com um
pacote sanitizado. Transfer só deve importar sessão sintética revisada.

Alternativa avançada pelo terminal: iniciar no Codex App e consultar Claude por
`bin/claude-worker.ps1`, com pacote e timeout de 180 segundos por padrão.
Esse conector exige a CLI Claude instalada e autenticada. Para a prática inicial
no aplicativo, a passagem manual descrita acima continua disponível.
Nenhum conector substitui a memória comum, concede novas permissões ou obriga
uma chamada entre fornecedores para cada tarefa pequena.

## 10. Por onde seguir

| Quero | Arquivo |
|---|---|
| Escolher o caminho: só Claude, só Codex ou os dois | [CAMINHOS.md](CAMINHOS.md) |
| Instalar | [INSTALAR.md](INSTALAR.md) |
| Revisão que não se autoaprova e janela de contexto | [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md) |
| Trocar de conversa ou de ferramenta sem perder o fio | [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md) |
| Memória comum entre as ferramentas | [memoria/README.md](memoria/README.md) |
