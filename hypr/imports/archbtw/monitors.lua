-- See https://wiki.hypr.land/Configuring/Monitors/

hl.monitor({
    output   = "DP-5",
    mode     = "preferred",
    position = "0x0",
    scale    = "auto",
    transform = 3,
})

hl.monitor({
    output   = "DP-6",
    mode     = "preferred",
    position = "1080x0",
    scale    = "auto",
})

hl.config({
    cursor = {
        default_monitor = "DP-6",
    },
})
