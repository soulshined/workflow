hl.config({
	input = {
		repeat_rate = 75,
		repeat_delay = 250,

		follow_mouse = 1,

		sensitivity = 0,

		touchdevice = {
			enabled = false,
		},

		touchpad = {
			natural_scroll = false,
		},
	},
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
-- hl.device({
--     name        = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })
