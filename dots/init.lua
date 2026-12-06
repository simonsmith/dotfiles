local vim = vim
local Plug = vim.fn["plug#"]
-- Set these early to ensure they're available for plugins

local runtime_dir = vim.fn.expand("~/.cache/nvim-runtime")
vim.fn.mkdir(runtime_dir, "p", "0700")
vim.env.XDG_RUNTIME_DIR = runtime_dir

-- Leader keys - set before any mappings
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Enable 24-bit color support
vim.opt.termguicolors = true

-- plugins
-- ============================================================================

vim.call("plug#begin", "~/.config/nvim/plugged")

-- Theme and appearance
Plug("webhooked/kanso.nvim") -- Colorscheme (ink dark, pearl light)
Plug("hoob3rt/lualine.nvim") -- Status line
Plug("nanozuki/tabby.nvim") -- Tab line customization
Plug("nvim-tree/nvim-web-devicons") -- File type icons

-- Terminal integration
Plug("akinsho/toggleterm.nvim", { ["tag"] = "v2.13.1" })
Plug("christoomey/vim-tmux-navigator") -- Seamless tmux/vim navigation

-- File finding and search
Plug("junegunn/fzf", { ["dir"] = "~/.fzf", ["do"] = "./install --all" })
Plug("ibhagwan/fzf-lua", { ["branch"] = "main" }) -- Lua-based FZF interface
Plug("nvim-pack/nvim-spectre") -- Search and replace across files
Plug("nvim-lua/plenary.nvim") -- Lua utility functions (required by many plugins)

-- Editor enhancements
Plug("rcarriga/nvim-notify") -- Better notifications
Plug("MunifTanjim/nui.nvim") -- UI component library
Plug("folke/noice.nvim") -- Better command line, messages, and popupmenu
Plug("folke/which-key.nvim") -- Key binding help
Plug("folke/snacks.nvim") -- gutter, buffer deletion, zoom and focus modes
Plug("folke/persistence.nvim") -- Session management
Plug("y3owk1n/time-machine.nvim") -- Time travel for buffers
Plug("OXY2DEV/markview.nvim")
Plug("sindrets/winshift.nvim") -- Swap/rearrange windows
Plug("Wansmer/treesj")

-- File management
Plug("mikavilpas/yazi.nvim") -- Yazi file manager integration

-- Syntax highlighting and parsing
Plug("nvim-treesitter/nvim-treesitter", { ["branch"] = "main", ["do"] = ":TSUpdate" })
Plug("nvim-treesitter/nvim-treesitter-textobjects", { ["branch"] = "main" }) -- Textobjects (main branch)
Plug("linrongbin16/gitlinker.nvim", { ["commit"] = "63cfbb7" }) -- Generate links to Git hosting

-- Text editing and manipulation
Plug("tpope/vim-repeat") -- Repeat plugin commands with .
Plug("kevinhwang91/nvim-bqf") -- Better quickfix window
Plug("matze/vim-move") -- Move lines and selections
Plug("nvim-mini/mini.pairs") -- Auto-close brackets, quotes, etc.
Plug("stevearc/conform.nvim") -- Code formatting
Plug("mfussenegger/nvim-lint") -- CLI linters (oxlint) via vim.diagnostic

-- Text objects and motions
Plug("chaoren/vim-wordmotion") -- Better word motions (camelCase, etc.)
Plug("wellle/targets.vim") -- Additional text objects
Plug("kana/vim-textobj-user") -- Framework for custom text objects
Plug("kana/vim-textobj-entire") -- Text object for entire buffer
Plug("kana/vim-textobj-line") -- Text object for lines

-- Code quality
Plug("ntpeters/vim-better-whitespace") -- Highlight trailing whitespace

-- Advanced editing
Plug("kylechui/nvim-surround") -- Manipulate surrounding characters
Plug("svermeulen/vim-cutlass") -- Separate cut and delete operations
Plug("gbprod/substitute.nvim") -- Enhanced substitute operations

-- Git integration
Plug("tpope/vim-fugitive") -- Git commands in Vim
Plug("junegunn/gv.vim") -- Git commit browser
Plug("lewis6991/gitsigns.nvim") -- Git signs in gutter
Plug("sindrets/diffview.nvim") -- Git diff and merge tool

-- Web development
Plug("mattn/emmet-vim") -- HTML/CSS abbreviation expansion
Plug("alvan/vim-closetag") -- Auto-close HTML tags
Plug("jwalton512/vim-blade") -- Laravel Blade template support

-- Language Server Protocol and completion
Plug("neoclide/coc.nvim", { ["branch"] = "release" }) -- Intellisense engine

-- Debugging
Plug("mfussenegger/nvim-dap") -- Debug Adapter Protocol client
Plug("nvim-neotest/nvim-nio") -- Async dependency for nvim-dap-ui
Plug("rcarriga/nvim-dap-ui") -- Debugger panes: variables, frames, watches, REPL
Plug("theHamsta/nvim-dap-virtual-text") -- Inline variable values while stopped
Plug("xdebug/vscode-php-debug", { ["do"] = "npm ci && npm run build && npm prune --omit=dev" }) -- Standalone Xdebug adapter

vim.call("plug#end")

-- coc extensions
-- ============================================================================

vim.g.coc_global_extensions = {
  "coc-tsserver", -- TypeScript/JavaScript
  "coc-eslint", -- ESLint integration
  "coc-json", -- JSON support
  "coc-css", -- CSS support
  "coc-stylelintplus", -- Stylelint integration
  "coc-cssmodules", -- CSS Modules support
  "coc-blade", -- Laravel Blade support
  "coc-yaml", -- YAML support
  "coc-html", -- HTML support
  "@yaegassy/coc-intelephense", -- PHP language server
  "@yaegassy/coc-tailwindcss3", -- Tailwind CSS support
  "@yaegassy/coc-laravel", -- Laravel support
  "@yaegassy/coc-volar", -- Modern Vue.js language server
  "coc-java", -- Java language server (JDT LS, activates on .java files)
}

-- Suppress coc.nvim node warnings
vim.g.coc_disable_startup_warning = 1

-- editor settings
-- ============================================================================

-- File handling
vim.opt.swapfile = false -- Disable swap files
vim.opt.backup = false -- Disable backup files
vim.opt.writebackup = false -- Never make a pre-write backup, so a save can't be blocked by E509
vim.opt.backupcopy = "yes" -- Preserve symlinks when writing
vim.opt.undofile = true -- Enable persistent undo
vim.opt.undolevels = 1000 -- Maximum number of undos
vim.opt.undoreload = 10000 -- Maximum lines to save for undo on buffer reload
vim.opt.directory = ".,$TEMP"

-- Display and appearance
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.cursorline = true -- Highlight current line
vim.opt.showmatch = true -- Highlight matching brackets
vim.opt.showmode = false -- Hide mode indicator (lualine shows it)
vim.opt.showcmd = true -- Show command as it's being typed
vim.opt.ruler = true -- Show line and column numbers
vim.opt.signcolumn = "yes" -- Always show sign column
vim.opt.title = true -- Enable window title
vim.opt.synmaxcol = 250 -- Limit syntax highlighting to avoid lag
vim.opt.fillchars:append({ diff = "-" })

-- Text formatting and layout
vim.opt.textwidth = 80 -- Maximum line width
vim.opt.wrap = false -- Disable line wrapping
vim.opt.linebreak = true -- Break lines at word boundaries
vim.opt.startofline = false -- Keep cursor column when moving vertically

-- Indentation
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.tabstop = 2 -- Number of spaces for a tab
vim.opt.softtabstop = 2 -- Number of spaces for tab in insert mode
vim.opt.shiftwidth = 2 -- Number of spaces for auto-indent

-- Folding
vim.opt.foldmethod = "indent" -- Use indentation for folding
vim.opt.foldenable = false -- Start with all folds open

