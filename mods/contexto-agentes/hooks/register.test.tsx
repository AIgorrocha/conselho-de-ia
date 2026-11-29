import { expect, test } from 'claude-code/testing'
import type { On } from 'claude-code'

const PAINEL = {
  plugin: 'contexto-agentes',
  component: 'Pane',
  requestId: 'contexto-agentes',
  props: {
    title: 'Contexto dos agentes',
    isFocused: false,
    bodyColumns: 40,
    placement: 'dock',
    scroll: { offset: 0, bodyRows: 20 },
    view: {},
  },
} as const

const SUBAGENTE = {
  id: 'a1',
  description: 'inventario',
  type: 'native-worker',
  status: 'running',
  kind: 'local_agent',
  taskStatus: 'running',
  label: 'inventario',
  startTime: 0,
  cwd: '/',
  contextWindowSize: 200_000,
  tokenCount: 167_000,
  tokenSamples: [167_000],
  hasRow: true,
} as const

type Cena = {
  tokens?: number
  agentes?: readonly unknown[]
  falha?: boolean
  avisos: string[]
  status: (string | undefined)[]
}

const cena = (tokens?: number, agentes: readonly unknown[] = []): Cena => ({
  ...(tokens === undefined ? {} : { tokens }),
  agentes,
  avisos: [],
  status: [],
})

// Cada hook aqui faz o papel do motor: responde o que o mod pergunta.
function motor(on: On, c: Cena) {
  on('command.register', () => ({ value: { command: 'contexto' } }))
  on('ui.open', () => ({ value: { isPlaced: true } }))
  on('session.start', (_, e) => ({ cwd: e.cwd }))
  on('tool.call', () => ({ result: { saida: 'ok' } }))
  on('session.usage', () => {
    if (c.falha) throw new Error('leitura indisponivel')

    return {
      value: {
        startedAt: 0,
        context: { tokens: c.tokens, window: 1_000_000 },
        rateLimits: [],
      },
    }
  })
  on('agent.list', () => ({ value: c.agentes ?? [] }) as never)
  on('ui.status', (_, e) => {
    c.status.push(e.text)

    return { value: undefined }
  })
  on('ui.toast', (_, e) => {
    c.avisos.push(e.text)

    return { value: undefined }
  })
}

const INICIO = { cwd: '/', surface: 'desktop', isInteractive: true } as const
const BASH = { tool: 'Bash', command: 'ls' } as const

test('o painel mostra o condutor e cada subagente, em toda superficie', async ($, on) => {
  motor(on, cena(320_000, [SUBAGENTE]))
  await $.session.start(INICIO)
  await $.tool.call(BASH)

  for (const surface of ['terminal', 'desktop', 'vscode', 'mobile'] as const) {
    const ui = await $.ui.mount({ ...PAINEL, surface })
    // Cada superficie desenha a barra a seu modo: confere o texto do painel todo.
    const painel = (await ui.findAll({}))[0]?.text ?? ''

    for (const trecho of [
      'condutor',
      '320k de 1M (32%)',
      'native-worker inventario (running)',
      '167k de 200k (84%), acima do limite',
    ])
      expect(painel).toContain(trecho)
    await ui.unmount()
  }
})

test('avisa uma vez quando o condutor passa do limite', async ($, on) => {
  const c = cena(450_000)
  motor(on, c)
  await $.session.start(INICIO)
  await $.tool.call(BASH)
  await $.tool.call(BASH)

  expect(c.avisos).toHaveLength(1)
  expect(c.avisos[0]).toMatch(/45%/)
})

test('ferramentas em paralelo geram um aviso so', async ($, on) => {
  const c = cena(320_000)
  motor(on, c)
  await $.session.start(INICIO)
  c.tokens = 450_000
  await Promise.all([$.tool.call(BASH), $.tool.call(BASH), $.tool.call(BASH)])

  expect(c.avisos).toHaveLength(1)
})

test('o aviso rearma depois que o uso volta para baixo do limite', async ($, on) => {
  const c = cena(450_000)
  motor(on, c)
  await $.session.start(INICIO)
  c.tokens = 100_000
  await $.tool.call(BASH)
  c.tokens = 480_000
  await $.tool.call(BASH)

  expect(c.avisos).toHaveLength(2)
  expect(c.avisos[1]).toMatch(/48%/)
})

test('abaixo do limite nao avisa, e a linha de status traz o percentual', async ($, on) => {
  const c = cena(320_000, [SUBAGENTE])
  motor(on, c)
  await $.session.start(INICIO)
  await $.tool.call(BASH)

  expect(c.avisos).toHaveLength(0)
  expect(c.status.at(-1)).toBe('condutor 32% da janela, 1 subagente(s) ativo(s)')
})

test('falha na leitura de uso nao muda o resultado da ferramenta', async ($, on) => {
  const c = cena(320_000)
  motor(on, c)
  await $.session.start(INICIO)
  c.falha = true

  expect(await $.tool.call(BASH)).toMatchObject({ result: { saida: 'ok' } })
})

test('sem leitura ainda, o painel diz isso em vez de inventar numero', async ($, on) => {
  motor(on, cena())
  await $.session.start(INICIO)

  const ui = await $.ui.mount({ ...PAINEL, surface: 'desktop' })

  expect((await ui.find({ type: 'Text', text: /condutor/i }))?.text).toBe(
    'Condutor: sem leitura ainda.',
  )
  expect((await ui.findAll({}))[0]?.text).not.toContain('%')
  await ui.unmount()
})
