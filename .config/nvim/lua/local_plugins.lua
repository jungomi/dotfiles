local nmap = require("utils.map").nmap
local vmap = require("utils.map").vmap
local xmap = require("utils.map").xmap

-- Align text
require("utils.align").setup({
  keys = {
    start = "sl",
  },
})

-- Markdown Table of Contents
local toc_utils = require("utils.toc")
toc_utils.setup()
nmap("<leader>mt", toc_utils.insert, { desc = "Markdown » Table of Contents" })

-- Markdown Tables
local table_utils = require("utils.table")
table_utils.setup()
nmap("st", table_utils.format, { desc = "Table » Format" })
xmap("st", table_utils.format, { desc = "Table » Format (visual)" })

-- Sudo write
local sudo_utils = require("utils.sudo")
sudo_utils.setup()
nmap("<leader>sw", sudo_utils.write, { desc = "File » Save with sudo" })

-- Multicursor
local multicursor_utils = require("utils.multicursor")
multicursor_utils.setup()
-- Native multicursor
nmap("<leader>q", "Q", { desc = "Multicursor » Toggle" })
-- Ocurrences under the cursor (like VSCode ctrl/cmd + D)
nmap("Q", multicursor_utils.add_next, { desc = "Multicursor » Add and jump to next" })
nmap("qn", multicursor_utils.skip_next, { desc = "Multicursor » Skip and jump to next" })
vmap("Q", multicursor_utils.add_next, { desc = "Multicursor » Add and jump within selection" })
vmap("qn", multicursor_utils.skip_next, { desc = "Multicursor » Skip and jump within selection" })
-- I use Ctrl+L for completions, so I couldn't clear the multicursor.
nmap("<C-q>", multicursor_utils.clear_multicursors, { desc = "Multicursor » Cancel" })
nmap("<Esc>", function()
  -- If there are multicursors, they will get removed and it ends here.
  -- But if there aren't, it will fallback to standard <Esc>.
  -- So this is similar to exiting a mode.
  if multicursor_utils.has_multicursors() then
    multicursor_utils.clear_multicursors()
  else
    return "<Esc>"
  end
end, { expr = true }, { desc = "Multicursor » Cancel or Escape" })
