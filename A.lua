-- Raft 101 Survival Hub

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")
local humanoid = char:WaitForChild("Humanoid")

-- STATES
local AutoCollect=false
local SeaCollect=false
local AutoBoat=false
local AutoStorage=false
local Speed=false

local Bag=0
local BagMax=5

-- GUI
local gui=Instance.new("ScreenGui",game.CoreGui)

local main=Instance.new("Frame",gui)
main.Size=UDim2.new(0,280,0,320)
main.Position=UDim2.new(0,20,0,20)
main.BackgroundColor3=Color3.fromRGB(15,15,25)
main.Active=true
main.Draggable=true
Instance.new("UICorner",main)

local title=Instance.new("TextLabel",main)
title.Size=UDim2.new(1,0,0,35)
title.Text="Raft Survival Hub"
title.Font=Enum.Font.GothamBold
title.TextSize=18
title.TextColor3=Color3.fromRGB(0,200,255)
title.BackgroundTransparency=1

-- HIDE
local open=Instance.new("TextButton",gui)
open.Size=UDim2.new(0,70,0,35)
open.Position=UDim2.new(0,20,0,20)
open.Text="OPEN"
open.Visible=false
open.BackgroundColor3=Color3.fromRGB(0,150,200)

local hide=Instance.new("TextButton",main)
hide.Size=UDim2.new(0,40,0,25)
hide.Position=UDim2.new(1,-45,0,5)
hide.Text="-"

hide.MouseButton1Click:Connect(function()
main.Visible=false
open.Visible=true
end)

open.MouseButton1Click:Connect(function()
main.Visible=true
open.Visible=false
end)

-- TOGGLE
local function Toggle(name,y,callback)

local btn=Instance.new("TextButton",main)
btn.Size=UDim2.new(0,230,0,35)
btn.Position=UDim2.new(0,25,0,y)
btn.Text=name
btn.Font=Enum.Font.GothamBold
btn.TextSize=14
btn.TextColor3=Color3.new(1,1,1)
btn.BackgroundColor3=Color3.fromRGB(35,35,50)
Instance.new("UICorner",btn)

local indicator=Instance.new("Frame",btn)
indicator.Size=UDim2.new(0,14,0,14)
indicator.Position=UDim2.new(1,-20,0.5,-7)
indicator.BackgroundColor3=Color3.fromRGB(200,0,0)
Instance.new("UICorner",indicator)

local state=false

btn.MouseButton1Click:Connect(function()

state=not state

indicator.BackgroundColor3=
state and Color3.fromRGB(0,255,120)
or Color3.fromRGB(200,0,0)

callback(state)

end)

end

-- BUTTONS
Toggle("Auto Collect Resources",50,function(v)AutoCollect=v end)
Toggle("Collect Sea Wood",95,function(v)SeaCollect=v end)
Toggle("Auto Supply Boat",140,function(v)AutoBoat=v end)
Toggle("Auto Storage",185,function(v)AutoStorage=v end)
Toggle("Speed Boost",230,function(v)Speed=v end)

-- SPEED
RunService.RenderStepped:Connect(function()

if Speed then
humanoid.WalkSpeed=40
else
humanoid.WalkSpeed=16
end

end)

-- AUTO COLLECT
task.spawn(function()

while true do
task.wait(0.2)

if AutoCollect then

for _,v in pairs(workspace:GetDescendants()) do

if v:IsA("Part") then

local n=v.Name:lower()

if string.find(n,"wood")
or string.find(n,"plank")
or string.find(n,"leaf")
or string.find(n,"scrap") then

if (v.Position-root.Position).Magnitude < 80 then

v.CFrame=root.CFrame

Bag=Bag+1

end

end

end

end

end

-- BAG FULL
if Bag>=BagMax then

for _,v in pairs(workspace:GetDescendants()) do

if v.Name:lower():find("raft") then

root.CFrame=v.CFrame+Vector3.new(0,5,0)

Bag=0

end

end

end

end

end)

-- SEA WOOD
task.spawn(function()

while true do
task.wait(0.4)

if SeaCollect then

for _,v in pairs(workspace:GetDescendants()) do

if v.Name:lower():find("wood") then

v.CFrame=root.CFrame

end

end

end

end

end)
