require('tokyonight').setup {
  transparent = false,
  style = 'night',
  styles = {
    sidebars = 'transparent',
    floats = 'transparent',
  },
}

vim.cmd.colorscheme 'tokyonight-moon'

require('todo-comments').setup {
  signs = false,
}
