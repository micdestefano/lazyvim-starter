-- Workaround: load the vim and vimdoc parsers from nvim-treesitter
-- before LazyVim starts, so they match the installed highlight queries.
-- Remove once :echo "ok" and :help work without this block.
for _, lang in ipairs({ "vim", "vimdoc" }) do
    local path = vim.fn.stdpath("data") .. "/site/parser/" .. lang .. ".so"
    vim.treesitter.language.add(lang, { path = path })
end
-- End of Workaround

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