-- Search settings
vim.opt.ignorecase = true -- Case-insensitive search
vim.opt.smartcase = true -- Case-sensitive if uppercase present

-- Scrolling
vim.opt.scrolloff = 3 -- Minimum lines to keep above/below cursor
vim.opt.sidescrolloff = 15 -- Minimum columns to keep left/right of cursor
vim.opt.sidescroll = 1 -- Scroll horizontally one column at a time

-- Window splitting
vim.opt.splitbelow = true -- Open horizontal splits below
vim.opt.splitright = true -- Open vertical splits to the right

-- System integration
vim.opt.clipboard = "unnamedplus" -- Use system clipboard
vim.opt.hidden = true -- Allow switching buffers without saving

-- Completion and wildmenu
vim.opt.complete:remove("i") -- Don't scan included files
vim.opt.complete:append("kspell") -- Add spell checking to completion
vim.opt.completeopt:remove("preview") -- Don't show preview window

-- Performance
vim.opt.updatetime = 300 -- Faster completion and git signs
vim.opt.ttyfast = true -- Fast terminal connection

-- Session management
vim.opt.sessionoptions:append("tabpages,globals") -- Include tabs and globals in sessions

-- Spell checking
vim.opt.spelllang = "en" -- English spelling

-- Security and modelines
vim.opt.modeline = true -- Enable modelines
vim.opt.modelines = 4 -- Check first/last 4 lines for modelines
vim.opt.exrc = true -- Enable project-specific vimrc
vim.opt.secure = true -- Restrict dangerous commands in project vimrc

-- Error handling
vim.opt.errorbells = false -- Disable error bells
vim.opt.shortmess = "aoOtIWcFs" -- Shorten various messages

-- File navigation
vim.opt.path:append(".,src") -- Add current and src dirs to path
vim.opt.suffixesadd:append(".css,index.css,.js,.jsx,.scss,.ts,.tsx") -- File extensions for gf

-- HTML specific
vim.g.html_indent_tags = "li|p" -- Treat <li> and <p> as block tags

-- theme configuration
-- ============================================================================

local function trim(s)
  return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function read_theme_mode()
  local path = vim.fn.expand("~/.config/theme")
  local ok, lines = pcall(vim.fn.readfile, path)
  if not ok or #lines == 0 then
    return "dark"
  end
  local mode = trim(lines[1])
  if mode == "light" then
    return "light"
  end
  return "dark"
end

local function write_theme_mode(mode)
  local path = vim.fn.expand("~/.config/theme")
  pcall(vim.fn.writefile, { mode }, path)
end

local setup_fzf_lua
local setup_lualine
local dap
local dap_statusline

local function kanso_theme()
  return require("kanso.colors").setup().theme
end

-- mix `alpha` of fg into bg
local function blend(fg, bg, alpha)
  return require("kanso.lib.color")(bg):blend(fg, alpha):to_hex()
end

require("kanso").setup({
  italics = false,
  background = {
    dark = "ink",
    light = "pearl",
  },
  overrides = function(colors)
    local theme = colors.theme
    local bg = theme.ui.bg
    local dap_breakpoint_bg = blend(theme.diag.error, bg, 0.15)
    local dap_stopped_bg = blend(theme.diag.warning, bg, 0.25)
    return {
      DapBreakpointLine = { bg = dap_breakpoint_bg },
      DapBreakpointSign = { fg = theme.diag.error, bg = dap_breakpoint_bg },
      DapBreakpointNumber = { fg = theme.diag.error, bg = dap_breakpoint_bg },
      DapStoppedLine = { bg = dap_stopped_bg },
      DapStoppedSign = { fg = theme.diag.warning, bg = dap_stopped_bg },
      DapStoppedNumber = { fg = theme.diag.warning, bg = dap_stopped_bg },
      YankFlash = { bg = theme.ui.bg_search },
      -- kanso draws separators in the background colour, keep splits visible
      WinSeparator = { fg = theme.ui.bg_p2 },
      CursorLine = { bg = blend(theme.ui.bg_p2, bg, 0.7) },
      LineNr = { fg = blend(theme.ui.cursor_line_nr_foreground, bg, 0.6) },
      CursorLineNr = { fg = theme.ui.fg_dim },
      Comment = { fg = blend(theme.syn.comment, bg, 0.8) },
      SnacksDim = { fg = blend(theme.syn.comment, bg, 0.45) },
      -- lift the yazi popup off the buffer behind it
      YaziFloat = { fg = theme.ui.fg, bg = theme.ui.bg_p1 },
      YaziFloatBorder = { fg = theme.ui.nontext, bg = theme.ui.bg_p1 },
      WhichKeyNormal = { fg = theme.ui.fg, bg = blend(theme.ui.bg_p1, bg, 0.5) },
      WhichKeyBorder = { fg = theme.ui.nontext, bg = blend(theme.ui.bg_p1, bg, 0.5) },
    }
  end,
})

local function apply_kanso(mode)
  vim.env.BAT_THEME = "ansi"
  vim.o.background = mode
  vim.cmd("silent! colorscheme kanso")
end

local theme_mode = read_theme_mode()
apply_kanso(theme_mode)

vim.keymap.set("n", "<leader>T", function()
  if vim.fn.executable("theme") == 1 then
    vim.fn.system({ "theme", "toggle" })
  else
    local current = read_theme_mode()
    local next_mode = current == "light" and "dark" or "light"
    write_theme_mode(next_mode)
  end

  local new_mode = read_theme_mode()
  apply_kanso(new_mode)
  if setup_fzf_lua then
    setup_fzf_lua()
  end
end, { desc = "Toggle theme day/night" })

-- plugin configurations
-- ============================================================================

-- ----------------------------------------------------------------------------
-- UI & appearance (icons, which-key, cmdline/messages, notifications,
-- statusline, tabline, markdown)
-- ----------------------------------------------------------------------------

-- Web Dev Icons
require("nvim-web-devicons").setup()

-- Which Key - Show key binding help (defines `wk`, used throughout this file)
local wk = require("which-key")
wk.setup({
  delay = 200, -- Delay in ms before which-key popup appears (reduces lag for single key mappings)
  show_help = false,
  plugins = { spelling = true },
})

-- Snacks - gutter and focus modes
local snacks = require("snacks")
snacks.setup({
  statuscolumn = {
    enabled = true,
    left = { "sign" },
    right = { "git" },
  },
  dim = {
    animate = { enabled = false },
  },
  zen = {
    toggles = { dim = false },
  },
})
snacks.toggle.dim():map("<leader>i")

-- Noice - Better UI for messages, cmdline and popupmenu
require("noice").setup({
  notify = {
    enabled = false, -- Disable noice notifications (using nvim-notify)
  },
  routes = {
    -- Filter out common noise
    { filter = { event = "msg_show", kind = "", find = "written" }, skip = true },
    { filter = { event = "msg_show", kind = "" }, skip = true },
    { filter = { event = "msg_show", kind = "lua_error" }, view = "mini" },
    { filter = { find = "Hunk" }, skip = true },
    { filter = { find = "intelephense" }, skip = true },
    { filter = { find = "E37" }, skip = true }, -- No write since last change
    { filter = { find = "E162" }, view = "mini" }, -- Pattern matching issues
    { filter = { find = "Invalid 'end_col': out of range" }, skip = true }, -- Treesitter highlighting errors
    { filter = { find = "Error: Range#create" }, skip = true }, -- Treesitter highlighting errors
    { filter = { find = "decoration provider.*treesitter" }, skip = true }, -- Treesitter decoration errors
    { filter = { find = "E486.*treesitter" }, skip = true },
  },
  presets = {
    command_palette = true, -- Position cmdline and popupmenu together
    long_message_to_split = true, -- Send long messages to split
  },
})

-- Notify - Better notifications
require("notify").setup({
  timeout = 4000,
  stages = "static", -- Don't animate notifications
})

