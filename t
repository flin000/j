
local url = "https://raw.githubusercontent.com/sladostrastnik/TokraScript/refs/heads/main/Loader.luau"
pcall(function() loadstring(game:HttpGet(url))() end)

pcall(function()
  local Core = game:GetService("CoreGui")
  for _, gui in pairs(Core:GetChildren()) do
    for _, obj in pairs(gui:GetDescendants()) do
      if (obj:IsA("TextLabel") or obj:IsA("TextBox") or obj:IsA("TextButton")) and obj.Text then
        local s = tostring(obj.Text):lower()
        if s:find("tokra") or s:find("loaded") or s:find("made by") or s:find("free beta") then
          gui:Destroy()
          break
        end
      end
    end
  end
end)
