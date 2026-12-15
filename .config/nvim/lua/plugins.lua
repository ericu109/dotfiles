-- Packer shows up in a floating window
require('packer').init({
  display = {
    open_fn = function()
      return require('packer.util').float({ border = 'rounded' })
    end
  }
})

require('packer').startup(function(use)
  -- let packer manage itself
  use 'wbthomason/packer.nvim'

  -- Fix E828
  use 'pixelastic/vim-undodir-tree'

  -- color scheme(s)
  use {
    'folke/tokyonight.nvim',
    config = function()
      require('tokyonight').setup({
        style = 'night'
      })

      vim.cmd('colorscheme tokyonight')
    end
  }

  -- colorize hex codes and what not, mostly for css/scss
  use {
    'catgoose/nvim-colorizer.lua',
    config = function()
      require('colorizer').setup()
    end,
  }

  -- Undo tree
  use {
    'mbbill/undotree',
    cmd = 'UndotreeToggle',
    config = [[vim.g.undotree_SetFocusWhenToggle = 1]],
  }

  use {
    'nvim-treesitter/nvim-treesitter',
    run = ':TSUpdate',
    branch = 'main'
  }

  use {
    'numToStr/Comment.nvim',
    config = function()
      require('Comment').setup()
    end,
  }

  -- telescope
  use {
    'nvim-telescope/telescope.nvim',
    requires = { { 'nvim-lua/plenary.nvim' } }
  }

  -- LSP
  use 'neovim/nvim-lspconfig'

  -- Completion
  use 'hrsh7th/nvim-cmp'         -- the completion plugin
  use 'hrsh7th/cmp-buffer'       -- completions from the current buffer
  use 'hrsh7th/cmp-path'         -- path completions
  use 'hrsh7th/cmp-cmdline'      --cmdline completions
  use 'saadparwaiz1/cmp_luasnip' -- snippet completions
  use 'hrsh7th/cmp-nvim-lsp'     -- use lsp for completion
  use 'hrsh7th/cmp-nvim-lua'     -- Completion for the nvim api

  -- snippets
  use 'L3MON4D3/LuaSnip'             -- snippet engine
  use 'rafamadriz/friendly-snippets' -- a bunch of snippets for lots of languages

  -- autopairs (auto close (, [, {, etc.)
  use 'windwp/nvim-autopairs'

  use {
    'notjedi/nvim-rooter.lua',
    config = function()
      require('nvim-rooter').setup()
    end
  }

  -- auto complete html tags
  use 'windwp/nvim-ts-autotag'

  -- prettier (html, ts, js, css, etc. formatting)
  use {
    'MunifTanjim/prettier.nvim',
    requires = { { 'nvimtools/none-ls.nvim' } }
  }

  -- telescope window for ui.select (mostly for code_action)
  use 'nvim-telescope/telescope-ui-select.nvim'

  -- f/F/t/T highlighting
  use 'jinh0/eyeliner.nvim'

  -- easymotion like plugin for navigating what's currently on screen.
  use {
    'folke/flash.nvim',
    config = function()
      require('flash').setup({
        highlight = {
          groups = {
            label = 'FlashLabelCustom',
            match = 'FlashMatchCustom',
            current = 'FlashCurrentCustom'
          }
        },
        modes = {
          char = {
            enabled = false
          }
        }
      })

      vim.api.nvim_set_hl(0, 'FlashLabelCustom', { fg = '#d1d4e2', bg = '#8c4a25', bold = true, underline = false })
      vim.api.nvim_set_hl(0, 'FlashMatchCustom', { fg = '#d1d4e2', bold = false, underline = false })
      vim.api.nvim_set_hl(0, 'FlashCurrentCustom', { fg = '#d1d4e2', bold = false, underline = false })

      vim.api.nvim_set_keymap('n', 's', '<cmd>lua require("flash").jump()<cr>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('x', 's', '<cmd>lua require("flash").jump()<cr>', { noremap = true, silent = true })
      vim.api.nvim_set_keymap('o', 's', '<cmd>lua require("flash").jump()<cr>', { noremap = true, silent = true })
    end
  }

  use {
    'leath-dub/snipe.nvim',
    config = function()
      require('snipe').setup()
      vim.keymap.set('n', '<leader>gb', function() require('snipe').open_buffer_menu() end,
        { noremap = true, silent = true })
    end
  }

  use {
    'akinsho/toggleterm.nvim',
    config = function()
      require('toggleterm').setup({
        direction = 'float'
      })

      vim.keymap.set('n', '<leader>t', function()
        vim.cmd(':ToggleTerm dir=' .. vim.fn.expand('%:p:h'))
      end)
    end
  }

  use {
    'lewis6991/gitsigns.nvim',
    config = function()
      require('gitsigns').setup {
        on_attach                    = function(bufnr)
          local gitsigns = require('gitsigns')

          vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = '#9ece6a' })
          vim.api.nvim_set_hl(0, "GitSignsChange", { fg = '#ff9e64' })
          vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = '#db4b4b' })
          vim.api.nvim_set_hl(0, "GitSignsStagedAdd", { fg = '#9d7cd8' })
          vim.api.nvim_set_hl(0, "GitSignsStagedChange", { fg = '#9d7cd8' })

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          -- Navigation
          map('n', ']c', function()
            if vim.wo.diff then
              vim.cmd.normal({ ']c', bang = true })
            else
              gitsigns.nav_hunk('next')
            end
          end)

          map('n', '[c', function()
            if vim.wo.diff then
              vim.cmd.normal({ '[c', bang = true })
            else
              gitsigns.nav_hunk('prev')
            end
          end)

          -- Actions
          -- map('n', '<leader>hs', gitsigns.stage_hunk)
          -- map('n', '<leader>hr', gitsigns.reset_hunk)

          map('v', '<leader>hs', function()
            gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
          end)

          map('v', '<leader>hr', function()
            gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
          end)

          -- map('n', '<leader>hS', gitsigns.stage_buffer)
          -- map('n', '<leader>hR', gitsigns.reset_buffer)
          map('n', '<leader>hp', gitsigns.preview_hunk)
          -- map('n', '<leader>hi', gitsigns.preview_hunk_inline)

          map('n', '<leader>hb', function()
            gitsigns.blame_line({ full = true })
          end)

          map('n', '<leader>hd', gitsigns.diffthis)

          -- map('n', '<leader>hD', function()
          --   gitsigns.diffthis('~')
          -- end)

          map('n', '<leader>hQ', function() gitsigns.setqflist('all') end)
          map('n', '<leader>hq', gitsigns.setqflist)

          -- Toggles
          map('n', '<leader>bl', gitsigns.toggle_current_line_blame)
          -- map('n', '<leader>tw', gitsigns.toggle_word_diff)

          -- Text object
          map({ 'o', 'x' }, 'ih', gitsigns.select_hunk)
        end,
        signs                        = {
          add          = { text = '┃' },
          change       = { text = '┃' },
          delete       = { text = '_' },
          topdelete    = { text = '‾' },
          changedelete = { text = '~' },
          untracked    = { text = '┆' },
        },
        signs_staged                 = {
          add          = { text = '┃' },
          change       = { text = '┃' },
          delete       = { text = '_' },
          topdelete    = { text = '‾' },
          changedelete = { text = '~' },
          untracked    = { text = '┆' },
        },
        signs_staged_enable          = true,
        signcolumn                   = true,  -- Toggle with `:Gitsigns toggle_signs`
        numhl                        = false, -- Toggle with `:Gitsigns toggle_numhl`
        linehl                       = false, -- Toggle with `:Gitsigns toggle_linehl`
        word_diff                    = false, -- Toggle with `:Gitsigns toggle_word_diff`
        watch_gitdir                 = {
          follow_files = true
        },
        auto_attach                  = true,
        attach_to_untracked          = true,
        current_line_blame           = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
        current_line_blame_opts      = {
          virt_text = true,
          virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
          delay = 1000,
          ignore_whitespace = false,
          virt_text_priority = 100,
          use_focus = true,
        },
        current_line_blame_formatter = '<author>, <author_time:%R> - <summary>',
        blame_formatter              = nil, -- Use default
        sign_priority                = 20,
        update_debounce              = 100,
        status_formatter             = nil,   -- Use default
        max_file_length              = 40000, -- Disable if file is longer than this (in lines)
        preview_config               = {
          -- Options passed to nvim_open_win
          style = 'minimal',
          relative = 'cursor',
          row = 0,
          col = 1
        },
      }
    end
  }

  use {
    'NeogitOrg/neogit',
    requires = {
      'sindrets/diffview.nvim',
      'm00qek/baleia.nvim',
      'nvim-telescope/telescope.nvim'
    },
    config = function()
      require('neogit').setup({
        mappings = {
          status = {
            -- github/NeogitOrg/neogit/issues/520#issuecomment-4206443189
            -- git add -N (intent-to-add): move untracked file to Unstaged so diffs are visible
            ["N"] = function()
              local status_buf = require("neogit.buffers.status").instance()

              if not status_buf then
                return
              end

              local item = status_buf.buffer.ui:get_item_under_cursor()
              if not item or item.mode ~= "?" then
                return
              end

              vim.fn.system({ "git", "add", "-N", "--", item.name })

              status_buf:refresh(nil, "intent_to_add")
            end,
          },
        },
        graph_style = 'kitty'
      })
    end
  }
end)

