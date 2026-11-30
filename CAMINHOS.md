# Caminhos: qual ferramenta usar, quem conduz e quem executa

Este arquivo responde a três perguntas antes de qualquer instalação: você vai
trabalhar só no Claude Code, só no Codex ou nos dois; qual modelo conduz a
conversa em cada caso; e quais modelos executam o trabalho delegado.

Vale para os aplicativos (aba Code do aplicativo do Claude e aplicativo do
Codex) e para as CLIs. Os nomes de modelo são os da revisão atual deste kit e
mudam com o tempo: o que importa é o papel de cada um.

## 1. Escolha o caminho

| Sua situação | Caminho | Por onde seguir |
|---|---|---|
| Tenho só a assinatura do Claude | Só Claude Code | Seção 3 |
| Tenho só a assinatura do ChatGPT | Só Codex | Seção 4 |
| Tenho as duas e quero usar cada uma no que faz melhor | As duas ferramentas | Seção 5 |

Nenhum caminho é obrigatório nem "mais certo". Quem trabalha com uma ferramenta
só já tem o método inteiro: condutor, executores, revisor, memória e passagem
de bastão entre conversas. A segunda ferramenta acrescenta uma segunda opinião
e mais limite de uso, não um método diferente.

## 2. O que vale em todos os caminhos

Três papéis, sempre os mesmos:

| Papel | O que faz | O que não faz |
|---|---|---|
| Condutor | Conversa com você, planeja, divide, integra, testa e prova o resultado. | Não lê volume grande nem implementa tudo sozinho. |
| Executor (subagente) | Recebe uma tarefa delimitada, com arquivos e critério de aceite, e devolve um resumo. | Não cria outros subagentes nem amplia o escopo. |
| Revisor | Lê o resultado em contexto limpo e dá um veredito. | Não escreve, não corrige e não dá o aceite final. |

Regras fixas:

1. No máximo três executores ao mesmo tempo.
2. Cada arquivo tem um dono por vez. Dois agentes nunca escrevem no mesmo arquivo.
3. Trabalho independente roda em paralelo; trabalho que depende de outro roda em sequência.
4. O executor devolve um resumo de até 400 palavras, não o histórico inteiro.
5. Quem fez não aprova o próprio trabalho. O detalhe está em
   [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md).
6. O condutor só diz "pronto" depois de rodar a verificação e ver o resultado.
7. Repetição automática (loop) só com pedido explícito seu e com limite declarado.

A regra para escolher o modelo: **o condutor é o mais forte que a tarefa pede,
e o executor é o mais leve que resolve bem**. Subir de modelo é decisão sua,
pelo seletor do aplicativo, quando a tarefa justifica.

## 3. Só Claude Code

| Situação | Quem conduz | Quem executa | Quem revisa |
|---|---|---|---|
| Dia a dia | Opus (`claude-opus-5-5`) | Sonnet (`claude-sonnet-5-5`): agentes `native-worker` e `native-worker-medium` | `native-reviewer` |
| Tarefa muito difícil ou de alto risco | Fable, escolhido no seletor | Opus para a parte média (agente `opus-worker`) e Sonnet para a parte simples | `native-reviewer` |
| Tarefa pequena e clara | Sonnet, escolhido no seletor | Em geral ninguém; delegue só a verificação | Você confere o resultado |

Como funciona na prática:

- O modelo do condutor é o que está no seletor da conversa. O arquivo de
  configuração define só o padrão das conversas novas.
- O modelo de cada executor vem do arquivo do agente em `~/.claude/agents/`.
  Os agentes deste kit estão em [config/claude-agents](config/claude-agents/).
- Fable não é o padrão do dia a dia. É a opção para quando Opus não deu conta
  ou o erro custaria caro. Nesse caso Fable planeja, divide e confere, e quem
  escreve são Opus e Sonnet.
- Não existe "Opus conduzindo Sol": Sol e Terra são modelos do Codex. Para
  juntar os dois mundos, veja a seção 5.

Pedido pronto:

```text
Conduza esta tarefa no método do Conselho: plano curto com critério de aceite,
no máximo três subagentes com dono por arquivo (native-worker para o que for
médio, native-worker-medium para o simples), revisão pelo native-reviewer.
Corrija e revise enquanto houver solução viável. Rode a verificação e mostre a saída.
Tarefa: (descreva aqui).
```

## 4. Só Codex