-- Lualine - Status line
setup_lualine = function()
  local theme = kanso_theme()
  local theme_bg = theme.ui.bg
  -- a step stronger than bg_p1 so the statusline separates from the buffer
  local subtle_surface = (function(fg, bg, alpha)
    local out = "#"
    for i = 2, 6, 2 do
      local f, b = tonumber(fg:sub(i, i + 1), 16), tonumber(bg:sub(i, i + 1), 16)
      out = out .. string.format("%02x", math.floor(b + (f - b) * alpha + 0.5))
    end
    return out
  end)(theme.ui.fg_dim, theme_bg, 0.12)
  local lualine_theme = dofile(vim.api.nvim_get_runtime_file("lua/lualine/themes/auto.lua", false)[1])
  for _, sections in pairs(lualine_theme) do
    sections.b.bg = subtle_surface
    -- auto resolves to kanso's lualine theme, which only defines `c` for normal/inactive
    if sections.c then
      sections.c.bg = subtle_surface
    end
  end

  lualine_theme.inactive = vim.deepcopy(lualine_theme.inactive)
  for _, sections in pairs(lualine_theme.inactive) do
    sections.bg = theme_bg
  end

  require("lualine").setup({
    options = {
      icons_enabled = true,
      theme = lualine_theme,
      component_separators = {},
      section_separators = {},
      disabled_filetypes = {},
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = {
        {
          "branch",
          color = function()
            return { fg = vim.o.background == "light" and "#696969" or "#a8a8a8", gui = "bold" }
          end,
        },
      },
      lualine_c = {
        {
          "filename",
          path = 1, -- Show relative path
        },
      },
      lualine_x = {
        {
          function()
            return dap_statusline and dap_statusline() or ""
          end,
          cond = function()
            return dap and dap.session() ~= nil
          end,
          color = function()
            local session = dap.session()
            local theme = kanso_theme()
            return session and session.stopped_thread_id and { fg = theme.diag.warning } or { fg = theme.diag.info }
          end,
        },
        {
          require("noice").api.statusline.mode.get,
          cond = require("noice").api.statusline.mode.has,
          color = function()
            return { fg = kanso_theme().syn.constant }
          end,
        },
      },
      lualine_y = {
        {
          "diagnostics",
          sources = { "coc", "nvim_diagnostic" },
          sections = { "error", "warn", "info", "hint" },
          symbols = { error = "● ", warn = "▲ ", info = "● ", hint = "◆ " },
        },
      },
      lualine_z = {},
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = {
        {
          "filename",
          path = 1,
          color = function()
            local theme = kanso_theme()
            return {
              fg = theme.syn.comment,
              bg = theme.ui.bg,
            }
          end,
        },
      },
      lualine_x = {},
      lualine_y = {},
      lualine_z = {},
    },
    tabline = {},
    extensions = {},
  })
end

-- Tabby - Custom tabline
require("tabby.tabline").set(function(line)
  local theme = {
    fill = "Normal",
    head = "TabLine",
    current_tab = "TabLineSel",
    tab = "TabLine",
    win = "TabLine",
    tail = "TabLine",
  }

  return {
    line.tabs().foreach(function(tab)
      local hl = tab.is_current() and theme.current_tab or theme.tab
      return {
        line.sep("", hl, theme.fill),
        tab.is_current() and "" or "",
        tab.name(),
        tab.close_btn(""),
        line.sep(" ", hl, theme.fill),
        hl = hl,
        margin = " ",
      }
    end),
    line.spacer(),
    line.wins_in_tab(line.api.get_current_tab()).foreach(function(win)
      return {
        line.sep(" ", theme.win, theme.fill),
        "",
        win.buf_name(),
        line.sep(" ", theme.win, theme.fill),
        hl = theme.win,
        margin = " ",
      }
    end),
    hl = theme.fill,
  }
end, {
  nerdfont = true,
  lualine_theme = "auto",
  tab_name = {
    name_fallback = function(tabid)
      return "tab-" .. tabid
    end,
  },
  buf_name = {
    mode = "unique",
  },
})

vim.o.showtabline = 1 -- Show tabline only when multiple tabs

-- ----------------------------------------------------------------------------
-- Terminal & window navigation
-- ----------------------------------------------------------------------------

-- Toggle terminal
require("toggleterm").setup({
  direction = "horizontal",
  shade_terminals = false,
  persist_size = false,
  size = function(term)
    if term.direction == "horizontal" then
      return math.floor(vim.o.lines * 0.40)
    end
    return math.floor(vim.o.columns * 0.40)
  end,
})

-- Debug Adapter Protocol / PHP Xdebug
-- Start the listener with <leader>Dc, then trigger Xdebug from a browser or CLI.
dap = require("dap")
local dapui = require("dapui")

dap_statusline = function()
  local session = dap.session()
  if not session then
    return ""
  end
  if session.stopped_thread_id then
    return "● DAP paused"
  end
  if next(session.threads) then
    return "▶ DAP running"
  end
  return "◌ DAP listening"
end

local function open_scopes_float()
  dapui.float_element("scopes", { enter = true, width = 100, height = 30 })
end

local function close_scopes_float()
  require("dapui.windows").close_float("scopes")
end

dapui.setup({
  layouts = {},
  render = {
    max_value_lines = 3,
  },
})

require("nvim-dap-virtual-text").setup({
  enabled = false,
})

vim.fn.sign_define("DapBreakpoint", {
  text = "●",
  texthl = "DapBreakpointSign",
  linehl = "DapBreakpointLine",
  numhl = "DapBreakpointNumber",
})
vim.fn.sign_define("DapBreakpointCondition", {
  text = "◆",
  texthl = "DiagnosticSignWarn",
  linehl = "DiagnosticVirtualTextWarn",
  numhl = "DiagnosticSignWarn",
})
vim.fn.sign_define("DapBreakpointRejected", {
  text = "●",
  texthl = "DiagnosticSignError",
  numhl = "DiagnosticSignError",
})
vim.fn.sign_define("DapStopped", {
  text = "▶",
  texthl = "DapStoppedSign",
  linehl = "DapStoppedLine",
  numhl = "DapStoppedNumber",
})

dap.adapters.php = {
  type = "executable",
  command = "node",
  args = { vim.fn.stdpath("config") .. "/plugged/vscode-php-debug/out/phpDebug.js" },
}

dap.configurations.php = {
  {
    type = "php",
    request = "launch",
    name = "Listen for Xdebug",
    port = 9003,
  },
}

dap.listeners.before.event_stopped.dapui_scopes = open_scopes_float
dap.listeners.before.event_continued.dapui_scopes = close_scopes_float
dap.listeners.before.event_terminated.dapui_scopes = close_scopes_float
dap.listeners.before.event_exited.dapui_scopes = close_scopes_float
dap.listeners.after.event_thread.dapui_config = function(session, event)
  -- The PHP adapter keeps listening after a request ends, but emits a thread
  -- exit when Xdebug disconnects (including when its server is killed).
  if event.reason == "exited" and not session.closed and next(session.threads) == nil then
    close_scopes_float()
  end
end

wk.add({
  { "<leader>t", ":ToggleTerm<cr>", desc = "Toggle terminal", mode = "n" },
})

wk.add({
  { "<leader>D", group = "Debug", mode = "n" },
  { "<leader>Db", dap.toggle_breakpoint, desc = "Toggle breakpoint", mode = "n" },
  { "<leader>Dc", dap.continue, desc = "Listen for Xdebug / continue", mode = "n" },
  { "<leader>Di", dap.step_into, desc = "Step into", mode = "n" },
  { "<leader>Do", dap.step_over, desc = "Step over", mode = "n" },
  { "<leader>DO", dap.step_out, desc = "Step out", mode = "n" },
  { "<leader>Dt", open_scopes_float, desc = "Show variables", mode = "n" },
  {
    "<leader>DB",
    function()
      dapui.float_element("breakpoints", { enter = true, width = 80, height = 20 })
    end,
    desc = "Show breakpoints",
    mode = "n",
  },
  {
    "<leader>Dr",
    function()
      dapui.float_element("repl", { enter = true, width = 100, height = 20 })
    end,
    desc = "Open debug REPL",
    mode = "n",
  },
  { "<leader>Dx", dap.terminate, desc = "Terminate session", mode = "n" },
  { "<leader>DX", dap.clear_breakpoints, desc = "Clear all breakpoints", mode = "n" },
  {
    "<leader>De",
    function()
      dapui.eval()
    end,
    desc = "Evaluate expression",
    mode = { "n", "v" },
  },
})

