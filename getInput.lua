--my utility script for getting data from simplified yaml-like input file

local getInput = {}

function getInput.getParam(inputTable, varName)
  local paramFound = false
  local validInputFormat = true
  local inputValue = ""
  for _,line in ipairs(inputTable) do
    if string.find(line, varName, 1, true) ~= nil then
      paramFound = true
      local colonIndex = string.find(line, ":", 1, true)
      if colonIndex == nil then
        validInputFormat = false
      elseif string.sub(line, colonIndex+1) == "" then
        validInputFormat = false
      elseif string.find(string.sub(line, colonIndex+1), [[\]]) ~= nil then
        print("What did i friggin tell you about those backslashes?")
	os.exit(1)
      else
        inputValue = string.sub(line, colonIndex+1)
      end
    end
  end
  if not paramFound then
    print("param not found: " .. varName)
    return nil
  end
  if not validInputFormat then
    print("param " .. varName .. " improperly formatted.")
    os.exit(1)
  end
  return inputValue
end

return getInput
