# Guia de Atalhos e Comandos Neovim

Leader = `Space`. **Dica nº 1:** aperte `Space` e espere 1 segundo — o which-key
mostra na tela todos os atalhos do prefixo que você digitou.
**Dica nº 2:** `Space ?` abre este arquivo (num split lateral; `q` fecha).

⭐ = atalho novo (out/2026). Os demais são da sua config original.

## Dia a dia — os 8 essenciais

| Atalho              | Ação                              |
| ------------------- | --------------------------------- |
| `Space p` ⭐        | Procurar arquivos no projeto      |
| `Space g` ⭐        | Buscar texto no projeto (grep)    |
| `Space o` ⭐        | Lista de buffers abertos          |
| `Space r` ⭐        | Arquivos recentes                 |
| `Space e` ⭐        | Explorador de arquivos (Neo-tree) |
| `Space x`           | Fechar buffer atual               |
| `Tab` / `Shift+Tab` | Buffer seguinte / anterior        |
| `Space f`           | Formatar o arquivo                |

Alternativas com Ctrl: `Ctrl+f` = procurar arquivos, `Ctrl+b` = Neo-tree.

## Busca (Telescope)

Apelidos rápidos: `Space p`, `Space g`, `Space o`, `Space r` (acima) e `Space /` (busca no buffer atual).

Os mnemônicos `[S]earch` continuam valendo:

| Atalho         | Ação                          |
| -------------- | ----------------------------- |
| `Space sf`     | Arquivos                      |
| `Space sg`     | Grep no projeto               |
| `Space sw`     | Buscar a palavra sob o cursor |
| `Space sh`     | Ajuda do Neovim               |
| `Space sk`     | Lista TODOS os atalhos        |
| `Space ss`     | Todos os pickers do Telescope |
| `Space sd`     | Diagnósticos (LSP)            |
| `Space sr`     | Reabrir a última busca        |
| `Space s.`     | Arquivos recentes             |
| `Space sc`     | Comandos (`:`)                |
| `Space s/`     | Grep só nos arquivos abertos  |
| `Space sn`     | Arquivos da config do nvim    |
| `Space Space`  | Buffers abertos               |
| `Ctrl+Shift+f` | Grep no projeto               |

**Dentro do Telescope:** digite para filtrar · `Enter` abre · `Esc` fecha · `Ctrl+n`/`Ctrl+p` navega.

## Explorador (Neo-tree)

