-- BDH UM TOQUE (Versão Completa)
local p = game.Players.LocalPlayer
local m = p:GetMouse()
local c = game.Workspace.CurrentCamera
local plrs = game:GetService("Players")
local rs = game:GetService("RunService")
local uis = game:GetService("UserInputService")

-- Variáveis
local aimbot = false
local autoKill = false
local autoKillV2 = false
local esp = false
local targetPlayer = nil
local selectedName = nil
local mode = "Select" -- "Select" ou "All"

-- Função de tiro
local function shoot()
    pcall(function()
        m.Button1Click:Fire()
        m.Button1Down:Fire()
        m.Button1Up:Fire()
    end)
    
    pcall(function()
        local vim = game:GetService("VirtualInputManager")
        vim:SendMouseButtonEvent(0, 0, 0, true, game, 0)
        wait(0.02)
        vim:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    end)
    
    -- Tentar RemoteEvents
    for _, v in pairs(game:GetService("ReplicatedStorage"):GetChildren()) do
        if v:IsA("RemoteEvent") and (v.Name:lower():find("shoot") or v.Name:lower():find("fire")) then
            pcall(function() v:FireServer() end)
        end
    end
end

-- ESP
local espObjs = {}
local function createESP(pl)
    if espObjs[pl] then
        espObjs[pl].box:Destroy()
        espObjs[pl].tag:Destroy()
        espObjs[pl] = nil
    end
    
    local char = pl.Character
    if not char then return end
    local head = char:FindFirstChild("Head")
    if not head then return end
    
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(2, 2.5, 2)
    box.Adornee = head
    box.Parent = head
    box.ZIndex = 10
    box.AlwaysOnTop = true
    
    local tag = Instance.new("BillboardGui")
    tag.Size = UDim2.new(0, 200, 0, 50)
    tag.Adornee = head
    tag.Parent = head
    tag.AlwaysOnTop = true
    tag.StudsOffset = Vector3.new(0, 2, 0)
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.Text = pl.Name
    lbl.TextSize = 12
    lbl.Font = Enum.Font.GothamBold
    lbl.TextStrokeTransparency = 0.3
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    lbl.Parent = tag
    
    espObjs[pl] = {box = box, tag = tag}
    
    -- Cores RGB
    spawn(function()
        while espObjs[pl] and espObjs[pl].box do
            local hue = tick() % 2 / 2
            espObjs[pl].box.Color3 = Color3.fromHSV(hue, 1, 1)
            espObjs[pl].box.Transparency = 0.3
            wait(0.05)
        end
    end)
end

local function updateESP()
    if not esp then
        for pl, _ in pairs(espObjs) do
            if espObjs[pl] then
                espObjs[pl].box:Destroy()
                espObjs[pl].tag:Destroy()
                espObjs[pl] = nil
            end
        end
        return
    end
    
    for _, v in pairs(plrs:GetPlayers()) do
        if v ~= p then
            if v.Character and v.Character:FindFirstChild("Head") then
                if not espObjs[v] then
                    createESP(v)
                end
            else
                if espObjs[v] then
                    espObjs[v].box:Destroy()
                    espObjs[v].tag:Destroy()
                    espObjs[v] = nil
                end
            end
        end
    end
end

-- GUI
local sg = Instance.new("ScreenGui")
sg.Name = "BDH"
sg.Parent = p.PlayerGui
sg.ResetOnSpawn = false

local mf = Instance.new("Frame")
mf.Size = UDim2.new(0, 340, 0, 420)
mf.Position = UDim2.new(0.5, -170, 0.5, -210)
mf.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
mf.BackgroundTransparency = 0.1
mf.BorderSizePixel = 0
mf.ClipsDescendants = true
mf.Parent = sg
Instance.new("UICorner").CornerRadius = UDim.new(0, 10); Instance.new("UICorner").Parent = mf

