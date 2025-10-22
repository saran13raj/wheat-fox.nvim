# wheat-fox.nvim

A warm, earthy dark colorscheme for Neovim based on the paddy-wolf color palette.

![wheat-fox theme preview](https://via.placeholder.com/800x400/1c1b1a/e6d3a9?text=wheat-fox+Theme+Preview)

## ✨ Features

- Warm, earthy colors
- Optimized for long coding sessions
- Support for built-in LSP, Treesitter and semantic highlighting
- Plugin support for popular plugins (NvimTree, Telescope, Lualine, etc.)
- Fully customizable

## 📦 Installation

### [packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
use {
  'saran13raj/wheat-fox.nvim',
  config = function()
    require('wheat-fox').setup()
    vim.cmd.colorscheme('wheat-fox')
  end
}
```

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  'saran13raj/wheat-fox.nvim',
  priority = 1000,
  config = function()
    require('wheat-fox').setup()
    vim.cmd.colorscheme('wheat-fox')
  end,
}
```

### [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'saran13raj/wheat-fox.nvim'
```

Then add to your `init.lua`:

```lua
require('wheat-fox').setup()
vim.cmd.colorscheme('wheat-fox')
```

## ⚙️ Configuration

wheat-fox comes with the following defaults:

```lua
require('wheat-fox').setup({
  transparent = false,       -- Enable this to disable setting the background color
  terminal_colors = true,    -- Configure the color of `:terminal` vim
  styles = {
    comments = {},           -- For modifying the highlight groups of comments
    conditionals = {},
    loops = {},
    functions = {},
    keywords = {},
    strings = {},
    variables = {},
    numbers = {},
    booleans = {},
    properties = {},
    types = {},
    operators = {},
  },
  sidebars = { "qf", "help" }, -- Set the theme for the listed sidebars and floating windows
  floats = { "help", "terminal", "packer" },
})
```

## 🎨 Lualine Theme

To use the wheat-fox theme with lualine, add this to your lualine configuration:

```lua
require('lualine').setup {
  options = {
    theme = 'wheat-fox'
  }
}
```

## 🌈 Highlight Groups

The theme provides highlight groups for:

- All builtin Neovim groups
- Treesitter syntax groups
- LSP semantic tokens
- Common plugins (NvimTree, Telescope, etc.)

## 🔧 Custom Highlight Groups

You can customize specific highlight groups after setting up the theme:

```lua
-- Example: Change the color of comments
vim.api.nvim_set_hl(0, 'Comment', { fg = '#a0a0a0', italic = true })
```

## 🤝 Contributing

Pull requests are welcome! Feel free to open an issue if you find a bug or want to suggest a feature.

## 📄 License

MIT License - see [LICENSE](./LICENSE) for more information.

## 🙏 Acknowledgments

- Inspired by the paddy-wolf color palette

