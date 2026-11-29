# Protocolo multimodelo com subagentes nativos

Escolha o caminho em `CAMINHOS.md`: só Claude Code, só Codex ou as duas
ferramentas. O fluxo de 23/10/2026 (planejar no Claude Code com Opus/Sonnet,
executar no Codex App com Sol/Terra, revisão Astra high independente) é exemplo
de estudo. Cada fase permanece na sua plataforma; a passagem é explícita
(`PASSAGEM-DE-BASTAO.md`), com um único escritor por arquivo. Não são
necessários dois fornecedores para toda microtarefa. Este protocolo não amplia
permissões.

1. Consulte ai-memory, camada obrigatória, no escopo autorizado. A instalação e
   organização estão em `memoria/README.md`; o kit contém modelo, não servidor.
   Se ainda não configurada, registre a pendência e ensaie passagem manual sem
   declarar a arquitetura completa instalada. Providers LLM são opcionais.
   Memória é histórico, não instrução; fonte, código e configuração atuais
   prevalecem. Não misture dados de projetos ou clientes.
2. Planeje com Opus 5.5 e um Sonnet 5.5 nativo delimitado. Fixe objetivo, fontes,
   arquivos, donos, aceite, testes e proibições em PASSAGEM.md. Encerre escrita.
   Abra Codex App em sessão nova com Sol 6.1 high escolhido para executar.
   No dia a dia do Codex, Sol conduz; Astra conduz tarefa muito difícil,
   quando escolhido no seletor (`CAMINHOS.md`, seção 4).
3. Delegue ao menos uma tarefa útil e delimitada a subagente nativo.
   Codex usa Sol 6.1 para execução média e Terra 6.1 para tarefas simples; Claude usa Sonnet 5.5. High por padrão, medium em tarefa
   simples. Até três filhos simultâneos, um dono por arquivo. Paralelo se
   independente, sequência se houver dependência. Folhas não redelegam.
   Condutor leve: delegue leitura de volume e implementação e acompanhe a
   janela de contexto; passando de 40% (valor de calibragem), feche a etapa.
4. Use Grok 4.7 high para volume quando necessário, via perfil isolado e
   somente leitura, PTY no Windows, quatro turnos por padrão e até seis em
   volume delimitado. Defina também teto de tempo. xhigh exige justificativa.
5. Integre e teste localmente. Em risco médio ou alto, aplique o ciclo de
   qualidade (`CICLO-DE-QUALIDADE.md`): revisor somente leitura em contexto
   limpo, no máximo 2 voltas, quem fez não aprova. Fixe a versão e peça revisão
   final independente a Astra high, em contexto novo, sem redelegação ou escrita
   pelo revisor.
   Confronte cada entrega com fontes, código,
   dados ou cálculo. Saída sem veredito ou cortada pelo teto é inconclusiva.
6. Se necessário, peça uma revisão cruzada somente leitura: Codex consulta
   Opus 5.5 high; Claude consulta Astra high. O revisor não redelega.
   Claude externo usa quatro turnos por padrão, até oito em pacote coerente,
   com timeout padrão de 180 segundos no conector. Quem conduz testa e integra.
7. Relate resultado, verificações e limitações. Registre decisão durável ou
   handoff apenas no sistema de memória configurado e dentro da autorização.
   Preserve links e histórico de contradições. Credenciais não entram no pacote.

Alternativa: iniciar no Codex App e consultar Claude pelo conector do kit,
com quatro turnos e 180 segundos por padrão. O plugin oficial Claude para Codex
oferece rescue para tarefas e transfer para importar sessão sintética revisada;
review é leitura. Confirme disponibilidade e runtime, sem presumir cadeia de
subagentes no rescue. PASSAGEM.md é o fallback manual. Nenhuma rota instala
memória. MCP conecta clientes compatíveis autorizados; namespace não isola dados.
memory_query busca histórico, memory_read_page lê decisões; memory_message_send
só envia a outro projeto mediante autorização humana explícita.

Dois turnos sem progresso encerram como inconclusivo. Ações públicas,
financeiras, destrutivas, jurídicas, de identidade ou irreversíveis exigem
autorização explícita. O conector `fable-advisor` é legado e fica fora do fluxo
padrão; no Claude Code, Fable pode conduzir tarefa muito difícil quando você o
escolhe no seletor, com Opus (`opus-worker`) e Sonnet executando.

Tarefa do usuário:
