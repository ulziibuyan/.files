-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	  -- hl.exec_cmd("swaybg -i ~/.config/hypr/background-image -m tile")
	  hl.exec_cmd("elogind-inhibit --what='handle-power-key' --who='Hyprland' --why='Re-bind Button' sleep infinity")
	  hl.exec_cmd("eww open --screen 0 ebar-mini")
end)

-- Set programs that you use
return {
    terminal    = "alacritty",
    editor      = "emacs",
    fileManager = "dolphin",
    menu        = "hyprlauncher",
    onscreen_kb = "wvkbd-mobintl -H 360 -L 264 --fn 'Forma DJR Mono Medium 15'",
}
