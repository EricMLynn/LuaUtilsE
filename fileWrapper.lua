
local fileWrapper = {}

function fileWrapper.getFileAsTable(path)
  configFile, fileOpenErr = io.open(path, "r")
  if(configFile == nil) then
    print("either the input file doesn't exist, or you don't haver permission to open it!")
    print(fileOpenErr)
    os.exit(1)
  end
  local inputLines = {}
  for line in configFile:lines() do
    table.insert(inputLines, line)
  end
  configFile:close()
  return inputLines
end

function fileWrapper.writeTableToFile(path, tableToWrite)
    local configFile, fileOpenErr = io.open(path, "w")
  if(configFile == nil) then
    print("either the input file doesn't exist, or you don't haver permission to write to it!")
    print(fileOpenErr)
    os.exit(1)
  end
  for _, line in ipairs(tableToWrite) do
    configFile:write(line, "\n")
  end

  configFile:close()

end

return fileWrapper
