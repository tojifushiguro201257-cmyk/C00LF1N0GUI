-- ================= C00LF1N0GUI =================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- ================= CLEAN =================
if player:WaitForChild("PlayerGui"):FindFirstChild("C00LF1N0GUI") then
    player.PlayerGui.C00LF1N0GUI:Destroy()
end

-- ================= GUI =================
local gui = Instance.new("ScreenGui")
gui.Name = "C00LF1N0GUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 460, 0, 300)
main.Position = UDim2.new(0.5, -230, 0.5, -150)
main.BackgroundColor3 = Color3.new(0, 0, 0)
main.BorderSizePixel = 2
main.BorderColor3 = Color3.new(1, 1, 1)
main.Active = true

-- ================= SISTEMA DE ARRASTRE MODERNO =================
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    local targetPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    TweenService:Create(main, TweenInfo.new(0.1), {Position = targetPos}):Play()
end

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- ================= TOP =================
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, -70, 0, 30)
title.Position = UDim2.new(0, 10, 0, 0)
title.Text = "C00LF1N0GUI"
title.TextColor3 = Color3.new(1, 1, 1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.SourceSansBold
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left

local function topBtn(txt, pos)
    local b = Instance.new("TextButton", main)
    b.Size = UDim2.new(0, 25, 0, 25)
    b.Position = pos
    b.Text = txt
    b.BackgroundColor3 = Color3.new(0, 0, 0)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.BorderSizePixel = 2
    b.BorderColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.SourceSansBold
    b.TextSize = 20
    return b
end

local min = topBtn("-", UDim2.new(1, -60, 0, 3))
local close = topBtn("x", UDim2.new(1, -30, 0, 3))

-- ================= GRID =================
local grid = Instance.new("Frame", main)
grid.Position = UDim2.new(0, 10, 0, 40)
grid.Size = UDim2.new(1, -20, 1, -50)
grid.BackgroundTransparency = 1

local layout = Instance.new("UIGridLayout", grid)
layout.CellSize = UDim2.new(0, 100, 0, 70)
layout.CellPadding = UDim2.new(0, 10, 0, 10)
layout.FillDirectionMaxCells = 4

local function makeBtn(text)
    local b = Instance.new("TextButton")
    b.Text = text
    b.BackgroundColor3 = Color3.new(1, 1, 1)
    b.TextColor3 = Color3.new(0, 0, 0)
    b.Font = Enum.Font.SourceSansBold
    b.TextScaled = true
    b.BorderSizePixel = 2
    b.BorderColor3 = Color3.new(1, 1, 1)
    b.Parent = grid
    return b
end

-- ================= BUTTONS =================
local skyBtn = makeBtn("Skybox")
local partBtn = makeBtn("Particles")
local flyBtn = makeBtn("Fly")
local noclipBtn = makeBtn("Noclip")
local platBtn = makeBtn("Platform")
local decalBtn = makeBtn("Decal")
local fireBtn = makeBtn("Fire")

-- ================= IMAGE ID =================
local IMAGE_ID = "rbxassetid://77300011491080"

-- ================= SKYBOX =================
local skyEnabled = false
local sky

skyBtn.MouseButton1Click:Connect(function()
    skyEnabled = not skyEnabled
    if skyEnabled then  
        sky = Instance.new("Sky")  
        sky.SkyboxBk = IMAGE_ID  
        sky.SkyboxDn = IMAGE_ID  
        sky.SkyboxFt = IMAGE_ID  
        sky.SkyboxLf = IMAGE_ID  
        sky.SkyboxRt = IMAGE_ID  
        sky.SkyboxUp = IMAGE_ID  
        sky.Parent = game.Lighting  
    else  
        if sky then  
            sky:Destroy()  
            sky = nil  
        end  
    end
end)

-- ================= PARTICLES =================
local partEnabled = false
local parts = {}

partBtn.MouseButton1Click:Connect(function()
    partEnabled = not partEnabled
    for _, plr in ipairs(Players:GetPlayers()) do  
        if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then  
            if partEnabled then  
                if not parts[plr] then  
                    local p = Instance.new("ParticleEmitter")  
                    p.Texture = IMAGE_ID  
                    p.Rate = 25  
                    p.Parent = plr.Character.HumanoidRootPart  
                    parts[plr] = p  
                end  
            else  
                if parts[plr] then  
                    parts[plr]:Destroy()  
                    parts[plr] = nil  
                end  
            end  
        end  
    end
end)

-- ================= DECAL SPAM =================
local decalEnabled = false
local decals = {}

local faces = {
    Enum.NormalId.Top,
    Enum.NormalId.Bottom,
    Enum.NormalId.Front,
    Enum.NormalId.Back,
    Enum.NormalId.Left,
    Enum.NormalId.Right
}

decalBtn.MouseButton1Click:Connect(function()
    decalEnabled = not decalEnabled
    if decalEnabled then  
        for _,v in ipairs(workspace:GetDescendants()) do  
            if v:IsA("BasePart") then  
                for _,face in ipairs(faces) do  
                    local d = Instance.new("Decal")  
                    d.Texture = IMAGE_ID  
                    d.Face = face  
                    d.Parent = v  
                    table.insert(decals, d)  
                end  
            end  
        end  
    else  
        for _,d in ipairs(decals) do  
            if d then  
                d:Destroy()  
            end  
        end  
        decals = {}  
    end
end)

-- ================= FIRE =================
fireBtn.MouseButton1Click:Connect(function()
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = plr.Character.HumanoidRootPart
            local fire = Instance.new("Fire")  
            fire.Color = Color3.new(0,0,0)  
            fire.SecondaryColor = Color3.new(0,0,0)  
            fire.Size = 10  
            fire.Heat = 25  
            fire.Parent = hrp  

            local hum = plr.Character:FindFirstChildOfClass("Humanoid")  
            if hum then  
                hum.Health = 0  
            end  
        end  
    end
end)

-- ================= FLY =================
local flying = false
local bv
local conn

flyBtn.MouseButton1Click:Connect(function()
    flying = not flying
    local char = player.Character  
    if not char then return end  
    local hrp = char:FindFirstChild("HumanoidRootPart")  

    if flying then  
        bv = Instance.new("BodyVelocity")  
        bv.MaxForce = Vector3.new(1e5,1e5,1e5)  
        bv.Parent = hrp  

        conn = RunService.RenderStepped:Connect(function()  
            bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 60  
        end)  
    else  
        if conn then conn:Disconnect() end  
        if bv then bv:Destroy() end  
    end
end)

-- ================= NOCLIP =================
local noclip = false

noclipBtn.MouseButton1Click:Connect(function()
    noclip = not noclip
end)

RunService.Stepped:Connect(function()
    if noclip and player.Character then
        for _,v in ipairs(player.Character:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

-- ================= PLATFORM =================
local platform
local platConn
local platOn = false

platBtn.MouseButton1Click:Connect(function()
    platOn = not platOn
    local char = player.Character  
    if not char then return end  
    local hrp = char:FindFirstChild("HumanoidRootPart")  

    if platOn then  
        platform = Instance.new("Part")  
        platform.Size = Vector3.new(10,1,10)  
        platform.Anchored = true  
        platform.Parent = workspace  

        platConn = RunService.RenderStepped:Connect(function()  
            if hrp then
                platform.CFrame = hrp.CFrame * CFrame.new(0,-4,0)
            end
        end)  
    else  
        if platConn then platConn:Disconnect() end  
        if platform then platform:Destroy() end  
    end
end)

-- ================= MINIMIZE =================
local minimized = false
local fullSize = UDim2.new(0, 460, 0, 300)
local miniSize = UDim2.new(0, 460, 0, 35)

min.MouseButton1Click:Connect(function()
    minimized = not minimized
    grid.Visible = not minimized
    main.Size = minimized and miniSize or fullSize
end)

-- ================= CLOSE =================
close.MouseButton1Click:Connect(function()
    if conn then conn:Disconnect() end
    if platConn then platConn:Disconnect() end
    if platform then platform:Destroy() end
    if bv then bv:Destroy() end
    gui:Destroy()
end)
