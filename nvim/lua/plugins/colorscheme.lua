return {
  {
    "EdenEast/nightfox.nvim",
    priority = 1000,
    config = function()
      require("nightfox").setup({
        options = {
          transparent = true,
          styles = {
            comments = "italic",
            keywords = "bold",
            functions = "bold",
            types = "bold",
          },
        },

        -- Punchy VSCode-like palette
        palettes = {
          nightfox = {
            bg0 = "#000000",
            bg1 = "#000000",
            bg2 = "#000000",
            bg3 = "#000000",
            bg4 = "#000000",

            -- Core syntax (high saturation)
            red     = "#ff5f5f", -- errors, deletes
            orange  = "#ff9f1c", -- numbers, constants
            yellow  = "#ffd866", -- keywords
            green   = "#7bd88f", -- strings
            cyan    = "#5ccfe6", -- functions
            blue    = "#82aaff", -- variables
            magenta = "#c792ea", -- types, classes
          },
        },
      })

      vim.cmd.colorscheme("nightfox")

      -- Background: truly transparent
      local bg_groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "SignColumn",
        "FoldColumn",
        "VertSplit",
        "StatusLine",
        "StatusLineNC",
        "TabLineFill",
        "WinSeparator",
      }

      for _, group in ipairs(bg_groups) do
        vim.api.nvim_set_hl(0, group, { bg = "NONE" })
      end

      -- Extra syntax punch (TreeSitter + Vim groups)
      local hl = vim.api.nvim_set_hl

      hl(0, "Comment",        { fg = "#5c6370", italic = true })
      hl(0, "String",         { fg = "#7bd88f" })
      hl(0, "Function",       { fg = "#5ccfe6", bold = true })
      hl(0, "Keyword",        { fg = "#ffd866", bold = true })
      hl(0, "Type",           { fg = "#c792ea", bold = true })
      hl(0, "Number",         { fg = "#ff9f1c" })
      hl(0, "Boolean",        { fg = "#ff9f1c" })
      hl(0, "Constant",       { fg = "#ff9f1c" })
      hl(0, "Identifier",     { fg = "#82aaff" })

      -- TreeSitter-specific (this is where VSCode feel really comes from)
      hl(0, "@variable",      { fg = "#82aaff" })
      hl(0, "@function",      { fg = "#5ccfe6", bold = true })
      hl(0, "@keyword",       { fg = "#ffd866", bold = true })
      hl(0, "@type",          { fg = "#c792ea", bold = true })
      hl(0, "@string",        { fg = "#7bd88f" })
      hl(0, "@number",        { fg = "#ff9f1c" })
      hl(0, "@boolean",       { fg = "#ff9f1c" })
      hl(0, "@comment",       { fg = "#5c6370", italic = true })
    end,
  },
}
