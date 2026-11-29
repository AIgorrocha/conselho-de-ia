import { atom, read, update } from 'claude-code'
import type { EngineInterface, Register } from 'claude-code'

import type { Retrato } from '../types'

const PAINEL = 'contexto-agentes'
const TITULO = 'Contexto dos agentes'

// Parte da janela a partir da qual um agente deve delegar ou fechar a etapa.
// E um botao de calibragem: o ponto certo varia por modelo. 0.4 de uma janela
// de 1 milhao sao 400 mil tokens.
const LIMITE = 0.4

const retrato = atom(
  { plugin: 'contexto-agentes', key: 'retrato' } as const,
  { janela: 0, agentes: [] } as Retrato,
  { shape: 'retrato-1' },
)
const avisado = atom({ plugin: 'contexto-agentes', key: 'avisado' } as const, false)

const mil = (n: number) =>
  n >= 1e6 ? `${+(n / 1e6).toFixed(1)}M` : `${Math.round(n / 1e3)}k`

const parte = (tokens: number, janela: number) => Math.round((tokens / janela) * 100)

function figura(tokens: number, janela?: number) {
  if (!janela) return mil(tokens)
  const texto = `${mil(tokens)} de ${mil(janela)} (${parte(tokens, janela)}%)`

  return tokens / janela >= LIMITE ? `${texto}, acima do limite` : texto
}

async function atualizar($: EngineInterface) {
  const [uso, agentes] = await Promise.all([$.session.usage(), $.agent.list()])
  const { tokens, window: janela } = uso.context

  const novo: Retrato = {
    ...(tokens === undefined ? {} : { tokens }),
    janela,
    agentes: agentes.map(a => ({
      id: a.id,
      nome: `${a.name ?? a.type} ${a.description}`.trim(),
      status: a.status,
      tokens: a.tokenCount,
      ...(a.contextWindowSize ? { janela: a.contextWindowSize } : {}),
    })),
  }
  // Gravar redesenha o painel: so grava quando algum numero mudou.
  if (JSON.stringify(await read($, retrato)) !== JSON.stringify(novo))
    await update($, retrato, () => novo)
  if (tokens === undefined || !janela) return

  const ativos = agentes.filter(a => a.status === 'running').length
  $.ui.status(`condutor ${parte(tokens, janela)}% da janela, ${ativos} subagente(s) ativo(s)`)

  // A decisao de avisar fica dentro do update: com ferramentas em paralelo,
  // so a escrita que viu a passagem de "abaixo" para "acima" avisa.
  const acima = tokens / janela >= LIMITE
  let cruzou = false
  await update($, avisado, antes => {
    cruzou = acima && !antes

    return acima
  })
  if (cruzou)
    $.ui.toast(
      `Condutor em ${parte(tokens, janela)}% da janela (${mil(tokens)}). Hora de delegar ou fechar a etapa.`,
      { timeoutMs: 10000 },
    )
}

// O painel nunca pode atrapalhar o trabalho: falha de leitura fica calada.
const semFalhar = ($: EngineInterface) => atualizar($).catch(() => {})

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    await $.command.register({
      name: 'contexto',
      description: 'Abre o painel de uso de contexto do condutor e dos subagentes',
    })
    void $.ui.open({ id: PAINEL, title: TITULO }).catch(() => {})
    const iniciada = await next(e)
    await semFalhar($)

    return iniciada
  })

  on('command.run', { command: 'contexto' }, async $ => {
    await semFalhar($)
    await $.ui.open({ id: PAINEL, title: TITULO })

    return { text: 'Painel de contexto aberto.' }
  })

  on('tool.call', async ($, e, next) => {
    const feito = await next(e)
    await semFalhar($)

    return feito
  })

  on('turn.complete', async ($, e, next) => {
    const fim = await next(e)
    await semFalhar($)

    return fim
  })

  on('ui.render', { component: 'Pane', requestId: PAINEL }, async ($, e) => {
    const { Box, Text, Progress } = $.ui.resolve(e)
    const r = await read($, retrato)
    const espaco = Math.max(1, (e.viewport?.rows ?? 24) - 4)

    return (
      <Box flexDirection="column">
        {r.tokens === undefined ? (
          <Text dimColor>Condutor: sem leitura ainda.</Text>
        ) : (
          <Progress
            label="condutor"
            value={r.tokens}
            max={r.janela}
            valueText={figura(r.tokens, r.janela)}
          />
        )}
        {r.agentes.length === 0 && <Text dimColor>Nenhum subagente nesta sessao.</Text>}
        {r.agentes.slice(-espaco).map(a => (
          <Progress
            label={`${a.nome} (${a.status})`}
            {...(a.janela ? { value: a.tokens, max: a.janela } : {})}
            valueText={figura(a.tokens, a.janela)}
          />
        ))}
      </Box>
    )
  })
}
