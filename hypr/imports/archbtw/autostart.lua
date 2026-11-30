hl.on("hyprland.start", function ()
  	hl.exec_cmd(Terminal, { workspace = '4' })
	hl.exec_cmd("cider")
end)