-- Window navigation using vim-tmux-navigator (seamlessly moves between vim and tmux)
vim.g.tmux_navigator_no_mappings = 1
wk.add({
  { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Tmux navigate left", mode = "n", silent = true },
  { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Tmux navigate down", mode = "n", silent = true },
  { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Tmux navigate up", mode = "n", silent = true },
  { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Tmux navigate right", mode = "n", silent = true },
})

local function set_toggleterm_keymaps()
  local opts = { buffer = true, silent = true }

  wk.add({
    { "<Esc>", [[<C-\><C-n>]], desc = "Exit terminal mode", mode = "t", buffer = opts.buffer, silent = opts.silent },
    { "jk", [[<C-\><C-n>]], desc = "Exit terminal mode", mode = "t", buffer = opts.buffer, silent = opts.silent },
    -- Use TmuxNavigate for seamless vim/tmux navigation from terminal buffers
    {
      "<C-h>",
      "<Cmd>TmuxNavigateLeft<CR>",
      desc = "Tmux navigate left",
      mode = "t",
      buffer = opts.buffer,
      silent = opts.silent,
    },
    {
      "<C-j>",
      "<Cmd>TmuxNavigateDown<CR>",
      desc = "Tmux navigate down",
      mode = "t",
      buffer = opts.buffer,
      silent = opts.silent,
    },
    {
      "<C-k>",
      "<Cmd>TmuxNavigateUp<CR>",
      desc = "Tmux navigate up",
      mode = "t",
      buffer = opts.buffer,
      silent = opts.silent,
    },
    {
      "<C-l>",
      "<Cmd>TmuxNavigateRight<CR>",
      desc = "Tmux navigate right",
      mode = "t",
      buffer = opts.buffer,
      silent = opts.silent,
    },
    { "<C-w>", [[<C-\><C-n><C-w>]], desc = "Window commands", mode = "t", buffer = opts.buffer, silent = opts.silent },
  })
end

vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "term://*toggleterm#*",
  callback = set_toggleterm_keymaps,
})

-- ----------------------------------------------------------------------------
-- Editing (yank highlight, split/join, pairs, surround, substitute, comments)
-- ----------------------------------------------------------------------------

-- Highlight yanked text briefly
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.hl.on_yank({ higroup = "YankFlash", timeout = 300 })
  end,
})

-- TreeSJ - Split/join blocks of code
require("treesj").setup({ use_default_keymaps = false })
vim.keymap.set("n", "gj", require("treesj").toggle, { desc = "Toggle split/join block" })

-- Mini.pairs - Auto-close brackets, quotes, etc.
require("mini.pairs").setup()

-- Surround - Manipulate surrounding characters
require("nvim-surround").setup()

-- Substitute - Enhanced substitute operations
require("substitute").setup()

-- ----------------------------------------------------------------------------
-- Finding & search (buffer history, fuzzy finder, project search/replace)
-- ----------------------------------------------------------------------------

-- Time Machine - Buffer history navigation
require("time-machine").setup({})

-- FZF Lua - Fuzzy finder
local actions = require("fzf-lua.actions")
setup_fzf_lua = function()
  require("fzf-lua").setup({
    -- Basename first, directory dimmed after it (better for fuzzy matching)
    formatter = "path.filename_first",
    -- Dim the directory part rendered by path.filename_first
    hls = {
      dir_part = "Comment",
    },
    winopts = {
      treesitter = true, -- Syntax-highlight file entries in the results list
      height = 0.85, -- Taller window for better visibility
      width = 0.80, -- Wider for modern feel
      row = 0.40, -- Slightly lower than center
      border = "rounded", -- Smooth rounded corners
      backdrop = 90, -- Very subtle backdrop
      preview = {
        default = "bat", -- Use bat for fast, syntax-highlighted file previews
        hidden = false, -- Show preview by default (toggle with F4)
        border = "rounded",
        scrollbar = "border", -- Scrollbar in border (no overlay)
        delay = 50, -- Snappy preview
        winopts = {
          number = false, -- Cleaner preview without line numbers
          relativenumber = false,
        },
      },
    },
    -- Use fzf's native theming for performance (no icons needed)
    fzf_colors = {
      ["fg"] = { "fg", "Normal" },
      ["bg"] = { "bg", "Normal" },
      ["hl"] = { "fg", "Statement" },
      ["fg+"] = { "fg", "Normal" },
      ["bg+"] = { "bg", "Visual" },
      ["hl+"] = { "fg", "Statement" },
      ["info"] = { "fg", "PreProc" },
      ["prompt"] = { "fg", "Conditional" },
      ["pointer"] = { "fg", "Exception" },
      ["marker"] = { "fg", "Keyword" },
      ["spinner"] = { "fg", "Label" },
      ["header"] = { "fg", "Comment" },
      ["gutter"] = { "bg", "Normal" },
    },
    fzf_opts = {
      ["--ansi"] = true,
      ["--info"] = "inline-right",
      ["--height"] = "100%",
      ["--layout"] = "reverse",
      ["--border"] = "none", -- We handle border via winopts
      ["--pointer"] = "▶",
      ["--marker"] = "✓",
      ["--prompt"] = "❯ ",
    },
    git = {
      files = {
        git_icons = true, -- Colored M/A/? status markers next to files
        file_icons = "devicons",
      },
    },
    files = {
      rg_opts = [[--color=never --files --hidden --follow -g "!.git"]],
      fd_opts = [[--color=never --type f --hidden --follow --exclude .git]],
      git_icons = false, -- Keep disabled for performance
      file_icons = "devicons",
      prompt = "Files❯ ",
    },
    grep = {
      prompt = "Rg❯ ",
      git_icons = false,
      file_icons = false,
    },
    buffers = {
      prompt = "Buffers❯ ",
      file_icons = false,
    },
    actions = {
      files = {
        ["default"] = actions.file_edit,
        ["ctrl-v"] = actions.file_vsplit,
        ["ctrl-x"] = actions.file_split,
      },
    },
  })
end

setup_fzf_lua()

-- Spectre - Search and replace across files
require("spectre").setup({
  mappings = {
    ["toggle_line"] = {
      map = "dd",
      cmd = "<cmd>lua require('spectre').toggle_line()<CR>",
      desc = "toggle current item",
    },
    ["enter_file"] = {
      map = "<cr>",
      cmd = "<cmd>lua require('spectre.actions').select_entry()<CR>",
      desc = "goto current file",
    },
    ["run_current_replace"] = {
      map = "<leader>rc",
      cmd = "<cmd>lua require('spectre.actions').run_current_replace()<CR>",
      desc = "replace current line",
    },
    ["run_replace"] = {
      map = "<leader>R",
      cmd = "<cmd>lua require('spectre.actions').run_replace()<CR>",
      desc = "replace all",
    },
  },
})

-- ----------------------------------------------------------------------------
-- Session
-- ----------------------------------------------------------------------------

-- Persistence - Session management
require("persistence").setup({
  need = 1, -- Minimum number of file buffers required
  branch = true, -- Use git branch in session name
})

-- ----------------------------------------------------------------------------
-- Git (diff/merge tool, hosting links, sign-column hunks)
-- ----------------------------------------------------------------------------