-- Título
local tb = Instance.new("Frame")
tb.Size = UDim2.new(1, 0, 0, 35)
tb.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
tb.BorderSizePixel = 0
tb.Parent = mf
Instance.new("UICorner").Parent = tb

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(0.7, 0, 1, 0)
titulo.Position = UDim2.new(0, 10, 0, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "⚡ BDH UM TOQUE"
titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
titulo.TextSize = 14
titulo.Font = Enum.Font.GothamBold
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.Parent = tb

-- Minimizar
local minB = Instance.new("TextButton")
minB.Size = UDim2.new(0, 25, 0, 25)
minB.Position = UDim2.new(1, -60, 0, 5)
minB.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
minB.BackgroundTransparency = 0.5
minB.BorderSizePixel = 0
minB.Text = "─"
minB.TextColor3 = Color3.fromRGB(255, 255, 255)
minB.TextSize = 18
minB.Font = Enum.Font.GothamBold
minB.Parent = tb
Instance.new("UICorner").Parent = minB

-- Fechar
local closeB = Instance.new("TextButton")
closeB.Size = UDim2.new(0, 25, 0, 25)
closeB.Position = UDim2.new(1, -30, 0, 5)
closeB.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeB.BackgroundTransparency = 0.5
closeB.BorderSizePixel = 0
closeB.Text = "✕"
closeB.TextColor3 = Color3.fromRGB(255, 255, 255)
closeB.TextSize = 14
closeB.Font = Enum.Font.GothamBold
closeB.Parent = tb
Instance.new("UICorner").Parent = closeB

-- Conteúdo
local cc = Instance.new("Frame")
cc.Size = UDim2.new(1, 0, 1, -35)
cc.Position = UDim2.new(0, 0, 0, 35)
cc.BackgroundTransparency = 1
cc.Parent = mf

-- Abas
local tc = Instance.new("Frame")
tc.Size = UDim2.new(1, 0, 0, 35)
tc.BackgroundTransparency = 1
tc.Parent = cc

local function criarAba(text, pos)
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(0, 90, 1, 0)
    tab.Position = UDim2.new(pos, 0, 0, 0)
    tab.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    tab.BackgroundTransparency = 0.5
    tab.BorderSizePixel = 0
    tab.Text = text
    tab.TextColor3 = Color3.fromRGB(255, 255, 255)
    tab.TextSize = 11
    tab.Font = Enum.Font.GothamMedium
    tab.Parent = tc
    Instance.new("UICorner").Parent = tab
    return tab
end

local tabA = criarAba("🎯 Aimbot", 0.02)
local tabK = criarAba("💀 Auto Kill", 0.30)
local tabE = criarAba("👁️ ESP", 0.58)

-- Container das abas
local pc = Instance.new("Frame")
pc.Size = UDim2.new(1, 0, 1, -35)
pc.Position = UDim2.new(0, 0, 0, 35)
pc.BackgroundTransparency = 1
pc.Parent = cc

-- ===== ABA AIMBOT =====
local ac = Instance.new("Frame")
ac.Size = UDim2.new(1, 0, 1, 0)
ac.BackgroundTransparency = 1
ac.Visible = true
ac.Parent = pc

-- Botão Aimbot
local aTog = Instance.new("TextButton")
aTog.Size = UDim2.new(0, 140, 0, 32)
aTog.Position = UDim2.new(0.5, -70, 0, 10)
aTog.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
aTog.BorderSizePixel = 0
aTog.Text = "🔒 Aimbot: OFF"
aTog.TextColor3 = Color3.fromRGB(255, 255, 255)
aTog.TextSize = 12
aTog.Font = Enum.Font.GothamMedium
aTog.Parent = ac
Instance.new("UICorner").Parent = aTog

-- Lista de players
local pf = Instance.new("ScrollingFrame")
pf.Size = UDim2.new(0, 160, 0, 130)
pf.Position = UDim2.new(0.5, -80, 0, 52)
pf.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
pf.BackgroundTransparency = 0.5
pf.BorderSizePixel = 0
pf.CanvasSize = UDim2.new(0, 0, 0, 0)
pf.ScrollBarThickness = 4
pf.Parent = ac
Instance.new("UICorner").Parent = pf

local function atualizarLista()
    for _, v in pairs(pf:GetChildren()) do
        if v:IsA("TextButton") then v:Destroy() end
    end
    
    local lista = {}
    for _, v in pairs(plrs:GetPlayers()) do
        if v ~= p then table.insert(lista, v.Name) end
    end
    table.sort(lista)
    
    -- Botão All
    local allB = Instance.new("TextButton")
    allB.Size = UDim2.new(1, -5, 0, 22)
    allB.Position = UDim2.new(0, 2.5, 0, 0)
    allB.BackgroundColor3 = (selectedName == nil and mode == "All") and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(50, 50, 55)
    allB.BorderSizePixel = 0
    allB.Text = "🌍 Todos (All)"
    allB.TextColor3 = Color3.fromRGB(255, 255, 255)
    allB.TextSize = 10
    allB.Font = Enum.Font.GothamMedium
    allB.Parent = pf
    Instance.new("UICorner").Parent = allB
    
    allB.MouseButton1Click:Connect(function()
        selectedName = nil
        targetPlayer = nil
        mode = "All"
        atualizarLista()
        print("🌍 Modo: All")
    end)
    
    local y = 25
    for _, nome in pairs(lista) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -5, 0, 22)
        btn.Position = UDim2.new(0, 2.5, 0, y)
        btn.BackgroundColor3 = (selectedName == nome and mode == "Select") and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(50, 50, 55)
        btn.BorderSizePixel = 0
        btn.Text = nome
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.TextSize = 10
        btn.Font = Enum.Font.GothamMedium
        btn.Parent = pf
        Instance.new("UICorner").Parent = btn
        
        btn.MouseButton1Click:Connect(function()
            selectedName = nome
            mode = "Select"
            for _, v in pairs(plrs:GetPlayers()) do
                if v.Name == nome then
                    targetPlayer = v
                    break
                end
            end
            atualizarLista()
            print("🎯 Alvo: " .. nome)
        end)
        
        y = y + 25
    end
    
    pf.CanvasSize = UDim2.new(0, 0, 0, y + 5)
