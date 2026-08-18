--[[ 
have fun 
]] 

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))() 

local Window = Rayfield:CreateWindow({ 
Name = "100 waves later", 
LoadingTitle = "sub 2 yua pls", 
LoadingSubtitle = "idk", 
}) 

local Tab = Window:CreateTab("main", 4483362458) 

-- auto kill zombies 
local autoKill = false 

Tab:CreateToggle({ 
Name = "auto kill zombies", 
CurrentValue = false, 
Callback = function(state) 
autoKill = state 
if state then 
print("auto kill on") 
task.spawn(function() 
local explosion = game:GetService("ReplicatedStorage") 
.Packages._Index["sleitnick_knit@1.6.0"].knit.Services.ExplosionService.RF.GenerateExplosion 

while autoKill do 
for _, z in pairs(workspace.Zombies:GetChildren()) do 
local root = z:FindFirstChild("HumanoidRootPart") 
if root then 
pcall(function() 
explosion:InvokeServer(root.Position, math.huge, 2, "EXPLOSIVE CROSSBOW") 
end) 
end 
end 
task.wait(0.1) 
end 
end) 
else 
print("auto kill off") 
end 
end, 
}) 

-- infinite scrap 
local infScrap = false 
local scrapAmount = 3212463636 

Tab:CreateToggle({ 
Name = "infinite scrap", 
CurrentValue = false, 
Callback = function(state) 
infScrap = state 
if state then 
print("infinite scrap on") 
else 
print("infinite scrap off") 
end 
end, 
}) 

Tab:CreateInput({ 
Name = "scrap amount", 
PlaceholderText = "3212463636", 
RemoveTextAfterFocusLost = false, 
Callback = function(text) 
local num = tonumber(text) 
if num then 
scrapAmount = num 
print("scrap amount set to " .. num) 
end 
end, 
}) 

-- auto collect scrap 
task.spawn(function() 
local collect = game:GetService("ReplicatedStorage") 
.Packages._Index["sleitnick_knit@1.6.0"].knit.Services.PickupManager.RE.Collect 

workspace.DescendantAdded:Connect(function(obj) 
if not infScrap then return end 
local id = obj:GetAttribute("Id") 
if id then 
pcall(function() 
collect:FireServer(id, "SCRAP", scrapAmount) 
end) 
end 
end) 
end) 

-- infinite revives 
local infRevive = false 

Tab:CreateToggle({ 
Name = "infinite revives", 
CurrentValue = false, 
Callback = function(state) 
infRevive = state 
if state then 
print("infinite revives on") 
else 
print("infinite revives off") 
end 
end, 
}) 

-- revive handler 
task.spawn(function() 
local raid = game:GetService("ReplicatedStorage") 
.Packages._Index["sleitnick_knit@1.6.0"].knit.Services.RaidManagementService.RE 

raid.CreateReviveBillboard.OnClientEvent:Connect(function(_, a2) 
if not infRevive then return end 
task.wait(0.1) 
pcall(function() 
raid.RevivePromptTriggeredClient:FireServer(a2) 
end) 
end) 
end) 

print("sub 2 yua")

