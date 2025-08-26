-- default config
local fork = "Haeleon"
local channel = "main"

if fs.exists("/epoch/config.json") then
  local config = textutils.unserializeJSON(fs.open("/epoch/config.json", "r").readAll())
  if config.fork then
    fork = config.fork
  end
  if config.channel then
    channel = config.channel
  end
end

fs.open("/epoch/config.json", "w").write(textutils.serializeJSON({ fork, channel }))

local apiURL = "https://api.github.com/repos/" .. fork .. "/Epoch/commits/" .. channel

local data = textutils.unserializeJSON(http.get(apiURL).readAll()).commit.tree.sha
local versionfile = fs.open("/epoch/sha.txt", "r").readAll()

if versionfile ~= data then
  shell.run("wget run https://epoch.madefor.cc")
end
