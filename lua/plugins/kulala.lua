return {
  "mistweaverco/kulala.nvim",
  config = function()
    require("kulala").setup({
      -- Usar visualização de árvore para as respostas
      display_mode = "split",
      default_view = "body",
      -- Atalhos específicos dentro do buffer do kulala
      keys = {
        ["<leader>rt"] = { "run_current", desc = "Executar requisição atual" },
        ["<leader>ra"] = { "run_all", desc = "Executar todas as requisições" },
        ["<leader>rs"] = { "set_env", desc = "Selecionar ambiente" },
        ["[r"] = { "jump_prev", desc = "Ir para requisição anterior" },
        ["]r"] = { "jump_next", desc = "Ir para próxima requisição" },
      },
    })

    -- Atalhos globais para arquivos .http e .rest
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "http", "rest" },
      callback = function()
        local opts = { noremap = true, silent = true, buffer = true }
        vim.keymap.set("n", "<C-j>", function() require("kulala").run() end, opts)
        vim.keymap.set("n", "<leader>rt", function() require("kulala").run() end, opts)
        vim.keymap.set("n", "<leader>ra", function() require("kulala").run_all() end, opts)
        vim.keymap.set("n", "<leader>rs", function() require("kulala").set_env() end, opts)
        vim.keymap.set("n", "[r", function() require("kulala").jump_prev() end, opts)
        vim.keymap.set("n", "]r", function() require("kulala").jump_next() end, opts)
        vim.keymap.set("n", "<leader>rp", function() require("kulala").copy() end, { desc = "Copiar como CURL", buffer = true })
      end,
    })
  end,
}
