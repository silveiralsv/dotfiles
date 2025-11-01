# LazyVim Configuration for Full-Stack Development

This is a custom LazyVim configuration optimized for full-stack development with:
- **Backend**: Node.js, NestJS, Prisma, GraphQL, SQL databases
- **Frontend**: React, Next.js, TypeScript, Tailwind CSS

## Quick Start

Launch Neovim:
```bash
nvim
```

## Essential Keybindings

### General
- `<leader>` = `Space` (default LazyVim leader key)
- `:Lazy` - Open plugin manager
- `:Mason` - Open LSP/tool installer
- `:checkhealth` - Check Neovim health

### File Navigation
- `<leader>ff` - Find files (Telescope)
- `<leader>fg` - Live grep (search in files)
- `<leader>fb` - Browse buffers
- `<leader>fr` - Recent files
- `<leader>e` - Toggle file explorer

### Code Navigation (Functions & Symbols)
- `<leader>ss` - Show document symbols (functions, classes, etc.)
- `<leader>cs` - Toggle code outline sidebar (Aerial)
- `]f` / `[f` - Jump to next/previous function
- `]c` / `[c` - Jump to next/previous class
- `]F` / `[F` - Jump to end of next/previous function
- `gd` - Go to definition
- `gr` - Go to references
- `gi` - Go to implementation

### Git (LazyGit Integration)
- `<leader>gg` - Open LazyGit
- `<leader>gf` - LazyGit current file history
- `<leader>gc` - LazyGit config

### LSP (Language Server)
- `gd` - Go to definition
- `gr` - Go to references
- `K` - Hover documentation
- `<leader>ca` - Code actions
- `<leader>cr` - Rename symbol
- `<leader>cf` - Format code
- `[d` / `]d` - Previous/next diagnostic

### TypeScript Specific
- `<leader>co` - Organize imports
- `<leader>cR` - Rename file (updates imports)

### Code Editing
- `jj` - Exit insert mode (faster than Esc)
- `gcc` - Toggle line comment
- `gc` (visual mode) - Toggle block comment
- `<leader>cf` - Format document
- `<leader>uf` - Toggle auto-format on save
- `Ctrl+s` - Save file (works in any mode)
- `J` (visual mode) - Move selected lines down
- `K` (visual mode) - Move selected lines up
- `<` / `>` (visual mode) - Indent left/right and keep selection

### HTTP/REST Client (kulala.nvim)
- `<leader>rs` - Send HTTP request
- `<leader>rt` - Toggle HTTP response view
- `<leader>rn` - Jump to next request
- `<leader>rp` - Jump to previous request

### Window Management
- `<C-h/j/k/l>` - Navigate between splits
- `<leader>-` - Split window horizontally
- `<leader>|` - Split window vertically
- `<leader>wd` - Close window

## Installed Language Servers

The following LSPs are configured and will be auto-installed via Mason:

- **TypeScript/JavaScript**: `typescript-language-server`
- **GraphQL**: `graphql-language-service-cli`
- **Prisma**: `prisma-language-server`
- **Tailwind CSS**: `tailwindcss-language-server`
- **CSS**: `css-lsp`
- **ESLint**: `eslint-lsp`, `eslint_d`
- **SQL**: `sqlls`

## Formatters & Linters

- **Prettier**: `prettier`, `prettierd` (for JS, TS, CSS, JSON, YAML, GraphQL)
- **ESLint**: Integrated for linting
- **Stylelint**: For CSS/SCSS

## Plugins Included

### Development Tools
- **nvim-treesitter**: Syntax highlighting
- **nvim-lspconfig**: LSP configuration
- **mason.nvim**: LSP/tool installer
- **conform.nvim**: Code formatting
- **typescript-tools.nvim**: Enhanced TypeScript support
- **nvim-ts-autotag**: Auto-close JSX/TSX tags

### Language Support
- **vim-prisma**: Prisma syntax
- **vim-graphql**: GraphQL syntax
- **package-info.nvim**: Package version info in package.json

### Git Integration
- **lazygit.nvim**: LazyGit integration
- **gitsigns.nvim**: Git signs in gutter

### Utilities
- **kulala.nvim**: Modern HTTP client for testing REST/GraphQL APIs (`.http` files)
- **telescope.nvim**: Fuzzy finder
- **which-key.nvim**: Keybinding hints

## Tips

1. **First-time setup**: When you first open Neovim, Mason will auto-install language servers. This may take a minute.

2. **Check LSP status**: Use `:LspInfo` to see which language servers are attached to the current buffer.

3. **Update plugins**: Use `:Lazy update` to update all plugins.

4. **Update tools**: Use `:Mason` and press `U` to update all installed tools.

5. **Format on save**: Auto-formatting is enabled by default. Toggle with `<leader>uf`.

6. **GraphQL files**: Create `.graphql` or `.gql` files for GraphQL schema/query support.

7. **Prisma files**: `.prisma` files will have syntax highlighting and LSP support.

8. **HTTP client (kulala)**: Create `.http` files to test APIs:
   ```http
   GET http://localhost:3000/api/users
   Content-Type: application/json

   ###

   POST http://localhost:3000/graphql
   Content-Type: application/json

   {
     "query": "{ users { id name } }"
   }
   ```
   Then use `<leader>rs` to send the request!

## Configuration Structure

```
~/.config/nvim/
├── lua/
│   ├── config/
│   │   ├── lazy.lua      # Lazy.nvim setup
│   │   └── ...
│   └── plugins/
│       ├── fullstack.lua  # Your full-stack config
│       ├── lazygit.lua    # LazyGit integration
│       └── example.lua    # Example configs (disabled)
├── init.lua
└── README.md
```

## Customization

To add more plugins or modify configuration:

1. Create a new file in `~/.config/nvim/lua/plugins/`
2. Return a Lua table with plugin specs
3. Restart Neovim or use `:Lazy reload`

Example:
```lua
-- ~/.config/nvim/lua/plugins/custom.lua
return {
  {
    "plugin-author/plugin-name",
    config = function()
      -- Plugin configuration
    end,
  },
}
```

## Troubleshooting

- **LSP not working**: Run `:LspInfo` and `:Mason` to check installation
- **Treesitter errors**: Run `:TSUpdate` to update parsers
- **Plugin errors**: Run `:Lazy sync` to sync plugins
- **Health check**: Run `:checkhealth` for diagnostics

## Resources

- [LazyVim Documentation](https://lazyvim.org)
- [Neovim Documentation](https://neovim.io/doc/)
- [LazyGit](https://github.com/jesseduffield/lazygit)

Enjoy your new development environment!
