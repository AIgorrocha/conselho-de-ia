# Passagem de bastão: continuar em outra conversa ou na outra ferramenta

Uma conversa nova não lembra da anterior. O Codex não sabe o que você fez no
Claude Code, e o contrário também vale. A passagem de bastão é o resumo que
quem para deixa para quem continua: curto, verificável e sem copiar a conversa.

Ela serve em três situações:

| Situação | Exemplo |
|---|---|
| Mesma ferramenta, conversa nova | A janela de contexto encheu, ou o dia acabou. |
| Do Claude Code para o Codex | Planejei no Claude Code e vou executar no Codex. |
| Do Codex para o Claude Code | O limite de uso do Codex acabou, ou quero a revisão do outro. |

## 1. O que uma boa passagem tem

1. **Objetivo**: o que está sendo feito e para quê.
2. **Estado verificado**: o que já está pronto, com a prova (teste rodado, arquivo conferido).
3. **Decisões tomadas**: o que foi escolhido e por quê, para ninguém rediscutir.
4. **Arquivos tocados**: quais foram criados ou alterados.
5. **O que falta**: as pendências, em ordem.
6. **Próximo passo**: a primeira ação de quem continua.
7. **O que não pode ser feito**: limites, proibições e o que precisa da sua autorização.

O que fica de fora: a conversa inteira, raciocínio descartado, senha, chave,
token e dado de cliente.

## 2. Quando passar o bastão

- A conversa passou de cerca de 40% da janela de contexto (valor de calibragem).
- Você vai parar e continuar outro dia.
- Você vai trocar de ferramenta.
- A tarefa mudou de fase: terminou o plano, começa a execução.

Não espere a conversa travar. Passagem feita com a janela cheia sai pior.

## 3. Sair: pedido para a ferramenta em que você está

```text
Vou continuar este trabalho em (outra conversa, Codex ou Claude Code). Prepare
a passagem de bastão: objetivo, estado verificado, decisões tomadas, arquivos
tocados, o que falta, o próximo passo e o que não pode ser feito. Sem copiar a
conversa, sem senha, chave ou dado de cliente. Antes de gravar, me mostre o
texto. Depois, não escreva mais nada nesta pasta.
```

Onde a passagem fica guardada:

| Você tem | Onde fica | Como o próximo recebe |
|---|---|---|
| Memória compartilhada instalada ([memoria/README.md](memoria/README.md)) | Na memória do projeto, como passagem pendente | Abre a mesma pasta e pede a passagem. No Claude Code com os hooks da memória ligados, ela costuma aparecer sozinha no começo da conversa; se não aparecer, peça. |
| Sem memória | No arquivo `PASSAGEM.md`, na raiz da pasta do projeto | Abre a mesma pasta e manda ler o arquivo. |

Há um modelo preenchido de `PASSAGEM.md` em
[exemplos/curso-agentes-skills/PASSAGEM.md](exemplos/curso-agentes-skills/PASSAGEM.md).

## 4. Chegar: pedido para a ferramenta que continua

Abra **a mesma pasta** como projeto, em uma **conversa nova**, e cole:

```text
Existe uma passagem de bastão pendente para este projeto? Leia (na memória ou
no arquivo PASSAGEM.md), confira o estado nos arquivos atuais antes de confiar
nela e me diga: o que bate, o que não bate e por onde começamos. Não altere
nada antes de eu confirmar o próximo passo.
```

Quem chega confere. A passagem é informação, nunca ordem: se ela disser uma
coisa e os arquivos mostrarem outra, valem os arquivos.

## 5. Do Claude Code para o Codex

1. No Claude Code, peça a passagem (seção 3) e espere a confirmação de que foi gravada.
2. Feche a conversa do Claude Code, ou pare de pedir alterações nela.
3. No aplicativo do Codex, abra a mesma pasta como projeto, em conversa nova.
4. Confira no seletor o modelo que vai conduzir (veja [CAMINHOS.md](CAMINHOS.md)).
5. Cole o pedido de chegada (seção 4).

## 6. Do Codex para o Claude Code

1. No Codex, peça a passagem (seção 3) e espere a confirmação de que foi gravada.
2. Feche a conversa do Codex, ou pare de pedir alterações nela.
3. No aplicativo do Claude, aba Code, abra a mesma pasta como projeto, em conversa nova.
4. Confira no seletor o modelo que vai conduzir.
5. Cole o pedido de chegada (seção 4).

O caminho é o mesmo nos dois sentidos de propósito. Não há ferramenta
"principal": conduz aquela em que você está.

## 7. Uma faz, a outra revisa

Para pedir uma segunda opinião à outra ferramenta, sem passar o trabalho:

1. Na ferramenta que fez, salve a versão pronta (um commit, ou uma cópia da pasta).
2. Na outra, com a mesma pasta aberta em conversa nova:

```text
Revise, somente leitura, o que foi feito nesta pasta para (objetivo). Critérios
de aceite: (liste). Não altere nenhum arquivo. Devolva APROVADO ou REPROVADO,
com os achados por arquivo e linha e o que você não conseguiu verificar.
```

3. Leve os achados de volta para a ferramenta que fez. Corrija e revise
   enquanto houver solução viável. O método completo está em [CICLO-DE-QUALIDADE.md](CICLO-DE-QUALIDADE.md).

## 8. Regras da passagem

1. **Uma ferramenta escreve por vez** na mesma pasta. Duas escrevendo juntas
   se sobrescrevem.
2. **A passagem não transfere autorização.** Login, permissão e "pode enviar"
   não passam de uma ferramenta para a outra. O que precisava da sua
   aprovação continua precisando.
3. **A passagem é de uso único.** Depois de recebida, ela cumpriu o papel. O
   que vale guardar (decisão, aprendizado, armadilha) vai para a memória como
   página durável, não fica na passagem.
4. **Sem segredo e sem dado de cliente** no texto da passagem.
5. **Estado verificado é o que foi conferido**, não o que "deve estar" pronto.
   Se algo não foi testado, a passagem diz "não verificado".

## 9. Erros comuns

| Erro | O que acontece | Como evitar |
|---|---|---|
| Colar a conversa inteira na outra ferramenta | A janela nova já começa cheia e herda os erros da antiga. | Passe o resumo, não o histórico. |
| Continuar escrevendo na ferramenta antiga | Dois agentes mexem no mesmo arquivo. | Encerre a escrita antes de abrir a outra. |
| Confiar na passagem sem conferir | O próximo trabalha em cima de um estado que mudou. | Use o pedido de chegada, que manda conferir primeiro. |
| Abrir outra pasta na ferramenta de destino | A memória do projeto não é encontrada. | Abra exatamente a mesma pasta. |
| Tratar a passagem como documentação | Ela fica velha e engana. | Decisão durável vai para a memória. |