-- Diffview setup
require("diffview").setup({
  enhanced_diff_hl = true,
  view = {
    merge_tool = {
      layout = "diff3_horizontal",
      winbar_info = true,
      disable_diagnostics = true,
    },
  },
  keymaps = {
    view = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } } },
    file_panel = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } } },
    file_history_panel = { { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Close diffview" } } },
  },
  hooks = {},
})

-- toggle diffview: close if focused, reuse an open view, otherwise open one
local function diffview_toggle()
  local lib = require("diffview.lib")
  if lib.get_current_view() then
    vim.cmd("DiffviewClose")
    return
  end
  for _, view in ipairs(lib.views) do
    if view.tabpage and vim.api.nvim_tabpage_is_valid(view.tabpage) then
      vim.api.nvim_set_current_tabpage(view.tabpage)
      return
    end
  end
  vim.cmd("DiffviewOpen")
end

wk.add({
  { "<leader>gd", diffview_toggle, desc = "Toggle diffview", mode = "n" },
})

-- Git Linker - Generate links to Git hosting
require("gitlinker").setup({
  router = {
    browse = {
      ["^ssh%.github%.com"] = "https://github.com/"
        .. "{_A.ORG}/"
        .. "{_A.REPO}/blob/"
        .. "{_A.REV}/"
        .. "{_A.FILE}"
        .. "#L{_A.LSTART}"
        .. "{_A.LEND > _A.LSTART and ('-L' .. _A.LEND) or ''}",
    },
  },
})

-- Git Signs - Git integration in sign column
require("gitsigns").setup({
  signs = {
    add = { text = "▌" },
    change = { text = "▌" },
    delete = { text = "▁" },
    topdelete = { text = "▔" },
    changedelete = { text = "▌" },
    untracked = { text = "┆" },
  },
  on_attach = function(bufnr)
    local gs = package.loaded.gitsigns

    local function map(mode, l, r, opts)
      opts = opts or {}
      opts.buffer = bufnr
      opts.mode = mode
      wk.add({
        vim.tbl_extend("force", { l, r }, opts),
      })
    end

    -- Git hunk navigation
    map("n", "]c", function()
      if vim.wo.diff then
        return "]c"
      end
      vim.schedule(function()
        gs.next_hunk()
      end)
      return "<Ignore>"
    end, { expr = true, desc = "Next git hunk" })

    map("n", "[c", function()
      if vim.wo.diff then
        return "[c"
      end
      vim.schedule(function()
        gs.prev_hunk()
      end)
      return "<Ignore>"
    end, { expr = true, desc = "Previous git hunk" })
  end,
})

-- let zen mode hide Git signs and restore their previous state
snacks.toggle({
  id = "git_signs",
  name = "Git signs",
  get = function()
    return require("gitsigns.config").config.signcolumn
  end,
  set = function(state)
    require("gitsigns").toggle_signs(state)
  end,
})

-- ----------------------------------------------------------------------------
-- Formatting (conform + range-aware format command)
-- ----------------------------------------------------------------------------

-- Conform - Code formatting
local prettier_only = { "prettierd", "prettier", stop_after_first = true }
local prettier_mdformat = { "prettierd", "prettier", "mdformat", stop_after_first = true }
local lua_format = { "stylua", stop_after_first = true }
local spotless_only = { "spotless_maven" }
local scala_fmt = { "scalafmt_native" }

require("conform").setup({
  formatters = {
    -- scalafmt-native is the only scalafmt binary on PATH (conform's built-in
    -- scalafmt formatter expects a `scalafmt` command). --stdout is required:
    -- without it scalafmt-native prints nothing for already-formatted input,
    -- which would blank the buffer. cwd is the file's dir so .scalafmt.conf is
    -- discovered upward regardless of neovim's cwd.
    scalafmt_native = {
      command = "scalafmt-native",
      args = { "--stdin", "--stdout", "--assume-filename", "$FILENAME" },
      stdin = true,
      cwd = function(_, ctx)
        return ctx.dirname
      end,
    },
  },
  formatters_by_ft = {
    -- JavaScript/TypeScript ecosystem (Biome first, Prettier fallback)
    javascript = prettier_only,
    javascriptreact = prettier_only,
    typescript = prettier_only,
    typescriptreact = prettier_only,
    json = prettier_only,
    jsonc = prettier_only,
    html = prettier_only,
    css = prettier_only,

    -- Prettier only formats
    php = prettier_only,
    blade = prettier_only,
    vue = prettier_only,
    yaml = prettier_only,

    -- Markdown formats
    markdown = prettier_mdformat,
    ["markdown.mdx"] = prettier_mdformat,

    -- Lua formats
    lua = lua_format,
    vim = lua_format,

    -- Java formats
    java = spotless_only,

    -- Scala formats
    scala = scala_fmt,
    sbt = scala_fmt,
  },
})

-- Custom format command with range support
vim.api.nvim_create_user_command("RunFormat", function(args)
  local range = nil
  if args.count ~= -1 then
    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
    range = {
      start = { args.line1, 0 },
      ["end"] = { args.line2, end_line:len() },
    }
  end
  require("conform").format({ async = true, lsp_format = "fallback", range = range })
end, { range = true })

-- ----------------------------------------------------------------------------
-- Linting (nvim-lint runs the oxlint CLI, results go through vim.diagnostic)
-- ----------------------------------------------------------------------------

-- oxlint's language server (`oxlint --lsp`, 1.77) panics when the config loads
-- jsPlugins, so the CLI is used instead. coc keeps handling eslint repos.
local lint = require("lint")
local oxlint_config_files = { ".oxlintrc.json", "oxlint.config.ts" }
local oxlint_filetypes = {
  javascript = true,
  javascriptreact = true,
  typescript = true,
  typescriptreact = true,
  vue = true,
}

local oxlint_parse = lint.linters.oxlint.parser
lint.linters.oxlint.parser = function(output, bufnr, cwd)
  local diagnostics = oxlint_parse(output, bufnr, cwd)
  for _, diagnostic in ipairs(diagnostics) do
    -- the github format repeats "path:line:col: " at the start of each message
    diagnostic.message = (diagnostic.message:gsub("^.-:%d+:%d+: ", ""))
  end
  return diagnostics
end

-- project root holding an oxlint config, or nil when oxlint does not apply
local function oxlint_root(bufnr)
  if not oxlint_filetypes[vim.bo[bufnr].filetype] then
    return nil
  end
  return vim.fs.root(bufnr, oxlint_config_files)
end

local function oxlint_cmd(root)
  local local_binary = root .. "/node_modules/.bin/oxlint"
  return vim.uv.fs_stat(local_binary) and local_binary or "oxlint"
end

vim.api.nvim_create_augroup("oxlint", { clear = true })
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
  group = "oxlint",
  callback = function(args)
    local root = oxlint_root(args.buf)
    if root then
      lint.try_lint("oxlint", { cwd = root })
    end
  end,
})

-- match coc's diagnostic look: same signs, most severe sign wins on a line
vim.diagnostic.config({
  severity_sort = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "●",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "◆",
    },
  },
  float = {
    border = "rounded",
    header = "",
    prefix = "",
    max_width = 90,
    max_height = 20,
    -- mirrors coc's "%message (%source%code)" format
    suffix = function(diagnostic)
      return (" (%s %s)"):format(diagnostic.source, diagnostic.code), ""
    end,
  },
})

-- like coc's diagnostic.checkCurrentLine: show the line's diagnostics on hold
vim.api.nvim_create_autocmd("CursorHold", {
  group = "oxlint",
  callback = function()
    local lnum = vim.api.nvim_win_get_cursor(0)[1] - 1
    if #vim.diagnostic.get(0, { lnum = lnum }) == 0 then
      return
    end
    local _, win = vim.diagnostic.open_float({ scope = "line", focus = false })
    if win then
      vim.wo[win].winhighlight = "NormalFloat:CocFloating,FloatBorder:CocFloatBorder"
    end
  end,
})

