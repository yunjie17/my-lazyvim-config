-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
vim.api.nvim_create_autocmd("FileType", {
  pattern = "sql",
  callback = function()
    -- Elimina el bloqueo del plugin de SQL para liberar las flechas
    pcall(vim.keymap.del, "i", "<Left>", { buffer = true })
    pcall(vim.keymap.del, "i", "<Right>", { buffer = true })

    -- Fuerza explícitamente el movimiento carácter por carácter en modo inserción
    vim.keymap.set("i", "<Left>", "<Left>", { buffer = true, desc = "Mover cursor a la izquierda" })
    vim.keymap.set("i", "<Right>", "<Right>", { buffer = true, desc = "Mover cursor a la derecha" })
  end,
})
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
