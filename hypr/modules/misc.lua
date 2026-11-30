----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
		-- If the lock screen dies, let a new locker take over the still-locked
		-- session (scripts/lock.sh falls back to hyprlock) instead of a dead screen.
		allow_session_lock_restore = true,
	},
})
