-----------------------------------------------------
---- LOOK AND FEEL ----
-----------------------------------------------------
-- Matches the shell's hard-edged language: window corners track the QML
-- `shapeLG` token (4px) instead of M3's 16px "large" container radius, and
-- gaps are tightened so tiling reads as panels butted against each other
-- rather than cards floating on a desktop.
--
-- Elevation stays subtle — depth is carried by the border and the surface
-- tone, not by a heavy drop shadow.
-- Motion: M3 standard easing — Standard (0.2,0,0,1), Emphasized-decelerate
-- (0.05,0.7,0.1,1), Emphasized-accelerate (0.3,0,0.8,0.15).

local m3 = require("modules.m3colors")

hl.config({
	general = {
		-- Tight. This Lua binding only accepts a scalar here: the CSS-style
		-- string form is ignored (the value stays at its previous setting)
		-- and the table form silently resolves to 0 on all four edges, so
		-- per-edge gaps are not available without dropping to raw config.
		gaps_in = 3,
		gaps_out = 6,

		-- Hairline. At 4px rounding a 2px border read as a heavy outline
		-- rather than an edge, and the amber active colour is saturated
		-- enough to mark focus at a single pixel.
		border_size = 1,

		col = {
			-- Chosen by the active shell theme (border_active/_inactive in
			-- theme_colors.lua): chrome-edge themes use a faint hairline so the
			-- light is the only thing on the edge; others keep the accent.
			active_border = { colors = { "rgba(" .. (m3.border_active or (m3.primary .. "ee")) .. ")" } },
			inactive_border = "rgba(" .. (m3.border_inactive or (m3.surface_variant .. "aa")) .. ")",
		},

		resize_on_border = false,
		allow_tearing = false,
	},

	decoration = {
		-- Tracks Material3.shapeLG (4px). rounding_power = 2 keeps a true
		-- circular arc, matching the QML Rectangle.radius corners used by
		-- the bar and shade rather than a squircle.
		-- The theme's shapeLG, so window corners match the shell's panels.
		rounding = m3.rounding or 4,
		rounding_power = 2,

		active_opacity = 1,
		inactive_opacity = 1,

		shadow = {
			enabled = true,
			-- Shorter and tighter than before: with 3px gaps a 16px shadow
			-- spilled across the neighbouring window and muddied the seam
			-- between them.
			range = 8,
			render_power = 3,
			color = "0x59" .. m3.surface_container_lowest,
		},

		blur = {
			enabled = true,
			-- 10 x 3 passes looks nearly the same as 18 x 3 on the shell's
			-- glass at roughly half the GPU cost (measured on this Iris Xe).
			size = 10,
			passes = 3,
			vibrancy = 0.16,
		},
	},

	animations = {
		enabled = true,
	},
})

-- M3 motion easing tokens (https://m3.material.io/styles/motion/easing-and-duration)
hl.curve("m3Standard", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.curve("m3StandardAccelerate", { type = "bezier", points = { { 0.3, 0 }, { 1, 1 } } })
hl.curve("m3StandardDecelerate", { type = "bezier", points = { { 0, 0 }, { 0, 1 } } })
hl.curve("m3EmphasizedAccelerate", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("m3EmphasizedDecelerate", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

-- M3 spring approximation for emphasized container transforms
hl.curve("m3Spring", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "m3Standard" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.6, spring = "m3Spring" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, spring = "m3Spring", style = "popin 90%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.6, bezier = "m3EmphasizedAccelerate", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.8, bezier = "m3StandardDecelerate" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.5, bezier = "m3StandardAccelerate" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "m3Standard" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.8, bezier = "m3StandardDecelerate" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "m3EmphasizedDecelerate", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "m3EmphasizedAccelerate", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.8, bezier = "m3StandardDecelerate" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.4, bezier = "m3StandardAccelerate" })
-- Workspaces glide on the same spring as windows, with a short slide and a
-- fade, so switching reads as one continuous motion rather than a cut.
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.6, spring = "m3Spring", style = "slidefade 12%" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 4.6, spring = "m3Spring", style = "slidefade 12%" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4.6, spring = "m3Spring", style = "slidefade 12%" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "m3Standard" })
