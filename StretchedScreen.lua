local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Stretched Screen by Feexor",
    LoadingTitle = "Stretched Screen by Feexor",
    LoadingSubtitle = "by @Feexor on discord",
    
    Discord = {
      Enabled = true,
      Invite = "qeeXxCqnVz", 
      RememberJoins = true
   }
})

local Tab = Window:CreateTab("Main", 4483362458)

Tab:CreateSection("Stretch Settings")

Tab:CreateToggle({
    Name = "Enable Stretched Screen",
    CurrentValue = true,
    Callback = function(Value)
        getgenv().StretchEnabled = Value
        if Value then ApplyStretch() else
            if getgenv().StretchConn then getgenv().StretchConn:Disconnect() end
        end
    end,
})

Tab:CreateSlider({
    Name = "Stretch Intensity",
    Range = {0.5, 1.2},
    Increment = 0.01,
    CurrentValue = 0.75,
    Callback = function(Value)
        getgenv().StretchIntensity = Value
        if getgenv().StretchEnabled then ApplyStretch() end
    end,
})

Tab:CreateButton({
	Name = "More soon!",
	Callback = function()
	print("I said more coming soon..")
	end,
})

-- STRETCH FUNCS.--
function ApplyStretch()
    if stretchConnection then stretchConnection:Disconnect() end
    stretchConnection = game:GetService("RunService").RenderStepped:Connect(function()
        if getgenv().StretchEnabled and workspace.CurrentCamera then
            local cam = workspace.CurrentCamera
            cam.CFrame = cam.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, getgenv().StretchIntensity or 0.75, 0, 0, 0, 1)
        end
    end)
end

getgenv().StretchEnabled = true
getgenv().StretchIntensity = 0.75
ApplyStretch()

Rayfield:Notify({
    Title = "Stretched Screen by Feexor",
    Content = "Join the discord for more info! (qeeXxCqnVz)",
    Duration = 4,
})