require('telescope').setup({
  defaults = {
    file_ignore_patterns = { "Migrations" }
  },
  extensions = {
    ["ui-select"] = {
      require("telescope.themes").get_dropdown({}),
    }
  }
})
require("telescope").load_extension("ui-select")

-- Config for treesitter
require('nvim-treesitter').setup({
  sync_install = false,
  autoparis = {
    enable = true
  },
  highlight = {
    enable = true,
    additional_vim_regex_highlighting = true -- this is mostly so spell doesn't mark class names and what not
  },
})
vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    -- Enable treesitter highlighting and disable regex syntax
    pcall(vim.treesitter.start)
    -- Enable treesitter-based indentation
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

require('nvim-treesitter').install({
  'all',
})

require('nvim-ts-autotag').setup({})

require('eyeliner').setup({
  -- show highlights only after keypress
  highlight_on_key = true,

  -- dim all other characters if set to true (recommended!)
  dim = true,

  -- set the maximum number of characters eyeliner.nvim will check from
  -- your current cursor position; this is useful if you are dealing with
  -- large files: see https://github.com/jinh0/eyeliner.nvim/issues/41
  max_length = 9999,

  -- filetypes for which eyeliner should be disabled;
  -- e.g., to disable on help files:
  -- disabled_filetypes = {"help"}
  disabled_filetypes = {},

  -- buftypes for which eyeliner should be disabled
  -- e.g., disabled_buftypes = {"nofile"}
  disabled_buftypes = { "nofile" },

  -- add eyeliner to f/F/t/T keymaps;
  -- see section on advanced configuration for more information
  default_keymaps = true,
})

vim.api.nvim_create_autocmd('ColorScheme', {
  pattern = '*',
  callback = function()
    vim.api.nvim_set_hl(0, 'EyelinerPrimary', { fg = '#d28254', bold = true, underline = true })
    vim.api.nvim_set_hl(0, 'EyelinerSecondary', { fg = '#73d9c9', bold = true, underline = false })
    vim.api.nvim_set_hl(0, 'EyelinerDimmed', { fg = '#474e71', bold = false, underline = false })
  end,
})
