hl.on("hyprland.start", function ()
  	hl.exec_cmd(Terminal, { workspace = '4', focus = true })
	hl.exec_cmd("cider")
end)
