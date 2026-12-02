-- vis-statusbar: controls active and inactive status bars across splits.
-- Modes: "hide" (hide inactive bars), "blank" (clear inactive bar text without shifting lines),
-- or "style" (restyle active/inactive bars, e.g. dim inactive ones).
local ui = vis.ui

local function define_style(win, id, spec)
  if ui.style_define then
    return ui:style_define(id, spec)
  end
  return win:style_define(id, spec)
end

local M = {}

M.mode = "hide" -- "hide", "blank", or "style"
M.inactive = "dim" -- style for inactive bars in "style" mode (nil to leave untouched)
M.active = nil -- optional style for the active bar in "style" mode

local STYLE = ui.style_push and ui:style_push() or 57
local focused
local hidden = setmetatable({}, { __mode = "k" })

local function current_focus()
  for w in vis:windows() do
    if w == vis.win then
      focused = w
      return focused
    end
  end
  -- Keep the last editor window while a : or / prompt has focus.
  for w in vis:windows() do
    if w == focused then
      return focused
    end
  end
  focused = nil
  return nil
end

local function restore_hidden()
  local changed = false
  for w in vis:windows() do
    if hidden[w] then
      hidden[w] = nil
      if w.options.statusbar == false then
        w.options.statusbar = true
        changed = true
      end
    end
  end
  return changed
end

-- Priority 1 so blanking runs before vis-modal and vis's default status handler.
vis.events.subscribe(vis.events.WIN_STATUS, function(win)
  local active = current_focus()
  if not active or win == active then
    return
  end
  if M.mode == "blank" or (M.mode == "hide" and win.options.statusbar == nil) then
    win:status("", "")
    return true
  end
end, 1)

vis.events.subscribe(vis.events.UI_DRAW, function()
  local active = current_focus()
  if not active then
    return
  end
  if M.mode == "hide" then
    local changed = false
    for w in vis:windows() do
      if w.options.statusbar ~= nil then
        local want = w == active
        if w.options.statusbar ~= want then
          w.options.statusbar = want
          hidden[w] = not want or nil
          changed = true
        end
      end
    end
    if changed then
      vis:redraw()
    end
    return
  end
  if restore_hidden() then
    vis:redraw()
    return
  end
  if M.mode == "style" then
    for w in vis:windows() do
      local spec
      if w == active then
        spec = M.active
      else
        spec = M.inactive
      end
      if spec and spec ~= "" and w.height > 0 and w.options.statusbar ~= false then
        define_style(w, STYLE, spec)
        for x = 0, w.width - 1 do
          w:style_pos(STYLE, x, w.height - 1)
        end
      end
    end
  end
end)

return M