end

-- ===== ABA AUTO KILL =====
local kc = Instance.new("Frame")
kc.Size = UDim2.new(1, 0, 1, 0)
kc.BackgroundTransparency = 1
kc.Visible = false
kc.Parent = pc

local kTog = Instance.new("TextButton")
kTog.Size = UDim2.new(0, 170, 0, 35)
kTog.Position = UDim2.new(0.5, -85, 0, 20)
kTog.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
kTog.BorderSizePixel = 0
kTog.Text = "⚡ Auto Kill: OFF"
kTog.TextColor3 = Color3.fromRGB(255, 255, 255)
kTog.TextSize = 12
kTog.Font = Enum.Font.GothamMedium
kTog.Parent = kc
Instance.new("UICorner").Parent = kTog

local kTog2 = Instance.new("TextButton")
kTog2.Size = UDim2.new(0, 170, 0, 35)
kTog2.Position = UDim2.new(0.5, -85, 0, 65)
kTog2.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
kTog2.BorderSizePixel = 0
kTog2.Text = "🎯 Auto Kill V2: OFF"
kTog2.TextColor3 = Color3.fromRGB(255, 255, 255)
kTog2.TextSize = 12
kTog2.Font = Enum.Font.GothamMedium
kTog2.Parent = kc
Instance.new("UICorner").Parent = kTog2

-- ===== ABA ESP =====
local ec = Instance.new("Frame")
ec.Size = UDim2.new(1, 0, 1, 0)
ec.BackgroundTransparency = 1
ec.Visible = false
ec.Parent = pc

local eTog = Instance.new("TextButton")
eTog.Size = UDim2.new(0, 170, 0, 35)
eTog.Position = UDim2.new(0.5, -85, 0, 20)
eTog.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
eTog.BorderSizePixel = 0
eTog.Text = "🌈 ESP RGB: OFF"
eTog.TextColor3 = Color3.fromRGB(255, 255, 255)
eTog.TextSize = 12
eTog.Font = Enum.Font.GothamMedium
eTog.Parent = ec
Instance.new("UICorner").Parent = eTog

-- Navegação
tabA.MouseButton1Click:Connect(function()
    ac.Visible = true
    kc.Visible = false
    ec.Visible = false
    tabA.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
    tabK.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    tabE.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    atualizarLista()
end)

tabK.MouseButton1Click:Connect(function()
    ac.Visible = false
    kc.Visible = true
    ec.Visible = false
    tabK.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
    tabA.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    tabE.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
end)

tabE.MouseButton1Click:Connect(function()
    ac.Visible = false
    kc.Visible = false
    ec.Visible = true
    tabE.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
    tabA.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    tabK.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
end)

-- Funções dos botões
aTog.MouseButton1Click:Connect(function()
    aimbot = not aimbot
    aTog.Text = aimbot and "🔒 Aimbot: ON" or "🔒 Aimbot: OFF"
    aTog.BackgroundColor3 = aimbot and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(60, 60, 65)
end)

eTog.MouseButton1Click:Connect(function()
    esp = not esp
    eTog.Text = esp and "🌈 ESP RGB: ON" or "🌈 ESP RGB: OFF"
    eTog.BackgroundColor3 = esp and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(60, 60, 65)
    if not esp then
        for pl, _ in pairs(espObjs) do
            if espObjs[pl] then
                espObjs[pl].box:Destroy()
                espObjs[pl].tag:Destroy()
                espObjs[pl] = nil
            end
        end
    end
end)

-- Minimizar/Fechar
local minimizado = false
minB.MouseButton1Click:Connect(function()
    minimizado = not minimizado
    cc.Visible = not minimizado
    mf.Size = minimizado and UDim2.new(0, 340, 0, 35) or UDim2.new(0, 340, 0, 420)
    minB.Text = minimizado and "□" or "─"
end)

closeB.MouseButton1Click:Connect(function()
    mf.Visible = not mf.Visible
end)

-- Arrastar
local arrastando = false
local arrastarInicio, posInicio

