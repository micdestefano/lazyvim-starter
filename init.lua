-- Workaround: load the vim and vimdoc parsers from nvim-treesitter
-- before LazyVim starts, so they match the installed highlight queries.
-- Remove once :echo "ok" and :help work without this block.
for _, lang in ipairs({ "vim", "vimdoc" }) do
    local path = vim.fn.stdpath("data") .. "/site/parser/" .. lang .. ".so"
    vim.treesitter.language.add(lang, { path = path })
end

vim.api.nvim_create_autocmd("VimEnter", {
    once = true,
    desc = "Promemoria del workaround Tree-sitter",
    callback = function()
        vim.schedule(function()
            vim.notify(
                "Workaround attivo: Neovim usa i parser vim e vimdoc di nvim-treesitter.",
                vim.log.levels.INFO,
                { title = "Promemoria Tree-sitter", timeout = 8000 }
            )
        end)
    end,
})
-- End of Workaround

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