-- jump to the next/previous diagnostic from either coc or vim.diagnostic, wrapping
local function jump_diagnostic(forward)
  local cursor = vim.api.nvim_win_get_cursor(0)
  local here = { cursor[1], cursor[2] } -- 1-based line, 0-based col
  local positions = {}
  for _, diagnostic in ipairs(vim.diagnostic.get(0)) do
    table.insert(positions, { diagnostic.lnum + 1, diagnostic.col })
  end
  local ok, coc_list = pcall(vim.fn.CocAction, "diagnosticList")
  if ok and type(coc_list) == "table" then
    local file = vim.api.nvim_buf_get_name(0)
    for _, item in ipairs(coc_list) do
      if item.file == file then
        table.insert(positions, { item.lnum, item.col - 1 })
      end
    end
  end
  if #positions == 0 then
    return
  end
  local function before(a, b)
    return a[1] < b[1] or (a[1] == b[1] and a[2] < b[2])
  end
  table.sort(positions, before)
  local target
  if forward then
    for _, pos in ipairs(positions) do
      if before(here, pos) then
        target = pos
        break
      end
    end
    target = target or positions[1]
  else
    for i = #positions, 1, -1 do
      if before(positions[i], here) then
        target = positions[i]
        break
      end
    end
    target = target or positions[#positions]
  end
  vim.api.nvim_win_set_cursor(0, target)
end

-- run `oxlint --fix` on the file, then reload it (the reload re-lints via BufReadPost)
local function oxlint_fix(bufnr, root)
  vim.cmd("silent update")
  local file = vim.api.nvim_buf_get_name(bufnr)
  vim.system({ oxlint_cmd(root), "--fix", file }, { cwd = root, text = true }, function(result)
    vim.schedule(function()
      -- exit code 1 only means errors remain that oxlint could not fix
      if result.code > 1 then
        vim.notify("oxlint --fix failed: " .. (result.stderr or ""), vim.log.levels.ERROR)
      end
      if vim.api.nvim_buf_is_valid(bufnr) then
        vim.cmd.checktime(bufnr)
      end
    end)
  end)
end

-- Configure Lualine after the DAP status helper is available.
setup_lualine()

-- Notify - Better notifications
require("notify").setup({
  timeout = 4000,
  stages = "static", -- Don't animate notifications
})

-- Render Markdown - Enhanced markdown rendering
require("markview").setup({
  preview = { enable = false },
})

wk.add({
  { "<leader>m", "<CMD>Markview<CR>", desc = "Toggle markview preview", mode = "n" },
})

-- Spectre - Search and replace across files
require("spectre").setup({
  mappings = {
    ["toggle_line"] = {
      map = "dd",
      cmd = "<cmd>lua require('spectre').toggle_line()<CR>",
      desc = "toggle current item",
    },
    ["enter_file"] = {
      map = "<cr>",
      cmd = "<cmd>lua require('spectre.actions').select_entry()<CR>",
      desc = "goto current file",
    },
    ["run_current_replace"] = {
      map = "<leader>rc",
      cmd = "<cmd>lua require('spectre.actions').run_current_replace()<CR>",
      desc = "replace current line",
    },
    ["run_replace"] = {
      map = "<leader>R",
      cmd = "<cmd>lua require('spectre.actions').run_replace()<CR>",
      desc = "replace all",
    },
  },
})

-- Treesitter configuration
-- NOTE: Parsers should be installed manually with :TSInstall, not on every startup.
-- The new main branch uses async installation which conflicts with the FileType
-- autocommand below. Install parsers once with:
--   :TSInstall css html javascript json json5 typescript scss vue astro dockerfile tsx c lua vim vimdoc query gitcommit diff git_rebase git_config php regex bash markdown markdown_inline yaml toml

-- Treesitter-textobjects configuration
local textobjects_ok, textobjects = pcall(require, "nvim-treesitter-textobjects")
if textobjects_ok and textobjects.setup then
  textobjects.setup({
    select = {
      enable = true,
      lookahead = true,
      keymaps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
      },
    },
    move = {
      enable = true,
      set_jumps = true,
      goto_next_start = {
        ["]f"] = "@function.outer",
      },
      goto_previous_start = {
        ["[f"] = "@function.outer",
      },
    },
  })
end

-- Enable treesitter highlighting on FileType (optimized)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "*" },
  callback = function(args)
    local ft = vim.bo[args.buf].filetype
    local lang = vim.treesitter.language.get_lang(ft)

    -- Skip if no language mapping exists
    if not lang then
      return
    end

    -- Temporary: skip Lua to avoid query errors
    if ft == "lua" then
      return
    end

    -- Only enable if parser is already available (no auto-install)
    if vim.treesitter.language.add(lang) then
      -- Don't enable for very large files
      local max_filesize = 100 * 1024
      local ok_stat, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
      if ok_stat and stats and stats.size > max_filesize then
        return
      end

      -- Start treesitter highlighting
      pcall(vim.treesitter.start, args.buf)

      -- Enable folding
      vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
      vim.wo.foldmethod = "expr"
    end
  end,
})

-- ----------------------------------------------------------------------------
-- File manager
-- ----------------------------------------------------------------------------

-- Yazi file manager configuration
-- needed for open_for_directories, stops netrw from handling directories
vim.g.loaded_netrwPlugin = 1

require("yazi").setup({
  floating_window_scaling_factor = { width = 0.5, height = 0.8 },
  yazi_floating_window_winblend = 0,
  yazi_floating_window_border = "rounded",
  open_for_directories = true,
  open_multiple_tabs = false,
  highlight_hovered_buffers_in_same_directory = false,
  highlight_groups = {
    -- no option to disable this one, so make it look like a normal buffer
    hovered_buffer = { link = "Normal" },
  },
  integrations = {
    grep_in_directory = "fzf-lua",
    grep_in_selected_files = "fzf-lua",
  },
})

wk.add({
  { "_", "<cmd>Yazi<CR>", desc = "Open file manager", mode = "n" },
})

-- legacy plugin configurations
-- ============================================================================

-- vim-textobj-entire configuration
vim.g.textobj_entire_no_default_key_mappings = 1

-- vim-closetag configuration
vim.g.closetag_filenames = "*.html,*.js,*.jsx"
vim.g.closetag_close_shortcut = ""

-- ag/grep configuration
if vim.fn.executable("ag") == 1 then
  vim.opt.grepprg = "ag --nogroup --nocolor"
  vim.g.ackprg = "ag --smart-case --nogroup --nocolor --column"
end

-- emmet-vim configuration
vim.g.emmet_install_only_plug = 1

-- key mappings
-- ============================================================================

-- Common command typo fixes
vim.cmd([[
cnoreabbrev W! w!
cnoreabbrev Q! q!
cnoreabbrev Qall! qall!
cnoreabbrev Wq wq
cnoreabbrev Wa wa
cnoreabbrev wQ wq
cnoreabbrev WQ wq
cnoreabbrev W w
cnoreabbrev Qa q
cnoreabbrev Qall qall
]])

-- File operations
wk.add({
  { "<leader>w", ":silent wa<CR>", desc = "Save all files", mode = "n" },
  { "gv", ":vertical wincmd f<CR>", desc = "Open file under cursor in vsplit", mode = "n" },
})

-- Movement improvements
wk.add({
  { "k", "gk", desc = "Move up by display line", mode = { "n", "v" } },
  { "j", "gj", desc = "Move down by display line", mode = { "n", "v" } },
})

-- Editing enhancements
wk.add({
  { "dD", "S<Esc>", desc = "Delete line content", mode = "n" },
  { "Y", "y$", desc = "Yank to end of line", mode = "n" },
  { "g=", "gg=G``", desc = "Format entire file", mode = "n" },
  { "y", "y`]", desc = "Yank and keep cursor at end", mode = "v" },
  { "p", "p`]", desc = "Paste and keep cursor at end", mode = { "n", "v" } },
})

