# Roteamento multimodelo para Codex

Trecho genérico para instruções globais do Codex. Mescle regras, não substitua
seu arquivo completo de configuração. Não copie configurações globais inteiras
para outro computador.

## Modelos e esforços

| Papel | Modelo | Esforço |
|---|---|---|
| Condutor do dia a dia | `gpt-6.1-sol` | `high` |
| Condutor de tarefa muito difícil (escolhido no seletor) e revisor | `gpt-6-astra` | `high`, `xhigh` com justificativa |
| Execução média | `gpt-6.1-sol` | `high` |
| Subagente nativo | `gpt-6.1-terra` | `high`, `medium` em tarefa simples delimitada |
| Grok para leitura de volume | `grok-4.7` | `high`, `xhigh` só com justificativa de complexidade |
| Revisor Claude opcional | `claude-opus-5-5` | `high`, somente leitura |

O exemplo `config/codex-config.toml` vem na configuração de tarefa difícil
(Astra abre, Sol é o subagente padrão). Para o dia a dia, ajuste conforme a
seção 4 de `CAMINHOS.md`.

## Delegação nativa

- Condução por caminho (`CAMINHOS.md`): só Codex, Sol conduz Terra no dia a dia
  e Astra, escolhido no seletor, conduz Sol e Terra em tarefa muito difícil.
  O fluxo de 23/10/2026 (planejar no Claude, executar aqui) é exemplo de estudo.
- Trocar de ferramenta: passagem de bastão manual (`PASSAGEM-DE-BASTAO.md`).
  Não exigir dois fornecedores para toda microtarefa.
- Toda sessão de trabalho real atribui ao menos uma tarefa útil e delimitada a
  um subagente nativo. Em tarefa pequena, a atribuição pode ser uma verificação.
- O condutor decompõe, escolhe execução paralela apenas para trabalho
  independente e sequencial para dependências, integra, testa e prova o
  resultado. Até três filhos simultâneos.
- Dê a cada trabalhador escopo, resultado verificável, teto de turnos ou tempo
  e propriedade exclusiva dos arquivos que pode editar.
- Folhas e revisores não abrem subagentes nem chamam outro modelo. Não há
  delegação recursiva.
- Delegação é política de instrução, não despacho automático nem hook.
  Configuração nova vale em sessões novas; sessão aberta mantém seu modelo.

## Grok e revisão cruzada

- Use Grok 4.7 high para leitura massiva, pesquisa, normalização, comparação e
  lacunas verificáveis. Delegação textual é isolada, somente leitura, usa
  assinatura OAuth já autenticada e exige PTY no Windows (`tty: true`). Nunca
  use chave de API paga como fallback. `xhigh` precisa de justificativa
  explícita.
- Revisão cruzada é opcional e somente leitura. Codex pode pedir crítica ao
  Opus 5.5 high quando isso reduzir risco. O revisor devolve achados, o condutor
  confere no código, testes ou fontes e mantém a decisão final.
- O conector `fable-advisor` é legado e fica fora do fluxo padrão. Fable só
  conduz no Claude Code, quando o usuário o escolhe no seletor.

## Memória comum obrigatória

- ai-memory é parte obrigatória desta arquitetura; instalação e organização
  estão em `memoria/README.md`. O modelo público não é servidor instalado.
- MCP conecta cada cliente compatível e autorizado. Não transfere conversa,
  permissões ou execução automaticamente. Declare o escopo correto.
- `memory_query` recupera histórico e `memory_read_page` lê a decisão completa.
  Confronte com fontes atuais. `memory_message_send` só envia a outro projeto
  com autorização humana explícita. Memória não é mensageria.
- Namespace não constitui isolamento de segurança. Separe dados empresariais
  conforme identidade, instância e permissões efetivas. Nunca grave segredos.
- Sem memória configurada, declare a etapa pendente e use passagem manual no
  ensaio. Não declare a arquitetura completa instalada. Providers LLM e
  consolidação generativa são opcionais; a camada de memória é obrigatória.

## Qualidade e contexto

- Ciclo de qualidade (`CICLO-DE-QUALIDADE.md`): em mudança de risco médio ou
  alto, o implementador entrega, um revisor somente leitura em contexto limpo
  devolve veredito, e o condutor, como crítico, confere e roda o teste. No
  máximo 2 voltas; reprovou de novo, pare e relate. Quem fez não aprova.
- Condutor leve: delegue leitura de volume e implementação, acompanhe a janela
  de contexto e, passando de 40% (valor de calibragem), feche a etapa e delegue
  o resto ou passe o bastão.

## Limites

- Claude externo: quatro turnos por padrão, máximo oito apenas para pacote
  delimitado, com timeout do chamador. Grok: quatro por padrão, máximo seis
  para volume com universo e resultado mensuráveis.
- Uma chamada por subtarefa. Só repetir após falha verificável ou lacuna
  objetiva; reduzir o escopo. Duas tentativas sem progresso encerram como
  inconclusivas.
- Sem loop, `max` ou `ultra` por padrão. Nenhum modelo é autoridade final.
- Humano define objetivo, risco e proibições. Ação irreversível, pública,
  financeira, jurídica, destrutiva ou de identidade exige autorização explícita.
- Envie apenas contexto necessário. Nunca inclua segredos, dados de cliente ou
  caminho pessoal em pacote público.
