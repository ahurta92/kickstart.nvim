-- theme.lua — the colorscheme, and the alternatives to audition.
--
-- CHANGE THIS ONE LINE to keep a different scheme. Names are listed against
-- each plugin below; audition them live first with "Try another colorscheme"
-- in the palette.
local preferred = 'catppuccin-mocha'

-- Why the scheme is applied here and not in lua/options.lua, which is where
-- the comments there still point:
--
-- options.lua is required at init.lua:169, lazy.setup() runs at init.lua:262.
-- A third-party scheme is not on the runtimepath until lazy has loaded its
-- plugins, so naming one in options.lua cannot work — it would error and
-- leave you on whatever loaded last.
--
-- So it is two-stage, and the staging is the point:
--
--   1. options.lua applies the built-in 'default' immediately. That is what
--      a fresh clone, a box with no network, or a 16-colour terminal gets,
--      and it is readable everywhere. The portability argument written up in
--      options.lua still holds exactly as stated.
--   2. If the plugins below did load, `preferred` replaces it during startup.
--      If they did not, the pcall fails quietly and 'default' simply stays.
--
-- (Until 2026-11-11 this file loaded rose-pine and five audition themes, and
-- the note left behind called applying a scheme after options.lua a mistake.
-- The sequencing above is that same override, done deliberately and with a
-- fallback, rather than by accident.)
--
-- Every scheme here honours 'background', so the palette's "Toggle light /
-- dark" and :set background=light keep working, and a terminal that reports a
-- light background still gets a light variant. nightfox is the exception and
-- says so.
--
-- They were chosen for C++ and Python: each has real treesitter and LSP
-- semantic-token support, so templates, namespaces, member variables,
-- decorators and `self` stay distinct instead of collapsing into one
-- "identifier" colour.

-- Applied on LazyDone: every lazy=false plugin is loaded by then, and it is
-- still early enough in startup that nothing has been drawn, so there is no
-- flash of the default scheme. (VeryLazy would be too late — it is scheduled
-- after UIEnter.) Assigning 'background' later re-applies the scheme by
-- itself, so a terminal that answers the background probe late self-corrects.
vim.api.nvim_create_autocmd('User', {
  pattern = 'LazyDone',
  once = true,
  desc = 'Apply the preferred colorscheme, falling back to built-in default',
  callback = function()
    if not pcall(vim.cmd.colorscheme, preferred) then
      vim.notify(string.format("theme: %s is not installed, staying on 'default' (:Lazy sync)", preferred), vim.log.levels.WARN)
    end
  end,
})

---@module 'lazy'
---@type LazySpec
return {
  -- Soft pastels; the most thorough treesitter/LSP integration of the set.
  -- Dark: catppuccin-mocha / -macchiato / -frappe.  Light: catppuccin-latte.
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    lazy = false,
    priority = 900,
    opts = {
      background = { light = 'latte', dark = 'mocha' },
      integrations = { blink_cmp = true, gitsigns = true, mini = true, treesitter = true, which_key = true },
    },
  },

  -- Cool blues, very legible at small font sizes.
  -- Dark: tokyonight-night / -storm / -moon.  Light: tokyonight-day.
  {
    'folke/tokyonight.nvim',
    lazy = false,
    priority = 900,
    opts = { style = 'night', light_style = 'day' },
  },

  -- Muted and low contrast, the easiest here on a long session.
  -- Dark: rose-pine-main / -moon.  Light: rose-pine-dawn.
  {
    'rose-pine/neovim',
    name = 'rose-pine',
    lazy = false,
    priority = 900,
    opts = { dark_variant = 'main' },
  },

  -- Warm retro. sainnhe writes explicit C/C++ highlight rules, so types vs.
  -- functions vs. macros stay separable where generic schemes blur them.
  {
    'sainnhe/gruvbox-material',
    lazy = false,
    priority = 900,
    init = function()
      -- Must be set before :colorscheme gruvbox-material runs.
      vim.g.gruvbox_material_background = 'hard' -- 'hard' | 'medium' | 'soft'
      vim.g.gruvbox_material_foreground = 'material' -- 'material' | 'mix' | 'original'
      vim.g.gruvbox_material_better_performance = 1
      vim.g.gruvbox_material_enable_italic = 0
    end,
  },

  -- Green and warm, same author and the same careful per-language work.
  {
    'sainnhe/everforest',
    lazy = false,
    priority = 900,
    init = function()
      vim.g.everforest_background = 'hard'
      vim.g.everforest_better_performance = 1
      vim.g.everforest_enable_italic = 0
    end,
  },

  -- The strongest C/C++ palette here, but the odd one out on light and dark:
  -- each variant is its own scheme name rather than one scheme reading
  -- 'background', so carbonfox gives you a dark-only config. Name dayfox
  -- instead if you work in a light terminal.
  -- Dark: carbonfox / duskfox / nordfox / terafox.  Light: dayfox / dawnfox.
  { 'EdenEast/nightfox.nvim', lazy = false, priority = 900 },
}
