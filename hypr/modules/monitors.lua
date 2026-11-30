------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/

-- Catch-all for any output with no named rule below — i.e. a monitor plugged
-- in that has never been arranged. `auto-left` lands it off the left edge of
-- what's already there, top-aligned at y=0, so it sits a little up and to the
-- left of the built-in panel (which keeps its own y offset). Arranging that
-- monitor in the control center writes it an explicit block, which wins from
-- then on.
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto-left",
	scale = "auto",
})

hl.monitor({
	output = "eDP-1",
	mode = "1920x1080@60.05Hz",
	position = "1920x108",
	scale = "1.25",
	transform = 0,
})

hl.monitor({
	output = "DP-1",
	mode = "1920x1080@60.00Hz",
	position = "0x0",
	scale = "1.00",
	transform = 0,
})


--- Workspaces 1-5 on the external display ---
hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true })

--- Workspaces 6-10 on the built-in panel ---
hl.workspace_rule({ workspace = "6", monitor = "eDP-1", persistent = true })
hl.workspace_rule({ workspace = "7", monitor = "eDP-1", persistent = true })
hl.workspace_rule({ workspace = "8", monitor = "eDP-1", persistent = true })
hl.workspace_rule({ workspace = "9", monitor = "eDP-1", persistent = true })
hl.workspace_rule({ workspace = "10", monitor = "eDP-1", persistent = true })
