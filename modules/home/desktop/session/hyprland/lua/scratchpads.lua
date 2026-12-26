local SHARE = 0.8
local PREFIX = "special:scratch_"

local scratchpads = {
    term = { key = "Q", class = "scratch.term", cmd = "ghostty --class=scratch.term" },
    btop = { key = "T", class = "scratch.btop", cmd = "ghostty --class=scratch.btop -e btop" },
    yazi = { key = "E", class = "scratch.yazi", cmd = "ghostty --class=scratch.yazi -e yazi" },
    qalc = { key = "C", class = "scratch.qalc", cmd = "ghostty --class=scratch.qalc -e qalc" },
    wlctl = { key = "N", class = "scratch.wlctl", cmd = "ghostty --class=scratch.wlctl -e wlctl" },
    bluetui = {
        key = "B",
        class = "scratch.bluetui",
        cmd = "ghostty --class=scratch.bluetui -e bluetui",
    },
    waypaper = { key = "W", class = "waypaper", cmd = "waypaper" },
    spotify = { key = "S", class = "spotify", cmd = "spotify" },
    pwvucontrol = { key = "A", class = "com.saivert.pwvucontrol", cmd = "pwvucontrol" },
}

local by_workspace = {}

local function windows_for(s)
    return hl.get_windows({ class = s.class })
end

local function fit_window(w, monitor)
    if not w or not monitor or not monitor.scale or monitor.scale <= 0 then
        return
    end

    local width = math.floor(monitor.width / monitor.scale * SHARE)
    local height = math.floor(monitor.height / monitor.scale * SHARE)

    hl.dispatch(hl.dsp.window.resize({
        window = w,
        x = width,
        y = height,
        relative = false,
    }))
    hl.dispatch(hl.dsp.window.center({ window = w }))
end

local function refit_special(ws, monitor)
    local s = ws and by_workspace[ws.name]
    if not s or not monitor then
        return
    end

    hl.timer(function()
        for _, w in ipairs(windows_for(s)) do
            if w.mapped then
                fit_window(w, monitor)
            end
        end
    end, { timeout = 10, type = "oneshot" })
end

local function toggle(s)
    if #windows_for(s) > 0 then
        hl.dispatch(hl.dsp.workspace.toggle_special(s.workspace))
        return
    end

    hl.exec_cmd(s.cmd)
    hl.dispatch(hl.dsp.workspace.toggle_special(s.workspace))

    local timer
    timer = hl.timer(function()
        local w = windows_for(s)[1]
        if w then
            timer:set_enabled(false)
            hl.dispatch(hl.dsp.focus({ window = w }))
        end
    end, { timeout = 100, type = "repeat" })
end

for name, s in pairs(scratchpads) do
    s.workspace = "scratch_" .. name
    s.special = PREFIX .. name
    by_workspace[s.special] = s

    hl.bind(mod .. " + SHIFT + " .. s.key, function()
        toggle(s)
    end)

    hl.window_rule({
        match = { class = "^" .. s.class .. "$" },
        float = true,
        center = true,
        size = string.format("monitor_w*%s monitor_h*%s", SHARE, SHARE),
        stay_focused = true,
        workspace = s.special,
    })
end

hl.on("workspace.special_active", refit_special)
hl.on("workspace.move_to_monitor", refit_special)
