vim.pack.add({ "https://github.com/chrisgrieser/nvim-various-textobjs" })

local vt = require("various-textobjs")
vim.keymap.set({ "o", "x" }, "iS", function() vt.subword(true) end)
vim.keymap.set({ "o", "x" }, "aS", function() vt.subword(false) end)
