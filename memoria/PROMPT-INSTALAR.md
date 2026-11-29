# Pedido para Codex ou Claude Code

Abra a raiz do repositório `conselho-de-ia` (a pasta que contém `memoria/`, `scripts/` e `skills/`) na ferramenta escolhida e cole o texto abaixo. O plano é confirmado uma vez; depois a ferramenta executa o trabalho autorizado até a verificação final.

```text
Instale e configure globalmente o ai-memory 3.2.0 neste computador para uso
nesta ferramenta de IA, seguindo o `memoria/README.md` deste repositório e a documentação oficial
do projeto akitaonrails/ai-memory. Aplique as adaptações de uso e integração
que realmente estiverem presentes neste repositório, sem inventar arquivos ou recursos.
Use a distribuição oficial versionada e verifique sua integridade; não compile.
Para baixar e conferir o instalador oficial no Windows, prefira
scripts/Preparar-Memoria.ps1, que mostra o plano e só aplica quando eu autorizar.
Em outro sistema, ou sem PowerShell, siga a instalação da documentação oficial.

Identifique o sistema, o ambiente do cliente (Windows nativo, WSL ou Linux),
instalações existentes, diretório de dados e configuração atual. Não adivinhe
o diretório de dados nem substitua uma instalação ou memória já existente.
Reutilize o que for compatível e faça backup antes de alterar configurações.
Mostre um resumo do plano, caminhos, backups e mudanças; aguarde meu OK.
Depois do OK, execute o plano inteiro sem pedir a mesma autorização de novo.
Se surgir um conflito ou mudança fora do plano, informe antes de prosseguir.

Inclua no plano o caminho global real de MEMORIA.md, respeitando a descoberta
de instruções da ferramenta. Inclua também a instalação e descoberta da skill
Project Brain e a política de fechamento descrita abaixo. Após o OK, use
memoria/integracao/MEMORIA.md como política
e o modelo memoria/integracao/AGENTS.md ou memoria/integracao/CLAUDE.md conforme o cliente.
Crie ou mescle MEMORIA.md preservando conteúdo existente; acrescente a referência
ao AGENTS.md ou CLAUDE.md global sem substituir as instruções anteriores.
Instale a cópia de skills/project-brain/SKILL.md no root efetivamente descoberto
pelo cliente: normalmente ~/.agents/skills/project-brain/SKILL.md no Codex ou
~/.claude/skills/project-brain/SKILL.md no Claude Code. Confira CODEX_HOME e
configuração efetivos se divergirem. Procure o mesmo nome em todos os roots
que esse cliente carrega; não instale cópias duplicadas. Se já houver skill,
compare conteúdo. Reutilize se equivalente; se pessoal/alheia ou diferente,
mostre o diff e obtenha autorização específica antes de substituir. O OK geral
da instalação não autoriza substituir uma skill existente diferente.
Troque CAMINHO_GLOBAL_MEMORIA.md e CAMINHO_GLOBAL_PROJECT_BRAIN_SKILL.md pelos
caminhos reais resolvidos e confira os links em todos os modelos mesclados.
A instrução global deve acionar a skill por “encerrar sessão”, “finalizar por
hoje”, “preparar continuidade” e /project-brain. O OK desta instalação autoriza
persistência pertinente ao fechamento, sem novo OK redundante; não autoriza
push, publicação, dados sensíveis ou acesso novo.
Não copie os modelos por cima de configurações globais existentes.
Configure a conexão MCP conforme os recursos reais da versão instalada.
MCP e captura por hooks são etapas distintas: mostre e respeite a autorização
de hooks exigida pelo cliente.
Não exponha credenciais, não habilite API paga e não publique acesso à rede.

No final, mostre a versão instalada e confira memory_status no workspace e
projeto autorizados. Faça memory_query com answer=false e memory_read_page
para buscar e ler um registro público ou autorizado já existente, indicando
caminho, escopo e origem. Se faltar o escopo ou a base estiver vazia, informe;
não crie dado ou escolha outro projeto para simular que o teste passou.
Verifique que o cliente realmente descobre a skill project-brain, reiniciando
ou recarregando quando necessário. Arquivo copiado não comprova descoberta;
se não puder verificar, declare essa etapa pendente.
Prepare um teste sintético somente em escopo de teste autorizado, separado do
projeto real, com um pequeno delta durável identificado como teste. Acione
“encerrar sessão”, confira a execução da skill e leia de volta o registro.
Se a wiki de teste estiver vazia, o fechamento deve gravar índice inicial e
primeira página vinculados reciprocamente, não alegar backlink inexistente.
Depois, em nova sessão no mesmo escopo de teste, recupere e leia o registro.
Preserve pendências existentes. Sem autorização para o teste, deixe-o pendente;
não use escopo real, não simule sucesso e não apague registros de teste.
Informe mudanças feitas, backups, skill descoberta e cada teste que passou
ou ficou pendente.
Não declare logoff, reboot, acesso remoto ou captura testados sem executá-los.
```

Para configurar Codex e Claude Code juntos, diga isso ao pedir o plano. Depois de instalar, leia o [guia de memória](README.md), que explica como usar no dia a dia. Um servidor de equipe ou VPS exige configuração de acesso própria; este pedido não publica um servidor na internet.
