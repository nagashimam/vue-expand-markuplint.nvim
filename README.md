# vue-expand-markuplint.nvim

Neovim plugin for vue-expand-markuplint LSP server, providing HTML validation for Vue Single File Components.

## Features

- Automatic LSP server detection (Mason, global, and local installs)
- Real-time diagnostics for Vue files
- Integration with nvim-lspconfig
- Health check support (`:checkhealth vue-expand-markuplint`)

## Requirements

- Neovim >= 0.8.0
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- Node.js >= 18.0.0
- vue-expand-lsp (see Installation)

## Installation

### 1. Install the LSP Server

#### Option A: Mason (Recommended)

If you use [mason.nvim](https://github.com/williamboman/mason.nvim):

```vim
:MasonInstall vue-expand-lsp
```

Or with mason-lspconfig:

```lua
require('mason').setup()
require('mason-lspconfig').setup {
  ensure_installed = { 'vue_expand_markuplint_lsp' }
}
```

#### Option B: npm (Global)

```bash
npm install -g vue-expand-markuplint
```

#### Option C: npm (Local)

```bash
npm install vue-expand-markuplint
```

### 2. Install the Plugin

#### lazy.nvim

```lua
{
  'nagashimam/vue-expand-markuplint.nvim',
  dependencies = { 'neovim/nvim-lspconfig' },
  ft = 'vue',
  opts = {},
}
```

#### packer.nvim

```lua
use {
  'nagashimam/vue-expand-markuplint.nvim',
  requires = { 'neovim/nvim-lspconfig' },
  ft = 'vue',
  config = function()
    require('vue-expand-markuplint').setup()
  end,
}
```

#### vim-plug

```vim
Plug 'neovim/nvim-lspconfig'
Plug 'nagashimam/vue-expand-markuplint.nvim'

" In your init.lua or after/plugin/vue-expand-markuplint.lua:
" lua require('vue-expand-markuplint').setup()
```

## Configuration

### Default Options

```lua
require('vue-expand-markuplint').setup {
  -- Automatically start LSP when opening Vue files
  autostart = true,

  -- Custom command (auto-detected if nil)
  cmd = nil,

  -- File types to attach to
  filetypes = { 'vue' },

  -- Patterns to find project root
  root_patterns = { 'package.json', '.git' },

  -- Additional options passed to lspconfig.vue_expand_markuplint.setup()
  lsp_opts = {},
}
```

### Custom LSP Server Path

```lua
require('vue-expand-markuplint').setup {
  cmd = { '/path/to/vue-expand-lsp', '--stdio' },
}
```

### With Custom LSP Options

```lua
require('vue-expand-markuplint').setup {
  lsp_opts = {
    on_attach = function(client, bufnr)
      -- Your custom on_attach logic
    end,
    capabilities = require('cmp_nvim_lsp').default_capabilities(),
  },
}
```

## Commands

| Command | Description |
|---------|-------------|
| `:VueExpandMarkuplintSetup` | Manually setup the LSP server |
| `:VueExpandMarkuplintHealth` | Run health check |

## Health Check

Run `:checkhealth vue-expand-markuplint` to verify your setup:

```
vue-expand-markuplint: require("vue-expand-markuplint.health").check()

vue-expand-markuplint ~
- OK nvim-lspconfig is installed
- OK Node.js is installed: v20.10.0
- OK vue-expand-lsp found (global): /usr/local/bin/vue-expand-lsp
- OK Markuplint config found: .markuplintrc
```

## Markuplint Configuration

Create a `.markuplintrc` file in your project root:

```json
{
  "extends": ["markuplint:recommended"]
}
```

See [markuplint documentation](https://markuplint.dev/docs/configuration) for more options.

## Troubleshooting

### LSP server not starting

1. Run `:checkhealth vue-expand-markuplint` to diagnose issues
2. Verify the server is installed: `which vue-expand-lsp`
3. Check `:LspInfo` for LSP client status

### No diagnostics appearing

1. Ensure you have a `.markuplintrc` config file
2. Check `:LspLog` for server errors
3. Verify the file is a `.vue` file

### Using with other Vue LSP servers

vue-expand-markuplint can run alongside Volar or other Vue LSP servers:

```lua
-- Both servers will attach to Vue files
require('vue-expand-markuplint').setup {}
require('lspconfig').volar.setup {}
```

## License

MIT
