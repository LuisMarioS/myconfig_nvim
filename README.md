# nvim config

Configuración personal de Neovim, basada en **lazy.nvim** como gestor de plugins.

## Requisitos

- Neovim >= 0.9.0
- Git
- [Nerd Font](https://www.nerdfonts.com/) (para iconos)
- npm (para instalación global de LSPs/formateadores vía Mason)

## Instalación

```bash
git clone https://github.com/tu-usuario/nvim.git ~/.config/nvim
nvim --headless "+Lazy! sync" +qa
```

En el primer inicio, lazy.nvim se instala automáticamente y los plugins se descargan.

## Estructura

```
~/.config/nvim/
├── init.lua                  # Punto de entrada
└── lua/
    ├── keymaps.lua           # Atajos de teclado generales
    ├── mason-picker.lua      # Selector de paquetes Mason con Telescope
    ├── opciones.lua          # Opciones generales de Neovim
    └── plugins/
        ├── colorscheme.lua   # Tema onedark
        ├── completion.lua    # Autocompletado (nvim-cmp)
        ├── composio.lua      # Plugin local Composio AI
        ├── editor.lua        # Autopairs, surround, treesitter, neo-tree, etc.
        ├── git.lua           # gitsigns, diffview, git-blame
        ├── lsp.lua           # Mason, LSP config, fidget, diagnóstico
        ├── smear_cursor.lua  # Animación del cursor
        ├── tools.lua         # Conform, nvim-lint, flash, trouble, copilot
        ├── ui.lua            # Bufferline, lualine, telescope
        └── ui-extra.lua      # which-key, noice, nvim-notify
```

## Plugins destacados

### Editor
- **nvim-treesitter** — resaltado sintáctico y plegado avanzado
- **nvim-autopairs** + **nvim-surround** — pares y envoltura
- **indent-blankline.nvim** — guías de indentación con arcoíris
- **Comment.nvim** — comentar código con `gc`
- **neo-tree.nvim** — explorador de archivos

### UI
- **onedark.nvim** — colorescheme One Dark (fondo transparente)
- **bufferline.nvim** — pestañas tipo buffer
- **lualine.nvim** — barra de estado
- **telescope.nvim** — buscador difuso (fzf nativo)
- **noice.nvim** + **nvim-notify** — interfaz de comandos y notificaciones moderna
- **which-key.nvim** — ayuda emergente de atajos

### LSP, formato y linting
- **mason.nvim** + **mason-lspconfig** — instalación de servidores LSP
- **nvim-lspconfig** — configuración de clientes LSP
- **conform.nvim** — formateo al guardar
- **nvim-lint** — linting asíncrono
- **nvim-cmp** — autocompletado con snippets

### Git
- **gitsigns.nvim** — signos en el gutter
- **diffview.nvim** — visor de diffs
- **git-blame.nvim** — blame virtual

### Otros
- **flash.nvim** — navegación rápida
- **trouble.nvim** — panel de diagnósticos
- **copilot.vim** — GitHub Copilot
- **smear-cursor.nvim** — animación del cursor
- **treesj** — dividir/unir bloques de código

## Atajos principales

| Tecla            | Acción                          |
|------------------|---------------------------------|
| `<Space>`        | Leader                          |
| `<C-s>`          | Guardar                         |
| `<C-q>`          | Cerrar                          |
| `<S-h>` / `<S-l>`| Buffer anterior / siguiente     |
| `<leader>ff`     | Buscar archivos (Telescope)     |
| `<leader>fg`     | Buscar texto (live grep)        |
| `<leader>fb`     | Lista de buffers                |
| `<leader>e`      | Abrir/cerrar neo-tree           |
| `gd`             | Ir a definición                 |
| `gr`             | Referencias (Trouble)           |
| `K`              | Hover del LSP                   |
| `<leader>ca`     | Acción de código                |
| `<leader>rn`     | Renombrar                       |
| `<leader>cf`     | Formatear archivo               |
| `<leader>xx`     | Alternar Trouble                |
| `s`              | Flash jump                      |
| `<C-j>`          | Aceptar sugerencia de Copilot   |

## LSPs configurados

| Lenguaje   | Servidor LSP       |
|------------|--------------------|
| Lua        | lua_ls             |
| Python     | pyright            |
| C/C++      | clangd             |

## Formateo al guardar

| Lenguaje                   | Formateador      |
|----------------------------|------------------|
| Python                     | ruff             |
| JavaScript / TypeScript    | prettier         |
| HTML / CSS / JSON / YAML   | prettier         |
| Markdown                   | prettier         |
| Lua                        | stylua           |
| C / C++                    | clang-format     |
| Shell / Bash               | shfmt            |

## Linting

| Lenguaje             | Linter        |
|----------------------|---------------|
| Python               | ruff          |
| JavaScript/TypeScript| eslint_d      |
| Shell / Bash         | shellcheck    |

## Árboles de sintaxis (Treesitter)

`c`, `cpp`, `lua`, `vim`, `vimdoc`, `javascript`, `typescript`, `html`, `css`, `json`, `python`, `bash`, `markdown`, `markdown_inline`
