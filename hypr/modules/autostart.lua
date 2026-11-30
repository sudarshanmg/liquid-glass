-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	--   hl.exec_cmd(terminal)
	--   hl.exec_cmd("nm-applet")
	hl.exec_cmd("qs -p " .. os.getenv("HOME") .. "/.config/quickshell/shell.qml")
	hl.exec_cmd("awww-daemon")
	-- Idle: dims, locks (via quickshell/scripts/lock.sh) and turns screens off.
	hl.exec_cmd("hypridle")
	-- SDDM logs in automatically, so lock straight away: boot lands on the
	-- lock screen. (lock.sh falls back to hyprlock if Quickshell fails.)
	hl.exec_cmd(os.getenv("HOME") .. "/.config/quickshell/scripts/lock.sh")
end)