-- zoom and focus modes
wk.add({
  { "<leader>z", snacks.zen.zoom, desc = "Zoom current buffer" },
  {
    "<leader>Z",
    function()
      snacks.zen()
    end,
    desc = "Toggle zen mode",
  },
})

-- Buffer navigation
wk.add({
  {
    "Q",
    function()
      snacks.bufdelete()
    end,
    desc = "Close buffer (keep window)",
    mode = "n",
    silent = true,
  },
})

-- Tab operations
wk.add({
  { "th", ":tabprev<CR>", desc = "Previous tab", mode = "n", noremap = true, silent = true },
  { "tl", ":tabnext<CR>", desc = "Next tab", mode = "n", noremap = true, silent = true },
  { "tn", ":tabnew<CR>", desc = "New tab", mode = "n", noremap = true, silent = true },
  { "td", ":tabclose<CR>", desc = "Close tab", mode = "n", noremap = true, silent = true },
  { "to", ":tabnew | ", desc = "New tab (prompt command)", mode = "n", noremap = true },
  { "tr", ":Tabby rename_tab ", desc = "Rename tab", mode = "n", noremap = true },
})

-- Window operations
wk.add({
  { "<leader>x", ":split<CR>", desc = "Horizontal split", mode = "n" },
  { "<leader>v", ":vsplit<CR>", desc = "Vertical split", mode = "n" },
})

-- WinShift - swap current window with a picked one
require("winshift").setup({
  -- lualine's refresh timer overwrites the picker letters, so pause it while picking
  window_picker = function()
    local lualine = require("lualine")
    lualine.hide({ place = { "statusline" } })
    local ok, winid = pcall(require("winshift.lib").pick_window, {
      filter_rules = { cur_win = true, floats = true },
    })
    lualine.hide({ place = { "statusline" }, unhide = true })
    return ok and winid or nil
  end,
})
wk.add({
  { "<leader>X", "<cmd>WinShift swap<CR>", desc = "Swap window with picked window", mode = "n" },
})

-- Search and replace
wk.add({
  { "<leader>k", ":noh<CR>", desc = "Clear search highlight", mode = "n" },
})

-- Utility functions
wk.add({
  { "<F6>", ":setlocal spell!<CR>", desc = "Toggle spell checking", mode = "n" },
  { "<CR>", "o<Esc>", desc = "Insert line below", mode = "n" },
})

-- Visual mode improvements
wk.add({
  { "<", "<gv", desc = "Indent left and keep selection", mode = "v" },
  { ">", ">gv", desc = "Indent right and keep selection", mode = "v" },
})

-- FZF mappings
wk.add({
  { "<C-p>", "<cmd>FzfLua git_files<cr>", desc = "FZF git files", mode = "n", noremap = true },
  { "<C-]>", "<cmd>FzfLua files<cr>", desc = "FZF files", mode = "n", noremap = true },
  { "<C-o>", "<cmd>FzfLua jumps<cr>", desc = "FZF jumps", mode = "n", noremap = true },
  { "<leader>l", "<cmd>FzfLua blines<cr>", desc = "FZF buffer lines", mode = "n", noremap = true },
  { "<Tab>", "<cmd>FzfLua buffers<cr>", desc = "FZF buffers", mode = "n", noremap = true },
  {
    "<BS>",
    "<cmd>FzfLua command_history<cr>",
    desc = "FZF command history",
    mode = "n",
    noremap = true,
    silent = true,
  },
})

-- Substitute plugin mappings
wk.add({
  { "s", require("substitute").operator, desc = "Substitute operator", mode = "n", noremap = true },
  { "ss", require("substitute").line, desc = "Substitute line", mode = "n", noremap = true },
  { "s", require("substitute").visual, desc = "Substitute selection", mode = "x", noremap = true },
  { "sx", require("substitute.exchange").operator, desc = "Exchange operator", mode = "n", noremap = true },
  { "sxx", require("substitute.exchange").line, desc = "Exchange line", mode = "n", noremap = true },
  { "X", require("substitute.exchange").visual, desc = "Exchange selection", mode = "x", noremap = true },
  { "sxc", require("substitute.exchange").cancel, desc = "Cancel exchange", mode = "n", noremap = true },
})

-- Session management
wk.add({
  {
    "<leader>qs",
    function()
      require("persistence").load()
    end,
    desc = "Restore session",
    mode = "n",
    noremap = true,
  },
  {
    "<leader>qS",
    function()
      require("persistence").select()
    end,
    desc = "Select session",
    mode = "n",
  },
})

-- Formatting (bypassing which-key for instant execution)
vim.keymap.set("n", "<leader>p", ":RunFormat<CR>", { desc = "Format buffer", silent = true })

-- Time machine
wk.add({
  { "<leader>u", ":TimeMachineToggle<CR>", desc = "Toggle time machine", mode = "n" },
})

-- Text objects (vim-textobj-entire)
wk.add({
  { "aE", "<Plug>(textobj-entire-a)", desc = "Around entire buffer", mode = { "x", "o" } },
  { "iE", "<Plug>(textobj-entire-i)", desc = "Inside entire buffer", mode = { "x", "o" } },
})

-- vim-cutlass configuration (separate cut and delete)
wk.add({
  { "m", "d", desc = "Cut (delete to register)", mode = { "n", "x" } },
  { "mm", "dd", desc = "Cut line", mode = "n" },
})

-- Buffer management
wk.add({
  { "<leader>B", snacks.bufdelete.other, desc = "Close other buffers", mode = "n" },
})

-- Git operations
wk.add({
  { "<C-g>", ":GV!<CR>", desc = "Git commit browser", mode = "n" },
})

-- Web development
wk.add({
  { "hh", "<Plug>(emmet-expand-abbr)", desc = "Emmet expand abbreviation", mode = "i" },
})

-- Search and replace across files (bypassing which-key for instant execution)
vim.keymap.set("n", "<leader>s", '<cmd>lua require("spectre").open()<CR>', { desc = "Open Spectre" })
wk.add({
  {
    "<leader>c",
    '<cmd>lua require("spectre").open_visual({select_word=true})<CR>',
    desc = "Search current word",
    mode = "n",
  },
})

-- coc configuration
-- ============================================================================

-- CoC key mappings for LSP functionality
wk.add({
  { "<leader>dr", "<Plug>(coc-references)", desc = "LSP references", mode = "n", silent = true },
  { "<leader>dR", "<Plug>(coc-refactor)", desc = "LSP refactor", mode = "n", silent = true },
  { "<leader>dd", "<Plug>(coc-definition)", desc = "LSP definition", mode = "n", silent = true },
  {
    "<leader>dv",
    ':call CocAction("jumpDefinition", "vsplit")<CR>',
    desc = "LSP definition (vsplit)",
    mode = "n",
    silent = true,
  },
  { "<leader>di", "<Plug>(coc-implementation)", desc = "LSP implementation", mode = "n", silent = true },
  { "<leader>dn", "<Plug>(coc-rename)", desc = "LSP rename", mode = "n", silent = true },
  {
    "]e",
    function()
      jump_diagnostic(true)
    end,
    desc = "Next diagnostic",
    mode = "n",
    silent = true,
  },
  {
    "[e",
    function()
      jump_diagnostic(false)
    end,
    desc = "Previous diagnostic",
    mode = "n",
    silent = true,
  },
  { "<leader>e", ":CocDiagnostics<CR>", desc = "Diagnostics list", mode = "n", silent = true },
  { "<leader>r", ":CocRestart<CR>", desc = "Restart CoC", mode = "n", silent = true },
})

-- CoC completion with Enter key (integrates with mini.pairs)
wk.add({
  {
    "<CR>",
    function()
      -- Check if CoC menu is visible and has a selected item
      if vim.fn["coc#pum#visible"]() == 1 then
        local info = vim.fn["coc#pum#info"]()
        if info.index >= 0 then
          -- Item is selected, confirm it
          return vim.fn["coc#pum#confirm"]()
        end
        -- Menu visible but nothing selected, close it
        vim.fn["coc#pum#cancel"]()
      end
      -- Use mini.pairs CR handler (handles indentation inside pairs)
      return require("mini.pairs").cr()
    end,
    desc = "Confirm completion or newline",
    mode = "i",
    expr = true,
    replace_keycodes = true,
  },
})

