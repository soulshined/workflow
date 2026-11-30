for i = 1, 3 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "DP-5",
	})
end

for i = 4, 7 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "DP-6",
		default = (i == 4),
	})
end

for i = 8, 10 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = "DP-4",
	})
end

hl.workspace_rule({
    workspace = "name:scratch",
    monitor = "DP-6",
})

hl.workspace_rule({
    workspace = "name:magic",
    monitor = "DP-6",
})

hl.window_rule({
	name = 'special:steam',
	workspace = '7 silent',
})

