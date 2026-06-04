-- Hide Map
for _,v in next, workspace:GetDescendants() do pcall(function() if v:IsA("BasePart") or v:IsA("MeshPart") then v.Transparency=1 end end) end
for _,v in next, getnilinstances() do pcall(function() if v:IsA("BasePart") or v:IsA("MeshPart") then v.Transparency=1 end end) end
workspace.DescendantAdded:Connect(function(v) pcall(function() if v:IsA("BasePart") or v:IsA("MeshPart") then v.Transparency=1 end end) end)

-- FPS + Time GUI
local gui = Instance.new("ScreenGui") gui.ResetOnSpawn=false gui.Parent=game.Players.LocalPlayer.PlayerGui
local label = Instance.new("TextLabel")
label.Size=UDim2.new(0,190,0,65)
label.Position=UDim2.new(0,15,0,15)
label.BackgroundTransparency=0.4
label.BackgroundColor3=Color3.new(0,0,0)
label.TextScaled=true
label.Font=Enum.Font.GothamBold
label.Active=true
label.Draggable=true
label.Parent=gui

local colors = {255,0,0; 255,165,0; 255,255,0; 0,255,0; 0,255,255; 0,0,255; 128,0,128}
task.spawn(function()
    local i=1
    while true do
        label.TextColor3=Color3.fromRGB(colors[i],colors[i+1],colors[i+2])
        i=(i+3-1)%#colors+1
        task.wait(0.25)
    end
end)

local t=tick()
game:GetService("RunService").RenderStepped:Connect(function(dt)
    local e=math.floor(tick()-t)
    label.Text=string.format("FPS: %d\nTIME: %02d:%02d:%02d", math.floor(1/dt), e//3600, e%3600//60, e%60)
end)

-- Auto Jump 5 phút
task.spawn(function()
    while task.wait(300) do
        local h = game.Players.LocalPlayer.Character
        if h then
            local hum = h:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health>0 then hum.Jump=true end
        end
    end
end)