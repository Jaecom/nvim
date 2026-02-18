return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",        -- remove if you ever switch back to main (but main is deprecated)
  dependencies = { "nvim-lua/plenary.nvim" },
  lazy = false,
  config = function()
    local harpoon = require("harpoon")
    harpoon:setup()   -- REQUIRED – sets defaults; you can pass config table if needed

    -- Basic keymaps (very common defaults from Prime & community)
    vim.keymap.set("n", "<leader>a", function()
      harpoon:list():add()
    end, { desc = "Harpoon: Add current file" })

    vim.keymap.set("n", "<C-e>", function()
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end, { desc = "Harpoon: Toggle quick menu" })

    -- Quick jump to files 1–4 (adjust numbers/keys as you like)
    vim.keymap.set("n", "<C-h>", function() harpoon:list():select(1) end, { desc = "Harpoon: File 1" })
    vim.keymap.set("n", "<C-t>", function() harpoon:list():select(2) end, { desc = "Harpoon: File 2" })
    vim.keymap.set("n", "<C-n>", function() harpoon:list():select(3) end, { desc = "Harpoon: File 3" })
    vim.keymap.set("n", "<C-s>", function() harpoon:list():select(4) end, { desc = "Harpoon: File 4" })

    -- Optional: prev/next in list
    -- vim.keymap.set("n", "<C-,>", function() harpoon:list():prev() end)
    -- vim.keymap.set("n", "<C-.>", function() harpoon:list():next() end)
  end,

  -- Very nice: lazy-load only when these keys are pressed
  keys = {
    "<leader>a",
    "<C-e>",
    "<C-h>",
    "<C-t>",
    "<C-n>",
    "<C-s>",
  },
}
