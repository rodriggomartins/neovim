return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  config = function()
    require("nvim-autopairs").setup({
      check_ts = true, -- habilita integração com treesitter
      ts_config = {
        lua = { "string" }, -- não adicionar pares dentro de strings Lua
        javascript = { "template_string" },
        java = false,
      },
    })

    -- Integração com nvim-cmp (se você estiver usando autocompletion)
    local cmp_autopairs = require("nvim-autopairs.completion.cmp")
    local cmp_status_ok, cmp = pcall(require, "cmp")
    if cmp_status_ok then
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
  end,
}
