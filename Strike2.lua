-- ZEBIN HUB | FULL FEATURES
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Anti-Kick & GodMode
local mt = getrawmetatable(game)
local oldNamecall = mt.__namecall
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    local args = {...}
    local method = getnamecallmethod()
    if method == "FireServer" and (tostring(args[1]) == "Damage" or tostring(args[1]) == "Hit") then return nil end
    return oldNamecall(self, ...)
end)
setreadonly(mt, true)

-- SkinChanger Function (Example for BloxStrike structure)
local function ApplySkin(id)
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Weapon") then
        char.Weapon.Skin.Value = id -- Assuming standard skin property
    end
end

-- GUI Setup
local ScreenGui = Instance.new("ScreenGui", CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui); MainFrame.Size = UDim2.new(0, 200, 0, 300); MainFrame.Position = UDim2.new(0.5, -100, 0.5, -150); MainFrame.BackgroundColor3 = Color3.fromRGB(30,30,30); MainFrame.Active = true; MainFrame.Draggable = true

local Toggles = {ESP = false, Aimbot = false, GodMode = false}
local function CreateToggle(name, y)
    local btn = Instance.new("TextButton", MainFrame); btn.Size = UDim2.new(0, 180, 0, 40); btn.Position = UDim2.new(0, 10, 0, y)
    btn.Text = name; btn.MouseButton1Click:Connect(function() Toggles[name] = not Toggles[name]; btn.BackgroundColor3 = Toggles[name] and Color3.fromRGB(0,255,0) or Color3.fromRGB(45,45,45) end)
end

CreateToggle("ESP", 10); CreateToggle("Aimbot", 60); CreateToggle("GodMode", 110)
local SkinBtn = Instance.new("TextButton", MainFrame); SkinBtn.Size = UDim2.new(0, 180, 0, 40); SkinBtn.Position = UDim2.new(0, 10, 0, 160); SkinBtn.Text = "Skin: GOLD"; SkinBtn.MouseButton1Click:Connect(function() ApplySkin("Gold_Skin_ID") end)

RunService.RenderStepped:Connect(function()
    -- GodMode: Force Health
    if Toggles.GodMode and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Health = 100
    end
    -- ESP Logic
    if Toggles.ESP then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and not p.Character:FindFirstChild("ESPHighlight") then
                local hl = Instance.new("Highlight", p.Character); hl.Name = "ESPHighlight"; hl.FillColor = Color3.fromRGB(255,0,0)
            end
        end
    end
    -- Aimbot
    if Toggles.Aimbot and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local closest = nil; local min = 500
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local pos, vis = Camera:WorldToViewportPoint(p.Character.Head.Position)
                local dist = (Vector2.new(pos.X, pos.Y) - Camera.ViewportSize/2).Magnitude
                if vis and dist < min then closest = p.Character.Head; min = dist end
            end
        end
        if closest then Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Position) end
    end
end)
