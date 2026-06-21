local M = {}

---@generic T, U
---@param parent T?
---@return U
function M.type(parent)
  local type = {}

  -- inherit from the parent if there is one
  if parent ~= nil then
    type = setmetatable(type, { __index = parent })
  end

  -- define that this table is a "type-definition"
  -- and it will be used for looking up methods
  type.__index = type
  return type
end

---@generic T, U
---@param class T
---@param instance U
---@return U
function M.instance_of(class, instance)
  return setmetatable(instance, class)
end

--- Merges the key-value pairs of one or more tables into a new table.
--- Later tables' keys take precedence over earlier ones.
---
--- # Example
--- ```lua
--- local base = { a = 1, b = 2 }
--- local merged = tbl.concat(base, { b = 3, c = 4 })
--- -- merged == { a = 1, b = 3, c = 4 }
--- ```
---@generic T
---@param ... T
---@return T
function M.concat(...)
  local result = {}
  for _, t in ipairs({ ... }) do
    for k, v in pairs(t) do
      result[k] = v
    end
  end
  return result
end

return M
