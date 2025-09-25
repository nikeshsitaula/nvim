local M = {}

-- Toggle mouse reporting function
function M.toggle()
    if vim.o.mouse ~= '' then
        vim.o.mouse = ''
        vim.notify('Mouse reporting disabled 🚫', vim.log.levels.INFO)
    else
        vim.o.mouse = 'a'
        vim.notify('Mouse reporting enabled 🖱️', vim.log.levels.INFO)
    end
end

vim.keymap.set('n', '<Space>mo', M.toggle, {
    noremap = true,
    silent = true,
    desc = 'Toggle mouse reporting on/off'
})

-- Optional: disable mouse by default
-- vim.o.mouse = ''

return M
