export type Linha = {
  id: string
  nome: string
  status: string
  tokens: number
  janela?: number
}

export type Retrato = {
  tokens?: number
  janela: number
  agentes: Linha[]
}

declare module 'claude-code' {
  interface PluginState {
    'contexto-agentes': { retrato: Shaped<Retrato>; avisado: boolean }
  }
}
