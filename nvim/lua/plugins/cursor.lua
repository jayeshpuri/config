return {
  "sphamba/smear-cursor.nvim",
  opts = {
    cursor_color = "#ff0000",
    stiffness = 0.8,
    trailing_stiffness = 0.5,
  },
  config = function(_, opts)
    require("smear_cursor").setup(opts)

    -- Set the resting cursor to red
    vim.api.nvim_set_hl(0, "Cursor", { fg = "#ffffff", bg = "#ff0000" })
    vim.api.nvim_set_hl(0, "lCursor", { fg = "#ffffff", bg = "#ff0000" })
    vim.opt.guicursor = "n-v-c-sm:block-Cursor/lCursor,i-ci-ve:ver25-Cursor/lCursor,r-cr-o:hor20-Cursor/lCursor"
  end,
}
