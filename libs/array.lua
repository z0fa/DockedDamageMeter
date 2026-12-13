local __name, __exports = ...

local module = {} --- @class Array

--- comment
--- @param newValue? table | number
--- @return Array
function module.new(newValue)
  local length = 0

  local toRet = setmetatable(
    {}, {
      __index = function(_, key)
        if key == "__isArray" then
          return true
        elseif key == "__length" then
          return length
        end

        return module[key]
      end,
      __newindex = function(t, key, value)
        if key == "__length" then
          length = value
          return
        end

        rawset(t, key, value)

        if type(key) == "number" and key > length then
          length = key
        end
      end,
    }
  )

  if type(newValue) == "number" then
    length = newValue
  elseif module.isArray(newValue) then
    for i = 1, newValue.__length do
      toRet:push(newValue[i])
    end
  elseif type(newValue) == "table" then
    for i = 1, #newValue do
      toRet:push(newValue[i])
    end
  end

  return toRet
end

--- comment
--- @param ... any
--- @return Array
function module.of(...)
  local toRet = module.new()
  toRet:push(...)

  return toRet
end

--- comment
--- @param value any
--- @return boolean
function module.isArray(value)
  return type(value) == "table" and value.__isArray == true
end

--- comment
--- @param value Array | string | table
--- @param mapFn? fun(element: unknown, index: integer, array: Array)
--- @return Array
function module.from(value, mapFn)
  local toRet

  if type(value) == "string" then
    toRet = module.new()

    for i = 1, #value do
      toRet:push(value:sub(i, i))
    end
  else
    toRet = module.new(type(value) == "table" and value or nil)
  end

  if type(mapFn) == "function" then
    toRet = toRet:map(mapFn)
  end

  return toRet
end

--- comment
--- @return integer
function module:length()
  return self.__length
end

--- comment
--- @param index integer
--- @return unknown
function module:at(index)
  index = index > 0 and index or self.__length + index + 1

  return self[index]
end

--- comment
--- @param ... any
--- @return Array
function module:concat(...)
  local toRet = module.new(self)

  for i = 1, select("#", ...) do
    local arg = select(i, ...)

    if module.isArray(arg) then
      for j = 1, arg.__length do
        toRet:push(arg[j])
      end
    else
      toRet:push(arg)
    end
  end

  return toRet
end

function module:copyWithin()
end

function module:entries()
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array): boolean
--- @return boolean
function module:every(callbackFn)
  for i = 1, self.__length do
    if not callbackFn(self[i], i, self) then
      return false
    end
  end

  return true
end

function module:fill()
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array): boolean
--- @return Array
function module:filter(callbackFn)
  local toRet = module.new()

  for i = 1, self.__length do
    if callbackFn(self[i], i, self) then
      toRet:push(self[i])
    end
  end

  return toRet
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array): boolean
--- @return unknown | nil
function module:find(callbackFn)
  for i = 1, self.__length do
    if callbackFn(self[i], i, self) then
      return self[i]
    end
  end

  return nil
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array): boolean
--- @return integer
function module:findIndex(callbackFn)
  for i = 1, self.__length do
    if callbackFn(self[i], i, self) then
      return i
    end
  end

  return -1
end

function module:flat()
end

function module:flatMap()
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array)
function module:forEach(callbackFn)
  for i = 1, self.__length do
    callbackFn(self[i], i, self)
  end
end

function module:groupBy()
end

function module:groupByToMap()
end

function module:includes()
end

function module:indexOf()
end

--- comment
--- @param sep? string
--- @return string
function module:join(sep)
  sep = sep or ","

  local parts = {}

  for i = 1, self.__length do
    local v = self[i]
    parts[i] = v == nil and "" or tostring(v)
  end

  return table.concat(parts, sep)
end

--- comment
--- @return Array
function module:keys()
  local toRet = module.new()

  for i = 1, self.__length do
    toRet:push(i)
  end

  return toRet
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array): unknown
--- @return Array
function module:map(callbackFn)
  local toRet = module.new(self.__length)

  for i = 1, self.__length do
    toRet[i] = callbackFn(self[i], i, self)
  end

  return toRet
end

function module:pop()
  local length = self.__length

  if length == 0 then
    return nil
  end

  local toRet = self[length]
  self[length] = nil
  self.__length = length - 1

  return toRet
end

--- comment
--- @param ... any
function module:push(...)
  for i = 1, select("#", ...) do
    self[self.__length + 1] = (select(i, ...))
  end

  return self.__length
end

--- comment
--- @param callbackFn fun(accumulator: unknown, element: unknown, index: integer, array: Array): unknown
--- @param ... unknown initialValue
--- @return unknown
function module:reduce(callbackFn, ...)
  local len = self.__length
  local start = 1
  local toRet

  if select("#", ...) > 0 then
    toRet = ...
  elseif len == 0 then
    error("Reduce of empty array with no initial value", 2)
  else
    toRet = self[1]
    start = 2
  end

  for i = start, len do
    toRet = callbackFn(toRet, self[i], i, self)
  end

  return toRet
end

function module:reduceRight()
end

function module:reverse()
  local len = self.__length
  for i = 1, math.floor(len / 2) do
    self[i], self[len - i + 1] = self[len - i + 1], self[i]
  end

  return self
end

function module:shift()
  local length = self.__length

  if length == 0 then
    return nil
  end

  local toRet = self[1]

  for i = 1, length - 1 do
    self[i] = self[i + 1]
  end

  self[length] = nil
  self.__length = length - 1

  return toRet
end

---comment
---@param from? number
---@param to? number
---@return Array
function module:slice(from, to)
  local len = self.__length

  from = from or 1
  to = to or len + 1

  if from < 0 then
    from = len + from + 1
  end
  if to < 0 then
    to = len + to + 1
  end

  from = math.max(1, from)
  to = math.min(len + 1, to)

  local toRet = module.new()
  for i = from, to - 1 do
    toRet:push(self[i])
  end
  return toRet
end

--- comment
--- @param callbackFn fun(element: unknown, index: integer, array: Array): boolean
--- @return boolean
function module:some(callbackFn)
  for i = 1, self.__length do
    if callbackFn(self[i], i, self) then
      return true
    end
  end

  return false
end

function module:sort()
end

function module:splice()
end

function module:toLocaleString()
end

function module:toString()
end

--- comment
--- @param ... any
function module:unshift(...)
  local count = select("#", ...)

  for i = self.__length, 1, -1 do
    self[i + count] = self[i]
  end

  for i = 1, count do
    self[i] = (select(i, ...))
  end

  return self.__length
end

function module:values()
end

__exports.Array = module
