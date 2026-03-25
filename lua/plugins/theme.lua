-- Catppuccin theme configuration
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
    flavour = "mocha",
    background = {
      light = "latte",
      dark = "mocha",
    },
    transparent_background = true,
    show_end_of_buffer = false,
    term_colors = true,
    dim_inactive = {
      enabled = false,
      shade = "dark",
      percentage = 0.15,
    },
    no_italic = false,
    no_bold = false,
    no_underline = false,
    styles = {
      comments = { "italic" },
      conditionals = { "italic" },
      loops = {},
      functions = { "bold" },
      keywords = { "italic" },
      strings = {},
      variables = {},
      numbers = {},
      booleans = { "bold" },
      properties = {},
      types = { "bold" },
    },
    color_overrides = {
      mocha = {
        base = "#0a0a14",
        mantle = "#05050a",
        crust = "#030307",
        text = "#cdd6f4",
        subtext0 = "#a6adc8",
        subtext1 = "#bac2de",
        surface0 = "#1a1a2e",
        surface1 = "#252542",
        surface2 = "#313244",
        overlay0 = "#45475a",
        overlay1 = "#585b70",
        overlay2 = "#6c7086",
        blue = "#89b4fa",
        lavender = "#b4befe",
        sapphire = "#74c7ec",
        sky = "#89dceb",
        teal = "#94e2d5",
        green = "#a6e3a1",
        yellow = "#f9e2af",
        peach = "#fab387",
        maroon = "#eba0ac",
        red = "#f38ba8",
        mauve = "#cba6f7",
        pink = "#f5c2e7",
        flamingo = "#f2cdcd",
        rosewater = "#f5e0dc",
        -- Custom purple/blue accents
        purple = "#9d7cd8",
        dark_blue = "#5d6b99",
        deep_purple = "#7264a8",
        midnight = "#1a1b3a",
        nebula = "#8b89d6",
      },
    },
    custom_highlights = function(colors)
      return {
        -- Editor
        Normal = { bg = colors.base, fg = colors.text },
        NormalFloat = { bg = colors.mantle, fg = colors.text },
        FloatBorder = { fg = colors.mauve, bg = colors.mantle },
        CursorLine = { bg = colors.surface0 },
        CursorLineNr = { fg = colors.mauve },
        LineNr = { fg = colors.overlay0 },
        
        -- Popups/Menus
        Pmenu = { bg = colors.mantle, fg = colors.text },
        PmenuSel = { bg = colors.mauve, fg = colors.mantle },
        PmenuSbar = { bg = colors.surface0 },
        PmenuThumb = { bg = colors.mauve },
        
        -- Statusline & Bufferline
        StatusLine = { bg = colors.mantle, fg = colors.text },
        StatusLineNC = { bg = colors.mantle, fg = colors.overlay0 },
        BufferLineBackground = { bg = colors.mantle, fg = colors.overlay0 },
        BufferLineBufferSelected = { bg = colors.surface0, fg = colors.text },
        BufferLineTab = { bg = colors.mantle, fg = colors.overlay0 },
        BufferLineTabSelected = { bg = colors.surface0, fg = colors.mauve },
        
        -- LSP & Diagnostics
        DiagnosticError = { fg = colors.red },
        DiagnosticWarn = { fg = colors.peach },
        DiagnosticInfo = { fg = colors.blue },
        DiagnosticHint = { fg = colors.teal },
        DiagnosticUnderlineError = { sp = colors.red, style = { "underline" } },
        DiagnosticUnderlineWarn = { sp = colors.peach, style = { "underline" } },
        DiagnosticUnderlineInfo = { sp = colors.blue, style = { "underline" } },
        DiagnosticUnderlineHint = { sp = colors.teal, style = { "underline" } },
        
        -- Treesitter & Syntax
       ["@keyword"] = { fg = colors.mauve, style = { "italic" } },
        ["@function"] = { fg = colors.blue, style = { "bold" } },
        ["@function.call"] = { fg = colors.blue },
        ["@parameter"] = { fg = colors.text },
        ["@string"] = { fg = colors.green },
        ["@comment"] = { fg = colors.overlay0, style = { "italic" } },
        ["@number"] = { fg = colors.peach },
        ["@type"] = { fg = colors.yellow, style = { "bold" } },
        ["@variable"] = { fg = colors.text },
        ["@constant"] = { fg = colors.peach },
        ["@keyword.operator"] = { fg = colors.mauve },
        ["@punctuation.bracket"] = { fg = colors.overlay2 },
        ["@punctuation.delimiter"] = { fg = colors.overlay2 },
        
        -- Indent guides
        IndentBlanklineChar = { fg = colors.surface1 },
        IndentBlanklineContextChar = { fg = colors.mauve },
        
        -- Telescope
        TelescopeBorder = { fg = colors.mauve, bg = colors.mantle },
        TelescopeNormal = { bg = colors.mantle, fg = colors.text },
        TelescopePromptBorder = { fg = colors.mauve, bg = colors.mantle },
        TelescopePromptTitle = { bg = colors.mauve, fg = colors.mantle },
        TelescopeResultsBorder = { fg = colors.mauve, bg = colors.mantle },
        TelescopePreviewBorder = { fg = colors.mauve, bg = colors.mantle },
        
        -- Which-key
        WhichKey = { fg = colors.mauve },
        WhichKeyGroup = { fg = colors.blue },
        WhichKeyDesc = { fg = colors.pink },
        WhichKeySeparator = { fg = colors.overlay0 },
        
        -- Git
        diffAdded = { fg = colors.green },
        diffRemoved = { fg = colors.red },
        diffChanged = { fg = colors.yellow },
        gitcommitHeader = { fg = colors.mauve },
        gitcommitDiscardedType = { fg = colors.red },
        gitcommitSelectedType = { fg = colors.green },
        
        -- Misc
        Title = { fg = colors.mauve, style = { "bold" } },
        Directory = { fg = colors.blue, style = { "bold" } },
      }
    end,
    integrations = {
      cmp = true,
      gitsigns = true,
      treesitter = true,
      telescope = { enabled = true },
      which_key = true,
      indent_blankline = {
        enabled = true,
        scope_color = "mauve",
        colored_indent_levels = false,
      },
      native_lsp = {
        enabled = true,
        virtual_text = {
          errors = { "italic" },
          hints = { "italic" },
          warnings = { "italic" },
          information = { "italic" },
        },
        underlines = {
          errors = { "underline" },
          hints = { "underline" },
          warnings = { "underline" },
          information = { "underline" },
        },
      },
      bufferline = true,
      mason = true,
      fzf = true,
      noice = true,
      notify = true,
      lazy = true,
      flash = true,
    },
  },
  config = function(_, opts)
    require("catppuccin").setup(opts)
    vim.cmd.colorscheme("catppuccin")
  end,
  },
}