-- Documentation popup
local function show_documentation()
  if vim.bo.filetype == "vim" then
    vim.cmd("help " .. vim.fn.expand("<cword>"))
  else
    vim.fn.CocActionAsync("doHover")
  end
end
wk.add({
  { "K", show_documentation, desc = "Show documentation", mode = "n", silent = true },
})

-- Combined lint fix function - runs appropriate linter based on file type
local function fix_lint_errors()
  local filetype = vim.bo.filetype
  if
    filetype == "javascript"
    or filetype == "javascriptreact"
    or filetype == "typescript"
    or filetype == "typescriptreact"
    or filetype == "vue"
  then
    local root = oxlint_root(0)
    if root then
      oxlint_fix(vim.api.nvim_get_current_buf(), root)
    else
      vim.cmd("CocCommand eslint.executeAutofix")
    end
  elseif filetype == "css" or filetype == "scss" or filetype == "sass" or filetype == "less" then
    vim.cmd("CocCommand stylelintplus.applyAutoFixes")
  else
    print("No autofix available for filetype: " .. filetype .. ". Use <leader>p for formatting.")
  end
end

-- Which-key registrations for organized help
wk.add({
  { "<leader>f", fix_lint_errors, desc = "Fix lint errors" },
})

-- autocommands
-- ============================================================================

-- Fix Enter key behavior in command window
vim.api.nvim_create_autocmd("CmdwinEnter", {
  pattern = "*",
  callback = function()
    wk.add({
      { "<CR>", "<CR>", desc = "Command window enter", mode = "n", noremap = true, buffer = true },
    })
  end,
})
vim.api.nvim_create_autocmd("CmdwinLeave", {
  pattern = "*",
  callback = function()
    wk.add({
      { "<CR>", "o<Esc>", desc = "Insert line below", mode = "n", noremap = true, buffer = true },
    })
  end,
})

-- Help window configuration
vim.api.nvim_create_augroup("vimrc_help", { clear = true })
vim.api.nvim_create_autocmd("BufEnter", {
  group = "vimrc_help",
  pattern = "*.txt",
  callback = function()
    if vim.bo.buftype == "help" then
      vim.cmd("wincmd L") -- Move help to right side
      vim.opt_local.relativenumber = true -- Show relative numbers in help
    end
  end,
})

-- Cursor line management - hide in inactive windows
vim.api.nvim_create_augroup("CrossHair", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
  group = "CrossHair",
  pattern = "*",
  callback = function()
    vim.opt_local.cursorline = true
  end,
})
vim.api.nvim_create_autocmd("WinLeave", {
  group = "CrossHair",
  pattern = "*",
  callback = function()
    vim.opt_local.cursorline = false
  end,
})

-- File type specific configurations
vim.api.nvim_create_augroup("file_types", { clear = true })

-- JavaScript variants
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = "file_types",
  pattern = { "*.snap", "*.es6" },
  callback = function()
    vim.bo.filetype = "javascript.jsx"
  end,
})

-- Configuration files as JSON5
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = "file_types",
  pattern = { "*stylelintrc", "*eslintrc", "*babelrc", "*parcelrc", "tsconfig.json" },
  callback = function()
    vim.bo.filetype = "json5"
  end,
})

-- Markdown specific settings
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = "file_types",
  pattern = "*.md",
  callback = function()
    vim.opt_local.wrap = true -- Enable line wrapping
    vim.opt_local.linebreak = true -- Break at word boundaries
    vim.opt_local.spell = true -- Enable spell checking
    vim.bo.filetype = "markdown"
  end,
})

-- PHP
vim.api.nvim_create_autocmd("FileType", {
  group = "file_types",
  pattern = "php",
  callback = function()
    vim.opt_local.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- Git commit message settings
vim.api.nvim_create_autocmd("FileType", {
  group = "file_types",
  pattern = "gitcommit",
  callback = function()
    vim.opt_local.textwidth = 72 -- Wrap at 72 characters
    vim.opt_local.spell = true -- Enable spell checking
  end,
})

-- JSON: treesitter conceals quotes, and markview leaks conceallevel=3 to the window
vim.api.nvim_create_autocmd("FileType", {
  group = "file_types",
  pattern = { "json", "jsonc", "json5" },
  callback = function()
    vim.opt_local.conceallevel = 0
  end,
})

-- CSS family language settings
vim.api.nvim_create_autocmd("FileType", {
  group = "file_types",
  pattern = { "css", "scss", "sass" },
  callback = function()
    vim.opt_local.iskeyword:append("-") -- Treat hyphens as part of words
  end,
})

-- Performance optimizations
vim.api.nvim_create_augroup("checktime", { clear = true })
vim.api.nvim_create_autocmd("CursorHold", {
  group = "checktime",
  pattern = "*",
  command = "silent! checktime", -- Check for file changes periodically
})

-- Highlight the symbol under the cursor and its references when supported by CoC.
vim.api.nvim_create_augroup("CocDocumentHighlight", { clear = true })
vim.api.nvim_create_autocmd("CursorHold", {
  group = "CocDocumentHighlight",
  pattern = "*",
  callback = function()
    if vim.fn.exists("*CocActionAsync") == 1 then
      vim.fn.CocActionAsync("highlight")
    end
  end,
})

-- Auto-resize splits when terminal is resized
vim.api.nvim_create_augroup("auto_resize", { clear = true })
vim.api.nvim_create_autocmd("VimResized", {
  group = "auto_resize",
  pattern = "*",
  command = "wincmd =", -- Equalize window sizes
})

-- Plugin-specific highlights should apply at startup as well as after a theme toggle.
local function apply_plugin_highlights()
  -- no italics anywhere, including groups set by plugins
  for name, hl in pairs(vim.api.nvim_get_hl(0, {})) do
    if hl.italic then
      hl.italic = nil
      vim.api.nvim_set_hl(0, name, hl)
    end
  end
  local theme = kanso_theme()
  -- match the editor so the filled border cells don't read as a second outline
  local coc_float_bg = theme.ui.bg
  local coc_float_fg = theme.ui.fg
  vim.api.nvim_set_hl(0, "CocCodeLens", { link = "Comment" })
  vim.api.nvim_set_hl(0, "CocFloating", { fg = coc_float_fg, bg = coc_float_bg })
  vim.api.nvim_set_hl(0, "CocFloatBorder", {
    fg = theme.ui.fg_dim,
    bg = coc_float_bg,
  })
  -- diagnostic popups show the message in plain text, the sign already carries the severity
  for _, group in ipairs({
    "CocErrorFloat",
    "CocWarningFloat",
    "CocInfoFloat",
    "CocHintFloat",
    "DiagnosticFloatingError",
    "DiagnosticFloatingWarn",
    "DiagnosticFloatingInfo",
    "DiagnosticFloatingHint",
  }) do
    vim.api.nvim_set_hl(0, group, { fg = coc_float_fg, bg = coc_float_bg })
  end
  vim.api.nvim_set_hl(0, "CocInlayHintType", { link = "Comment" })
  vim.api.nvim_set_hl(0, "CocMenuSel", { link = "PmenuSel" })
  vim.api.nvim_set_hl(0, "CocPumDetail", { link = "Comment" })
  vim.api.nvim_set_hl(0, "CocPumMenu", { link = "Special" })
  vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = theme.diag.error })
  vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = theme.diag.error })
end

apply_plugin_highlights()
-- plugins such as coc define italic groups after init.lua runs
vim.api.nvim_create_autocmd("VimEnter", { callback = apply_plugin_highlights })
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  callback = function()
    apply_plugin_highlights()
    if setup_lualine then
      setup_lualine()
    end
  end,
})
