// Gera as cópias das regras duras para o Codex e o Grok a partir de ~/.ia/regras-duras.md.
// O Claude Code não precisa de cópia: o ~/.claude/CLAUDE.md importa o núcleo com @~/.ia/regras-duras.md.
// Uso: node ~/.ia/sincronizar.mjs          grava as cópias
//      node ~/.ia/sincronizar.mjs --check  só confere; sai com código 1 se alguma cópia divergir
import { readFileSync, writeFileSync, existsSync, mkdirSync, copyFileSync } from 'node:fs';
import { homedir } from 'node:os';
import { join, dirname } from 'node:path';

const H = homedir();
const ia = (f) => readFileSync(join(H, '.ia', f), 'utf8');
const nucleo = ia('regras-duras.md').trim();
const ALVOS = [
  { modelo: 'codex.md', destino: join(H, '.codex', 'AGENTS.md') },
  { modelo: 'grok.md', destino: join(H, '.grok', 'rules', '01-regras-duras.md') },
];

const check = process.argv.includes('--check');
let divergente = 0;
for (const { modelo, destino } of ALVOS) {
  const texto = ia(modelo).replace('{{REGRAS_DURAS}}', nucleo).trimEnd() + '\n';
  if (/[–—]/.test(texto)) throw new Error(`travessão em ${modelo} ou no núcleo`);
  const atual = existsSync(destino) ? readFileSync(destino, 'utf8') : '';
  if (atual === texto) { console.log('em dia:', destino); continue; }
  divergente++;
  if (check) console.log('DIVERGE:', destino);
  else {
    mkdirSync(dirname(destino), { recursive: true });
    // Nunca apaga o que já existia: guarda uma cópia antes de trocar.
    if (atual && !atual.includes('GERADO por ~/.ia/sincronizar.mjs')) {
      copyFileSync(destino, destino + '.antes-da-sincronia');
      console.log('cópia guardada:', destino + '.antes-da-sincronia');
    }
    writeFileSync(destino, texto);
    console.log('gravado:', destino);
  }
}
if (check && divergente) process.exit(1);
