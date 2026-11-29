-- SWITCH N/T/H/D NUMBERS
-- ":SwitchTool 1 2" to change all tool 1 to tool 2

local M = {}

function M.switch(n1, n2)
  -- 1. Modified regex: Added (0*) to capture zero or more leading zeros
  local pat = [[\v<([NTHD])(0*)(]] .. n1 .. [[)>]]

  -- debug
  print(string.format("[Debug] Arguments received: n1='%s', n2='%s'", n1, n2))
  print(string.format("[Debug] Generated Regex Pattern: %s", pat))

  -- The dictionary remains simple, looking up only the zero-stripped base keys
  local dict = {
    ["N" .. n1] = "N" .. n2,
    ["T" .. n1] = "T" .. n2,
    ["H" .. n1] = "H" .. n2,
    ["D" .. n1] = "D" .. n2,
  }

  -- 2. Pass individual submatches to the Lua function instead of submatch(0)
  local cmd = string.format([[%%s/%s/\=v:lua.SwitchToolDictLookup(submatch(1), submatch(2))/g]], pat)

  -- debug
  print(string.format("[Debug] Executing Vim Command: %s", cmd))

  -- 3. The function accepts the prefix and the zeros, reconstructing them with n2
  _G.SwitchToolDictLookup = function(prefix, zeros)
    local base_key = prefix .. n1
    if dict[base_key] then
      -- Returns Prefix + original zeros + n2 (e.g., "N" .. "00" .. n2)
      -- return prefix .. zeros .. n2
      return prefix .. n2
    end
    -- return prefix .. zeros .. n1
    return prefix .. n1
  end

  pcall(function()
    vim.cmd(cmd)
  end)

  _G.SwitchToolDictLookup = nil
end

function M.command(opts)
  -- Extract arguments passed to the command
  local args = opts.fargs
  if #args ~= 2 then
    vim.notify("SwitchTool requires exactly two arguments.", vim.log.levels.ERROR)
    return
  end

  M.switch(args[1], args[2])
end

function M.prompt()
  vim.ui.input({ prompt = "Switch tool from: " }, function(n1)
    n1 = n1 and vim.trim(n1) or ""
    if n1 == "" then
      return
    end
    vim.ui.input({ prompt = "Switch tool " .. n1 .. " to: " }, function(n2)
      n2 = n2 and vim.trim(n2) or ""
      if n2 == "" then
        return
      end
      M.switch(n1, n2)
    end)
  end)
end

return M
