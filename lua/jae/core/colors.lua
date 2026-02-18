function ColorMyPencils(color)
    color = color or "rose-pine"
    
    -- Use pcall (protected call) to try loading the colorscheme
    local status, _ = pcall(vim.cmd.colorscheme, color)
    
    if status then
        -- Only apply transparency if the colorscheme actually loaded
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    end
end

ColorMyPencils()