tb.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        arrastando = true
        arrastarInicio = i.Position
        posInicio = mf.Position
        i.Changed:Connect(function()
            if i.UserInputState == Enum.UserInputState.End then
                arrastando = false
            end
        end)
    end
end)

tb.InputChanged:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseMovement and arrastando then
        local delta = i.Position - arrastarInicio
        mf.Position = UDim2.new(posInicio.X.Scale, posInicio.X.Offset + delta.X, posInicio.Y.Scale, posInicio.Y.Offset + delta.Y)
    end
end)

-- ===== AIMBOT PRINCIPAL =====
rs.RenderStepped:Connect(function()
    if not aimbot or not mf.Visible then return end
    
    local alvo = nil
    local distMenor = math.huge
    
    if mode == "Select" and targetPlayer and targetPlayer.Character and targetPlayer.Character:FindFirstChild("Humanoid") and targetPlayer.Character.Humanoid.Health > 0 then
        alvo = targetPlayer.Character
    elseif mode == "All" then
        for _, v in pairs(plrs:GetPlayers()) do
            if v ~= p and v.Character and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
                local head = v.Character:FindFirstChild("Head")
                if head then
                    local sp, on = c:WorldToViewportPoint(head.Position)
                    if on then
                        local dist = (Vector2.new(sp.X, sp.Y) - Vector2.new(c.ViewportSize.X / 2, c.ViewportSize.Y / 2)).Magnitude
                        if dist < distMenor then
                            distMenor = dist
                            alvo = v.Character
                        end
                    end
                end
            end
        end
    end
    
    if alvo and alvo:FindFirstChild("Head") then
        local head = alvo.Head
        c.CFrame = CFrame.new(c.CFrame.Position, head.Position)
    end
end)

-- ===== AUTO KILL =====
kTog.MouseButton1Click:Connect(function()
    autoKill = not autoKill
    kTog.Text = autoKill and "⚡ Auto Kill: ON" or "⚡ Auto Kill: OFF"
    kTog.BackgroundColor3 = autoKill and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(60, 60, 65)
    
    if autoKill then
        spawn(function()
            while autoKill and mf.Visible do
                for _, v in pairs(plrs:GetPlayers()) do
                    if v ~= p and v.Character and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
                        local head = v.Character:FindFirstChild("Head")
                        if head and p.Character then
                            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                            if hrp then
                                hrp.CFrame = head.CFrame * CFrame.new(0, 0, 3)
                            end
                            wait(0.05)
                            c.CFrame = CFrame.new(c.CFrame.Position, head.Position)
                            wait(0.05)
                            for i = 1, 3 do
                                shoot()
                                wait(0.05)
                            end
                        end
                    end
                end
                wait(0.3)
            end
        end)
    end
end)

kTog2.MouseButton1Click:Connect(function()
    autoKillV2 = not autoKillV2
    kTog2.Text = autoKillV2 and "🎯 Auto Kill V2: ON" or "🎯 Auto Kill V2: OFF"
    kTog2.BackgroundColor3 = autoKillV2 and Color3.fromRGB(200, 0, 0) or Color3.fromRGB(60, 60, 65)
    
    if autoKillV2 then
        spawn(function()
            while autoKillV2 and mf.Visible do
                local vivos = {}
                for _, v in pairs(plrs:GetPlayers()) do
                    if v ~= p and v.Character and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
                        table.insert(vivos, v.Character)
                    end
                end
                
                if #vivos > 0 and p.Character then
                    local alvo = vivos[math.random(1, #vivos)]
                    local head = alvo:FindFirstChild("Head")
                    if head then
                        local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            hrp.CFrame = CFrame.new(head.Position + Vector3.new(math.random(-20, 20), 0, math.random(-20, 20)))
                        end
                        wait(0.05)
                        c.CFrame = CFrame.new(c.CFrame.Position, head.Position)
                        wait(0.05)
                        for i = 1, 3 do
                            shoot()
                            wait(0.05)
                        end
                    end
                end
                wait(0.5)
            end
        end)
    end
end)

-- ===== EVENTOS =====
plrs.PlayerAdded:Connect(function()
    wait(0.5)
    updateESP()
    atualizarLista()
end)

plrs.PlayerRemoving:Connect(function(pl)
    if espObjs[pl] then
        espObjs[pl].box:Destroy()
        espObjs[pl].tag:Destroy()
        espObjs[pl] = nil
    end
    atualizarLista()
end)

rs.RenderStepped:Connect(function()
    if esp then
        updateESP()
    end
end)

uis.InputBegan:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.Insert then
        mf.Visible = not mf.Visible
    end
end)

-- Iniciar
atualizarLista()
print("✅ BDH UM TOQUE Carregado!")
print("📌 INSERT para abrir/fechar")
print("📌 Selecione um player na lista para mirar")
