return {
  -- Statusline (Barra inferior)
  {
    "nvim-lualine/lualine.nvim",
    enabled = true,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "auto", -- Pega as cores do tema atual (pinnord)
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
      },
    },
  },

  -- Bufferline (Barra superior com abas/buffers)
  {
    "akinsho/bufferline.nvim",
    enabled = true,
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode = "buffers",
        separator_style = "slant",
      },
    },
  },
}
