vim.g.mapleader = " "

-- ── General ──────────────────────────────────────────────────────────────────
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex,                                  { desc = "Open NetRW" })
vim.keymap.set("v", "J",          ":m '>+1<CR>gv=gv",                          { desc = "Move selection down" })
vim.keymap.set("v", "K",          ":m '>-2<CR>gv=gv",                          { desc = "Move selection up" })
vim.keymap.set("x", "<leader>p",  [["_dP]],                                    { desc = "Paste without overwriting buffer" })
vim.keymap.set("n", "<leader>s",  ":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>", { desc = "Replace word under cursor" })

-- Disable arrow keys in normal mode
vim.keymap.set("n", "<Left>",  "<Nop>")
vim.keymap.set("n", "<Right>", "<Nop>")
vim.keymap.set("n", "<Up>",    "<Nop>")
vim.keymap.set("n", "<Down>",  "<Nop>")

local M = {}

-- ── Telescope ─────────────────────────────────────────────────────────────────
M.telescope = function()
    local b = require("telescope.builtin")
    vim.keymap.set("n", "<leader>pf", b.find_files,                            { desc = "Find files" })
    vim.keymap.set("n", "<C-p>",      b.git_files,                             { desc = "Find git files" })
    vim.keymap.set("n", "<leader>ps", function()
        b.grep_string({ search = vim.fn.input("Grep > ") })
    end,                                                                        { desc = "Grep string" })
end

-- ── Harpoon ───────────────────────────────────────────────────────────────────
M.harpoon = function()
    local h = require("harpoon")
    vim.keymap.set("n", "<leader>ha", function() h:list():append() end,        { desc = "Harpoon: add file" })
    vim.keymap.set("n", "<C-e>",      function() h.ui:toggle_quick_menu(h:list()) end, { desc = "Harpoon: menu" })
    vim.keymap.set("n", "<leader>hc", function() h:list():clear() end,         { desc = "Harpoon: clear" })
    vim.keymap.set("n", "<C-h>",      function() h:list():select(1) end,       { desc = "Harpoon: file 1" })
    vim.keymap.set("n", "<C-j>",      function() h:list():select(2) end,       { desc = "Harpoon: file 2" })
    vim.keymap.set("n", "<C-k>",      function() h:list():select(3) end,       { desc = "Harpoon: file 3" })
    vim.keymap.set("n", "<C-l>",      function() h:list():select(4) end,       { desc = "Harpoon: file 4" })
end

-- ── Undotree ──────────────────────────────────────────────────────────────────
M.undotree = function()
    vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle,                   { desc = "Toggle undotree" })
end

-- ── Fugitive ──────────────────────────────────────────────────────────────────
M.fugitive = function()
    vim.keymap.set("n", "<leader>gs", vim.cmd.Git,                             { desc = "Open Git (fugitive)" })
end

-- ── LSP (buffer-local, called from on_attach) ─────────────────────────────────
M.lsp = function(bufnr)
    local o = { buffer = bufnr, remap = false }
    vim.keymap.set("n", "gd",           vim.lsp.buf.definition,                vim.tbl_extend("force", o, { desc = "Go to definition" }))
    vim.keymap.set("n", "K",            vim.lsp.buf.hover,                     vim.tbl_extend("force", o, { desc = "Hover docs" }))
    vim.keymap.set("n", "<leader>vws",  vim.lsp.buf.workspace_symbol,          vim.tbl_extend("force", o, { desc = "Workspace symbol" }))
    vim.keymap.set("n", "<leader>vd",   vim.diagnostic.open_float,             vim.tbl_extend("force", o, { desc = "Show diagnostics" }))
    vim.keymap.set("n", "[d",           vim.diagnostic.goto_next,              vim.tbl_extend("force", o, { desc = "Next diagnostic" }))
    vim.keymap.set("n", "]d",           vim.diagnostic.goto_prev,              vim.tbl_extend("force", o, { desc = "Prev diagnostic" }))
    vim.keymap.set("n", "<leader>vca",  vim.lsp.buf.code_action,               vim.tbl_extend("force", o, { desc = "Code action" }))
    vim.keymap.set("n", "<leader>vrr",  vim.lsp.buf.references,                vim.tbl_extend("force", o, { desc = "References" }))
    vim.keymap.set("n", "<leader>vrn",  vim.lsp.buf.rename,                    vim.tbl_extend("force", o, { desc = "Rename symbol" }))
    vim.keymap.set("i", "<C-h>",        vim.lsp.buf.signature_help,            vim.tbl_extend("force", o, { desc = "Signature help" }))
end

return M
