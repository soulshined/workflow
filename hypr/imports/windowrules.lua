-- See https://wiki.hypr.land/configuring/core/rules/

hl.window_rule({
	name = 'opacity-high',
	match = {
		title = 'btop|.*YouTube.*|.*Hulu.*|.*[pP]aramount.*',
	},
	opacity = '1 override 1 override',
})

hl.window_rule({
	name = 'special:magic',
	match = {
		class = 'cider',
	},
	opacity = '1 override 1 override',
	workspace = 'special:magic silent',
})

hl.window_rule({
	name = 'special:scratch',
	match = {
		title = 'btop|scratch-terminal',
	},
	opacity = '1 override 1 override',
	workspace = 'special:scratch silent',
})

hl.window_rule({
	name = 'special:steam',
	match = {
		class = 'steam',
	},
	opacity = '1 override 1 override',
	content = 'game',
})

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

