return {
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      lsp = {
        -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.set_formatting_params"] = true,
          ["lt.lsp.util.stylize_markdown"] = true,
        },
      },
      -- Configuração para colocar o cmdline no topo
      cmdline = {
        view = "cmdline_popup", -- usa a visão clássica porém estilizada
        format = {
          cmdline = { pattern = "^:", icon = "", lang = "vim" },
        },
      },
      views = {
        cmdline_popup = {
          position = {
            row = 2, -- Distância do topo
            col = "50%",
          },
          size = {
            width = 60,
            height = "auto",
          },
        },
      },
      presets = {
        bottom_search = false, -- se true, coloca busca na barra de baixo
        command_palette = false, -- centraliza o cmdline e outras mensagens
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = false,
      },
    },
    dependencies = {
      "MunifTanjim/nui.nvim",
      -- "rcarriga/nvim-notify", -- opcional: para notificações bonitas
    }
  }
}
