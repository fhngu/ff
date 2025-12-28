local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local Window = WindUI:CreateWindow({
    Title = "xiao xin",
    Icon = "crown",
    Author = "xiao xin",
    AuthorImage = 90840643379863,
    Folder = "CloudHub",
    Size = UDim2.fromOffset(560, 360),
    Transparent = true,
    User = {
        Enabled = true,
        Callback = function() 
            print("clicked") 
        end,
        Anonymous = false
    },
})

Window:EditOpenButton({
    Title = "xiao xin",
    Icon = "crown",
    CornerRadius = UDim.new(1, 0),
    StrokeThickness = 3,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(144, 238, 144)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 100, 0))
    }),
    Draggable = true
})


function Tab(a)
    return Window:Tab({Title = a, Icon = "eye"})
end

function Button(a, b, c)
    return a:Button({Title = b, Callback = c})
end

function Toggle(a, b, c, d)
    return a:Toggle({Title = b, Value = c, Callback = d})
end

function Slider(a, b, c, d, e, f)
    return a:Slider({Title = b, Step = 1, Value = {Min = c, Max = d, Default = e}, Callback = f})
end

function Dropdown(a, b, c, d, e)
    return a:Dropdown({Title = b, Values = c, Value = d, Callback = e})
end

function Input(a, b, c, d, e, f)
    return a:Input({
        Title = b,
        Desc = c or "",
        Value = d or "",
        Placeholder = e or "",
        Callback = f
    })
end


local GeneralTab = Tab("本地通用")


local loops = {}


GeneralTab:Slider({
    Title = "步行速度!",
    Step = 1,
    Value = {Min = 16, Max = 400, Default = 16},
    Callback = function(Speed)
        
        if loops.WalkSpeed then
            loops.WalkSpeed = false
        end
        
        
        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Speed
        end
    end
})


GeneralTab:Slider({
    Title = "跳跃高度!",
    Step = 1,
    Value = {Min = 50, Max = 400, Default = 50},
    Callback = function(Jump)
        if loops.JumpPower then
            loops.JumpPower = false
        end
        
        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = Jump
        end
    end
})


local gravityValue = 196.2
GeneralTab:Input({
    Title = "重力设置!",
    Desc = "输入重力值",
    Value = "",
    Placeholder = "输入",
    Callback = function(Gravity)
        local num = tonumber(Gravity)
        if num then
            gravityValue = num
            game.Workspace.Gravity = num
        end
    end
})


local nightVisionEnabled = false
GeneralTab:Toggle({
    Title = "夜视",
    Value = false,
    Callback = function(Enabled)
        nightVisionEnabled = Enabled
        
        if Enabled then
            game.Lighting.Ambient = Color3.new(1, 1, 1)
        else
            game.Lighting.Ambient = Color3.new(0, 0, 0)
        end
    end
})


GeneralTab:Toggle({
    Title = "自动应用属性",
    Value = false,
    Callback = function(Enabled)
        if Enabled then
            loops.AutoApply = true
            spawn(function()
                while loops.AutoApply do
                    task.wait(0.5)
                    if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
                        
                        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
                        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
                    end
                end
            end)
        else
            loops.AutoApply = false
        end
    end
})



local Generalkill = kill("战斗")



local loops = {}



local Tab2InfJumpToggle = Tab2Section:Toggle({
    Title = "无限跳",
    Desc = "开启后按跳跃键可持续跳跃",
    Default = false,
    Callback = function(isEnabled)
    
        if _G.JumpConnection then
            _G.JumpConnection:Disconnect()
        end
        
        if isEnabled then
            _G.JumpConnection = game.UserInputService.JumpRequest:Connect(function()
                local humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
        
        WindUI:Notify({
            Title = "无限跳",
            Content = isEnabled and "✅ 已开启" or "❌ 已关闭",
            Icon = "feather",
            Duration = 3
        })
    end 
})



local SpeedController = {
Enabled = false,
SpeedValue = 16,
Connections = {},
IsActive = false,
Player = game:GetService("Players").LocalPlayer
}

local function SetupSpeedController()
local RunService = game:GetService("RunService")

end

local speedTab = RainHub136:Tab({ Title = "速度设置", Icon = "user" })

speedTab:Toggle({
Title = "速度开关",
Default = false,
Callback = function(enabled)
SpeedController.Enabled = enabled
SetupSpeedController()
end
})

speedTab:Slider({
Title = "速度调节",
Desc = "滑动调整移动速度",
Value = {
Min = 16,
Max = 200,
Default = 16,
},
Callback = function(value)
SpeedController.SpeedValue = value
if SpeedController.Enabled and SpeedController.IsActive then
if SpeedController.Player.Character then
local humanoid = SpeedController.Player.Character:FindFirstChildOfClass("Humanoid")
if humanoid and humanoid.Health > 0 then
humanoid.WalkSpeed = SpeedController.SpeedValue
end
end
end
end
})

local FOVController = {
Enabled = false,
FOVValue = 70,
Connections = {},
IsActive = false
}

local function SetupFOVController()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

end

local fovTab = RainHub136:Tab({ Title = "FOV设置", Icon = "camera" })

fovTab:Toggle({
Title = "FOV开关",
Default = false,
Callback = function(enabled)
FOVController.Enabled = enabled
SetupFOVController()
end
})

fovTab:Slider({
Title = "FOV大小",
Desc = "滑动调整FOV值",
Value = {
Min = 70,
Max = 120,
Default = 70,
},
Callback = function(value)
FOVController.FOVValue = value
if FOVController.Enabled and FOVController.IsActive then
local camera = workspace.CurrentCamera
if camera then
camera.FieldOfView = FOVController.FOVValue
end
end
end
})