| Atalho                            | Ação                                  |
| --------------------------------- | ------------------------------------- |
| `Space e` ⭐ / `Ctrl+b` / `Cmd+b` | Abrir/fechar o explorador             |
| `\`                               | Revelar o arquivo atual no explorador |

Dentro do explorador: `a` cria, `d` deleta, `r` renomeia, `H` abre em split
horizontal, `V` em vertical, `q` fecha.

**Criar com `a` — o local depende do cursor:**

| Cursor em cima de…      | Onde cria                       |
| ----------------------- | ------------------------------- |
| Pasta                   | **Dentro** dela                 |
| Arquivo                 | Do lado (mesmo diretório dele)  |
| Raiz (nome do projeto)  | Na raiz do projeto              |

- `a` → `nova_pasta/meu_arquivo.rs` + `Enter` → cria a pasta **e** o arquivo (diretórios intermediários vão junto)
- `a` → `nova_pasta/` (barra no final) → cria só a pasta vazia
- `Esc` no prompt cancela sem criar nada
- `R` atualiza o tree se algo novo não aparecer

## Edição

| Atalho          | Ação                                           |
| --------------- | ---------------------------------------------- |
| `y` / `yy`      | Copiar seleção / linha inteira (nativo do Vim) |
| `d` / `dd`      | Recortar seleção / linha inteira (nativo do Vim) |
| `p` / `P`       | Colar depois / antes do cursor (nativo do Vim) |
| `gcc`           | Comentar/descomentar a linha                   |
| `gc` (seleção)  | Comentar/descomentar a seleção                 |
| `Space y`       | Copiar para a área de transferência do sistema |
| `p` (no visual) | Colar sem sobrescrever o registro              |
| `Esc`           | Limpar o destaque da busca                     |
| `saiw)`         | Surround: adiciona `(` ao redor da palavra     |
| `sd'` / `sr)'`  | Surround: deleta `'` / troca `)` por `'`       |

## Navegação e janelas

| Atalho         | Ação                                           |
| -------------- | ---------------------------------------------- |
| `Ctrl+h/j/k/l` | Foco para janela à esquerda/baixo/cima/direita |
| `Space q`      | Diagnósticos na quickfix                       |
| `Ctrl+o`       | Voltar na pilha de navegação                   |
| `zz`           | Linha do cursor no meio da tela                |
| `zt` / `zb`    | Linha do cursor no topo / embaixo              |
| `z.` / `z<CR>` / `z-` | Igual a `zz`/`zt`/`zb`, mas vai pro 1º caractere não-branco |

## LSP (com um arquivo de código aberto)

| Atalho     | Ação                       |
| ---------- | -------------------------- |
| `K`        | Documentação (hover)       |
| `gd`       | Ir para a definição        |
| `grr`      | Referências                |
| `gri`      | Implementações             |
| `grt`      | Definição de tipo          |
| `grD`      | Declaração                 |
| `grn`      | Renomear símbolo           |
| `gra`      | Code action                |
| `gO`       | Símbolos do arquivo atual  |
| `gW`       | Símbolos do workspace      |
| `Space th` | Ligar/desligar inlay hints |

## Git

| Atalho                  | Ação                                   |
| ----------------------- | -------------------------------------- |
| `]c` / `[c`             | Próxima / anterior alteração (hunk)    |
| `Space hs`              | Stage do hunk (com seleção: do trecho) |
| `Space hr`              | Reset do hunk                          |
| `Space hS` / `Space hR` | Stage / reset do buffer inteiro        |
| `Space hp`              | Preview do hunk                        |
| `Space hb`              | Blame da linha                         |
| `Space hd` / `Space hD` | Diff contra o index / último commit    |
| `Space tb`              | Blame virtual no fim da linha (on/off) |
| `Space tw`              | Word diff intra-linha (on/off)         |
| `vih`                   | Selecionar o hunk (textobj)            |

## Terminal

| Atalho    | Ação                                         |
| --------- | -------------------------------------------- |
| `Ctrl+/`  | Abrir/esconder terminal (Normal/Insert/Term) |
| `Esc Esc` | Sair do modo terminal (para o Normal)        |

## Debug (DAP)

| Atalho             | Ação                       |
| ------------------ | -------------------------- |
| `F5`               | Iniciar/continuar          |
| `F1` / `F2` / `F3` | Step into / over / out     |
| `F7`               | Abrir/fechar a UI de debug |
| `Space b`          | Breakpoint                 |
| `Space B`          | Breakpoint condicional     |

## Java (em arquivos `.java`)

| Atalho     | Ação                           |
| ---------- | ------------------------------ |
| `Space jo` | Organize imports               |
| `Space jv` | Extract variable (Normal/Vis.) |
| `Space jc` | Extract constant (Normal/Vis.) |
| `Space jm` | Extract method (Visual)        |
| `Space jt` | Rodar teste do método atual    |
| `Space jT` | Rodar testes da classe         |

## Temas ⭐

| Atalho     | Ação                                                                  |
| ---------- | --------------------------------------------------------------------- |
| `Space ct` | Ciclar: catppuccin → tokyonight-moon → kanagawa → cyberdream          |
| `Space cs` | Seletor com preview (navegar já aplica; `Esc` desfaz, `Enter` mantém) |

O último tema aplicado fica salvo e é restaurado no próximo startup —
trocar com `Space ct`/`Space cs` já fixa (persistência em
`lua/custom/theme.lua`, gravando em `stdpath('state')/theme`).

## Animes (ani-cli, no terminal — não é atalho do nvim) ⭐

Comandos do shell (zsh), definidos em `~/.zshrc`:

| Comando            | Ação                                                     |
| ------------------ | -------------------------------------------------------- |
| `anilist`          | Escolher da sua lista pessoal (`~/.anime-list`) e assistir |
| `aniadd "nome"`    | Adicionar anime à lista                                   |
| `ani-cli -c`       | Continuar assistindo (menu com todo o histórico)          |
| `ani-cli "busca"`  | Buscar e assistir (retoma de onde parou)                  |
| `ani-cli -d "..."` | Baixar em vez de assistir                                 |
| `ani-cli -D`       | Remover entradas do histórico                             |

## Autocomplete (blink.cmp)

| Atalho              | Ação             |
| ------------------- | ---------------- |
| `Tab` / `Enter`     | Aceitar sugestão |
| `Shift+Tab`         | Item anterior    |
| `Ctrl+n` / `Ctrl+p` | Navegar na lista |

## Onde os atalhos vivem

- `lua/custom/keymaps.lua` — pessoais (inclui os ⭐)
- `lua/custom/plugins/telescope.lua` — buscas
- `lua/kickstart/plugins/neo-tree.lua` — explorador
- `lua/custom/plugins/lsp.lua` e `telescope.lua` — LSP
- `lua/kickstart/plugins/gitsigns.lua` — git
- `lua/custom/plugins/toggleterm.lua` — terminal
- `lua/kickstart/plugins/debug.lua` — DAP
- `lua/custom/plugins/jdtls.lua` — Java
- `lua/custom/theme.lua` — temas