| Situação | Quem conduz | Quem executa | Quem revisa |
|---|---|---|---|
| Dia a dia | Sol (`gpt-6.1-sol`) | Terra (`gpt-6.1-terra`): agentes `terra-worker` e `terra-worker-medium` | `astra_reviewer`, em contexto novo |
| Tarefa muito difícil ou de alto risco | Astra (`gpt-6-astra`) | Sol para a parte média (agente `sol_worker`) e Terra para a parte simples | Revisor independente, em contexto novo |
| Tarefa pequena e clara | Terra, escolhido no seletor | Em geral ninguém | Você confere o resultado |

Como funciona na prática:

- O modelo do condutor é o que está no seletor da conversa. O arquivo
  `config.toml` define o padrão das conversas novas.
- Atenção ao exemplo do kit: `config/codex-config.toml` vem na configuração
  de tarefa difícil, com Astra abrindo as conversas e Sol como subagente
  padrão. Para o dia a dia desta tabela, escolha Sol no seletor (ou use o
  perfil `curso-sol`) e, ao mesclar o arquivo, troque `model` para
  `gpt-6.1-sol` e `default_subagent_model` para `gpt-6.1-terra`. Com os dois
  jeitos, os agentes nomeados (`sol_worker`, `terra-worker`) continuam
  disponíveis para você pedir pelo nome.
- Os executores estão em [config/codex-agents](config/codex-agents/).
- Quando Astra implementou, a revisão é de outro agente, com contexto separado.
  Astra não aprova o próprio trabalho.

Pedido pronto:

```text
Conduza esta tarefa no método do Conselho: plano curto com critério de aceite,
no máximo três subagentes com dono por arquivo (sol_worker para o que for
médio, terra-worker para o simples), revisão independente em contexto novo.
Corrija e revise enquanto houver solução viável. Rode a verificação e mostre a saída.
Tarefa: (descreva aqui).
```

## 5. As duas ferramentas

Cada ferramenta continua com seu condutor e seus executores. O que liga as duas
é a **memória comum** e a **passagem de bastão**, não uma ferramenta chamando a
outra.

| Jeito de combinar | Como é | Quando usar |
|---|---|---|
| Uma planeja, a outra executa | Você fecha o plano em uma, passa o bastão e executa na outra, em conversa nova. | Tarefa grande, ou quando o limite de uso de uma acabou. |
| Uma faz, a outra revisa | Você fixa a versão pronta e pede à outra uma revisão somente leitura. | Mudança de risco, em que a opinião de outro fornecedor vale o tempo. |
| Cada uma em um projeto | Cada projeto fica em uma ferramenta, e a memória comum guarda as decisões das duas. | Dia a dia de quem tem as duas assinaturas. |

Regras extras deste caminho:

1. Uma ferramenta escreve por vez na mesma pasta. Encerre a escrita em uma
   antes de abrir a outra.
2. Toda troca passa por uma passagem de bastão. O passo a passo, nos dois
   sentidos, está em [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md).
3. A memória comum guarda decisões e histórico. Ela não transfere a conversa,
   as permissões nem as autorizações. Veja [memoria/README.md](memoria/README.md).
4. Revisão cruzada é opcional e somente leitura. Quem revisa não altera
   arquivos e não dá o aceite final.
5. Existem conectores para uma ferramenta chamar a outra sem trocar de janela
   (seções avançadas do [README.md](README.md)). São opcionais. O caminho
   padrão deste kit é a passagem manual, que funciona em qualquer versão dos
   aplicativos.

## 6. Como conferir quem está trabalhando de verdade

Arquivo de configuração não prova execução. Confira na própria ferramenta:

- **Claude Code**: o seletor mostra o modelo do condutor. Nas versões
  recentes, o comando `/tasks` lista cada subagente com modelo e esforço; se
  a sua versão não mostrar, use o pedido abaixo.
- **Codex**: o seletor mostra o modelo do condutor, e a atividade da conversa
  mostra cada delegação. O nível de detalhe varia com a versão.

Pedido pronto, para as duas:

```text
Antes de começar, me diga: qual modelo e qual esforço esta conversa está
usando, quais subagentes você tem disponíveis e com qual modelo cada um. Se
não tiver como confirmar algum item, diga que não foi verificado.
```

## 7. Próximos passos

| Quero | Arquivo |
|---|---|
| Instalar | [INSTALAR.md](INSTALAR.md) |
| Entender o método inteiro | [GUIA.md](GUIA.md) |
| Revisão que não se autoaprova e janela de contexto | [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md) |
| Memória compartilhada | [memoria/README.md](memoria/README.md) |
| Continuar em outra conversa ou na outra ferramenta | [PASSAGEM-DE-BASTAO.md](PASSAGEM-DE-BASTAO.md) |
| Treinar com dados fictícios | [exemplos/curso-agentes-skills/LEIA-ME.md](exemplos/curso-agentes-skills/LEIA-ME.md) |
