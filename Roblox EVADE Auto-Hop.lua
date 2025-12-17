-- Smooth Continuous Auto-Jump Script
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local runService = game:GetService("RunService")

local autoJump = false

-- Toggle function
mouse.KeyDown:Connect(function(key)
    if key:lower() == "b" then
        autoJump = not autoJump
        if autoJump then
            print("Auto-Jump Enabled")
        else
            print("Auto-Jump Disabled")
        end
    end
end)

-- Auto-Jump loop
runService.RenderStepped:Connect(function()
    if autoJump and player.Character and player.Character:FindFirstChild("Humanoid") then
        local humanoid = player.Character.Humanoid
        -- Keep jumping while on the ground
        if humanoid.FloorMaterial ~= Enum.Material.Air then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)
