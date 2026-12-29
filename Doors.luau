--// Samurai Jack // Private Script v5.3 (Mobile)
local function Svc(n) local s=game:GetService(n) return (cloneref and cloneref(s)) or s end
local Players,Workspace,RepStorage,Lighting,RunService,UIS,PPS,CoreGui=Svc("Players"),Svc("Workspace"),Svc("ReplicatedStorage"),Svc("Lighting"),Svc("RunService"),Svc("UserInputService"),Svc("ProximityPromptService"),Svc("CoreGui")
local LP=Players.LocalPlayer
local Rooms=Workspace:WaitForChild("CurrentRooms")
local GameData=RepStorage:WaitForChild("GameData")
local Remotes=RepStorage:FindFirstChild("RemotesFolder") or RepStorage:FindFirstChild("EntityInfo")

local UIParent=(gethui and gethui()) or CoreGui
if UIParent:FindFirstChild("SJ_Doors") then UIParent.SJ_Doors:Destroy() end

local Cfg={
    Fullbright=false,NoFog=false,NoShake=false,NoJumpscare=false,FPSBoost=false, FOVOn=false, FOV=90,
    SpeedOn=false,SpeedAdd=5,InstantE=false,AutoLoot=false,
    InfLockpick=false,AutoBreaker=false,AntiScreech=false,AntiA90=false,AntiEyes=false,
    NotifyEnt=true,
    ESP_Door=true,ESP_Item=true,ESP_Closet=false,ESP_Figure=true,
    Txt_Door=true,Txt_Item=true,Txt_Closet=false,Txt_Figure=true,Txt_Ent=true
}

local Gui=Instance.new("ScreenGui")
Gui.Name="SJ_Doors" Gui.ResetOnSpawn=false
if not pcall(function() Gui.Parent=UIParent end) then Gui.Parent=LP:WaitForChild("PlayerGui") end

local function Drag(obj,handle)
    handle=handle or obj
    local dr,di,ds,sp
    handle.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            dr=true ds=i.Position sp=obj.Position
            i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dr=false end end)
        end
    end)
    handle.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end end)
    UIS.InputChanged:Connect(function(i) if i==di and dr then local d=i.Position-ds obj.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end)
end

local NH=Instance.new("Frame",Gui)
NH.Size=UDim2.new(0,220,1,-20) NH.Position=UDim2.new(1,-230,0,10) NH.BackgroundTransparency=1
local NL=Instance.new("UIListLayout",NH)
NL.VerticalAlignment=Enum.VerticalAlignment.Bottom NL.HorizontalAlignment=Enum.HorizontalAlignment.Right NL.Padding=UDim.new(0,5)

local function Notify(t,txt,col,dur,snd)
    col=col or Color3.fromRGB(110,165,255) dur=dur or 4
    if snd then pcall(function() local s=Instance.new("Sound",Gui) s.SoundId="rbxassetid://4590657391" s.Volume=1.5 s:Play() task.delay(3,function() s:Destroy() end) end) end
    local c=Instance.new("Frame",NH) c.Size=UDim2.new(1,0,0,46) c.BackgroundColor3=Color3.fromRGB(18,20,26) c.BorderSizePixel=0
    Instance.new("UICorner",c).CornerRadius=UDim.new(0,7)
    local st=Instance.new("UIStroke",c) st.Color=col st.Thickness=1.2
    local tl=Instance.new("TextLabel",c) tl.Size=UDim2.new(1,-12,0,16) tl.Position=UDim2.new(0,6,0,3) tl.BackgroundTransparency=1 tl.Font=Enum.Font.GothamBold tl.Text=t tl.TextColor3=col tl.TextSize=11 tl.TextXAlignment=Enum.TextXAlignment.Left
    local dl=Instance.new("TextLabel",c) dl.Size=UDim2.new(1,-12,0,22) dl.Position=UDim2.new(0,6,0,20) dl.BackgroundTransparency=1 dl.Font=Enum.Font.Gotham dl.Text=txt dl.TextColor3=Color3.fromRGB(230,230,235) dl.TextSize=10 dl.TextWrapped=true dl.TextXAlignment=Enum.TextXAlignment.Left
    task.delay(dur,function() if c and c.Parent then c:Destroy() end end)
end

local Circle=Instance.new("TextButton",Gui)
Circle.Size=UDim2.new(0,40,0,40) Circle.Position=UDim2.new(0,16,0.5,-20) Circle.BackgroundColor3=Color3.fromRGB(22,25,34) Circle.Font=Enum.Font.GothamBold Circle.Text="SJ" Circle.TextColor3=Color3.fromRGB(110,175,255) Circle.TextSize=12 Circle.Visible=false
Instance.new("UICorner",Circle).CornerRadius=UDim.new(1,0)
local cs=Instance.new("UIStroke",Circle) cs.Color=Color3.fromRGB(110,175,255) cs.Thickness=1.5
Drag(Circle)

local Main=Instance.new("Frame",Gui)
Main.Size=UDim2.new(0,340,0,270) Main.Position=UDim2.new(0.5,-170,0.5,-135) Main.BackgroundColor3=Color3.fromRGB(16,18,23) Main.BorderSizePixel=0
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,9)
local ms=Instance.new("UIStroke",Main) ms.Color=Color3.fromRGB(65,80,110) ms.Thickness=1.2

local Head=Instance.new("Frame",Main)
Head.Size=UDim2.new(1,0,0,30) Head.BackgroundColor3=Color3.fromRGB(24,27,36) Head.BorderSizePixel=0
Instance.new("UICorner",Head).CornerRadius=UDim.new(0,9)
Drag(Main,Head)

local HT=Instance.new("TextLabel",Head)
HT.Size=UDim2.new(1,-40,1,0) HT.Position=UDim2.new(0,10,0,0) HT.BackgroundTransparency=1 HT.Font=Enum.Font.GothamBold HT.Text="Samurai Jack // Private Script" HT.TextColor3=Color3.fromRGB(240,242,248) HT.TextSize=11 HT.TextXAlignment=Enum.TextXAlignment.Left

local Min=Instance.new("TextButton",Head)
Min.Size=UDim2.new(0,24,0,20) Min.Position=UDim2.new(1,-28,0.5,-10) Min.BackgroundColor3=Color3.fromRGB(40,45,60) Min.Font=Enum.Font.GothamBold Min.Text="—" Min.TextColor3=Color3.new(1,1,1) Min.TextSize=11
Instance.new("UICorner",Min).CornerRadius=UDim.new(0,5)
Min.MouseButton1Click:Connect(function() Main.Visible=false Circle.Visible=true end)

local cStart=Vector2.zero
Circle.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then cStart=Vector2.new(i.Position.X,i.Position.Y) end end)
Circle.InputEnded:Connect(function(i) if (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1) and (Vector2.new(i.Position.X,i.Position.Y)-cStart).Magnitude<12 then Circle.Visible=false Main.Visible=true end end)
local TabBar=Instance.new("Frame",Main)
TabBar.Size=UDim2.new(1,-12,0,24) TabBar.Position=UDim2.new(0,6,0,34) TabBar.BackgroundTransparency=1
local TabLayout=Instance.new("UIListLayout",TabBar)
TabLayout.FillDirection=Enum.FillDirection.Horizontal TabLayout.Padding=UDim.new(0,3)

local Tabs,TabBtns={},{}
local function SelectTab(name)
    for k,page in pairs(Tabs) do page.Visible=(k==name) end
    for k,btn in pairs(TabBtns) do
        btn.BackgroundColor3=(k==name) and Color3.fromRGB(55,95,165) or Color3.fromRGB(26,30,40)
        btn.TextColor3=(k==name) and Color3.new(1,1,1) or Color3.fromRGB(170,175,190)
    end
end

local function CreateTab(name)
    local b=Instance.new("TextButton",TabBar)
    b.Size=UDim2.new(0.2,-2.5,1,0) b.BackgroundColor3=Color3.fromRGB(26,30,40) b.BorderSizePixel=0
    b.Font=Enum.Font.GothamBold b.Text=name b.TextColor3=Color3.fromRGB(170,175,190) b.TextSize=9
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
    local sc=Instance.new("ScrollingFrame",Main)
    sc.Size=UDim2.new(1,-12,1,-66) sc.Position=UDim2.new(0,6,0,62) sc.BackgroundTransparency=1 sc.BorderSizePixel=0
    sc.ScrollBarThickness=2 sc.AutomaticCanvasSize=Enum.AutomaticSize.Y sc.CanvasSize=UDim2.new(0,0,0,0) sc.Visible=false
    Instance.new("UIListLayout",sc).Padding=UDim.new(0,4)
    Tabs[name]=sc TabBtns[name]=b
    b.MouseButton1Click:Connect(function() SelectTab(name) end)
    return sc
end

local PageInfo=CreateTab("Info")
local PageMain=CreateTab("Main")
local PageVis=CreateTab("Visuals")
local PageEspSet=CreateTab("ESP Set")
local PageExp=CreateTab("Exploits")
SelectTab("Info")

local function LabelBox(parent,txt,col)
    local f=Instance.new("Frame",parent) f.Size=UDim2.new(1,-4,0,26) f.BackgroundColor3=Color3.fromRGB(22,25,33) f.BorderSizePixel=0
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,5)
    local l=Instance.new("TextLabel",f) l.Size=UDim2.new(1,-12,1,0) l.Position=UDim2.new(0,8,0,0) l.BackgroundTransparency=1
    l.Font=Enum.Font.GothamSemibold l.Text=txt l.TextColor3=col or Color3.fromRGB(220,224,235) l.TextSize=10 l.TextXAlignment=Enum.TextXAlignment.Left
    return l
end

local function Toggle(parent,txt,def,cb)
    local b=Instance.new("TextButton",parent) b.Size=UDim2.new(1,-4,0,26) b.BackgroundColor3=Color3.fromRGB(25,28,37) b.BorderSizePixel=0 b.Text=""
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
    local l=Instance.new("TextLabel",b) l.Size=UDim2.new(1,-46,1,0) l.Position=UDim2.new(0,8,0,0) l.BackgroundTransparency=1 l.Font=Enum.Font.GothamSemibold l.Text=txt l.TextColor3=Color3.fromRGB(220,224,235) l.TextSize=10 l.TextXAlignment=Enum.TextXAlignment.Left
    local ind=Instance.new("Frame",b) ind.Size=UDim2.new(0,28,0,14) ind.Position=UDim2.new(1,-36,0.5,-7) ind.BackgroundColor3=def and Color3.fromRGB(70,185,115) or Color3.fromRGB(58,63,76)
    Instance.new("UICorner",ind).CornerRadius=UDim.new(1,0)
    local st=def
    b.MouseButton1Click:Connect(function() st=not st ind.BackgroundColor3=st and Color3.fromRGB(70,185,115) or Color3.fromRGB(58,63,76) cb(st) end)
end

local function Button(parent,txt,cb)
    local b=Instance.new("TextButton",parent) b.Size=UDim2.new(1,-4,0,26) b.BackgroundColor3=Color3.fromRGB(45,78,140) b.BorderSizePixel=0 b.Font=Enum.Font.GothamBold b.Text=txt b.TextColor3=Color3.new(1,1,1) b.TextSize=10
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,5)
    b.MouseButton1Click:Connect(cb)
end

local RoomESP,EntESP={},{}
local function ClearRoom(n)
    if RoomESP[n] then for _,v in ipairs(RoomESP[n]) do if v[1] then v[1]:Destroy() end if v[2] then v[2]:Destroy() end end RoomESP[n]=nil end
end
local function AddESP(n,t,txt,col,isCloset,showTxt)
    if not t then return end
    local adornee=t:IsA("BasePart") and t or t:FindFirstChildWhichIsA("BasePart",true) or t
    RoomESP[n]=RoomESP[n] or {}
    local hl=Instance.new("Highlight",Gui) hl.FillColor=col hl.OutlineColor=col hl.FillTransparency=isCloset and 0.8 or 0.6 hl.Adornee=t
    local bb
    if showTxt then
        bb=Instance.new("BillboardGui",Gui) bb.Size=UDim2.new(0,90,0,18) bb.StudsOffset=Vector3.new(0,1.2,0) bb.AlwaysOnTop=true bb.Adornee=adornee
        local lb=Instance.new("TextLabel",bb) lb.Size=UDim2.new(1,0,1,0) lb.BackgroundTransparency=1 lb.Font=Enum.Font.GothamBold lb.Text=txt lb.TextColor3=col lb.TextStrokeTransparency=0.4 lb.TextSize=9
    end
    table.insert(RoomESP[n],{hl,bb})
end
local Items={KeyObtain="Ключ",LeverForGate="Рычаг",LiveHintBook="Книга",LiveBreakerPolePickup="Предохранитель",Crucifix="Распятие",SkeletonKey="Скелет. ключ",Lockpick="Отмычка",Battery="Батарейка",Bandage="Пластырь"}
local FigNames={FigureRig=true,FigureRagdoll=true,Figure=true}

local function TrackFig(obj)
    if not FigNames[obj.Name] then return end
    if EntESP[obj] then
        if EntESP[obj][1] then EntESP[obj][1]:Destroy() end
        if EntESP[obj][2] then EntESP[obj][2]:Destroy() end
        EntESP[obj]=nil
    end
    if not Cfg.ESP_Figure then return end
    task.wait(0.1)
    local part=obj:FindFirstChildWhichIsA("BasePart",true) or obj
    local hl=Instance.new("Highlight",Gui) hl.FillColor=Color3.fromRGB(255,90,0) hl.OutlineColor=Color3.new(1,1,1) hl.FillTransparency=0.35 hl.Adornee=obj
    local bb
    if Cfg.Txt_Figure then
        bb=Instance.new("BillboardGui",Gui) bb.Size=UDim2.new(0,100,0,20) bb.StudsOffset=Vector3.new(0,3.5,0) bb.AlwaysOnTop=true bb.Adornee=part
        local lb=Instance.new("TextLabel",bb) lb.Size=UDim2.new(1,0,1,0) lb.BackgroundTransparency=1 lb.Font=Enum.Font.GothamBold lb.Text="⚠ FIGURE" lb.TextColor3=Color3.fromRGB(255,110,30) lb.TextStrokeTransparency=0.2 lb.TextSize=10
    end
    EntESP[obj]={hl,bb}
    obj.AncestryChanged:Connect(function(_,p) if not p and EntESP[obj] then if hl then hl:Destroy() end if bb then bb:Destroy() end EntESP[obj]=nil end end)
end
--// SAMURAI JACK // FIXED SPEED & ANTICHEAT PATCH
local Players, RunService, RepStorage = game:GetService("Players"), game:GetService("RunService"), game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer
local Ch, Hum, Root

local function GetChar()
    Ch = LP.Character or LP.CharacterAdded:Wait()
    Hum = Ch:FindFirstChild("Humanoid")
    Root = Ch:FindFirstChild("HumanoidRootPart")
    return Ch, Hum, Root
end

-- Ожидание загрузки персонажа, чтобы избежать ресета при старте
task.spawn(function()
    GetChar()
    
    -- 1. Стабильное увеличение скорости (через свойство Humanoid)
    if Hum then
        Hum.WalkSpeed = 40 -- Увеличено с 16 до 40 (безопаснее, чем 50+)
        Hum.JumpPower = 50
    end

    -- 2. Плавное движение (Speed Hack) без резкого телепортации
    local speedHack = 55
    RunService.Heartbeat:Connect(function()
        if not Root or not Hum then return end
        if LP:GetAttribute("SpeedBoostExtra") then
            -- Если в скрипте включен SpeedOn, добавляем бонус
            speedHack = speedHack + LP:GetAttribute("SpeedBoostExtra")
        end
        
        -- Применяем скорость только если мы не в лобби (проверка по позиции или имени родителя)
        if Root.Parent and Root.Parent:IsA("Model") then
            local dir = (Root.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit
            -- Плавное перемещение, чтобы античит не считал это телепортацией
            Root.CFrame = CFrame.new(Root.Position + dir * (speedHack * 0.033))
        end
    end)

    -- 3. Умный обход античита (Anti-Reset)
    local Remotes = RepStorage:FindFirstChild("RemotesFolder") or RepStorage:FindFirstChild("EntityInfo")
    if Remotes then
        -- Отключаем проверку мотора (MotorReplication)
        local Motor = Remotes:FindFirstChild("MotorReplication")
        if Motor then
            Motor:FireServer(-650) -- Сброс проверки
        end
        
        -- Отключаем скримеры и звуки, которые могут вызвать лаг/ресет
        if Remotes:FindFirstChild("Screech") then Remotes.Screech.Name = "Screech_Off" end
        if Remotes:FindFirstChild("A90") then Remotes.A90.Name = "A90_Off" end
        
        print("[SJ Patch] Античит модули отключены.")
    end
end)

-- Продолжение вашего основного кода...

local function RefreshESP()
    local cur=tonumber(LP:GetAttribute("CurrentRoom")) or GameData.LatestRoom.Value
    local valid={[cur]=true,[cur+1]=true,[cur+2]=true}
    for k in pairs(RoomESP) do if not valid[k] then ClearRoom(k) end end
    for r in pairs(valid) do
        ClearRoom(r)
        local m=Rooms:FindFirstChild(tostring(r))
        if m then
            if Cfg.ESP_Door then
                local d=m:FindFirstChild("Door")
                local dp=d and (d:FindFirstChild("Door") or d.PrimaryPart)
                if dp then AddESP(r,dp,"Дверь "..tostring(r+1),Color3.fromRGB(85,230,130),false,Cfg.Txt_Door) end
            end
            for _,o in ipairs(m:GetDescendants()) do
                if FigNames[o.Name] then TrackFig(o)
                elseif Cfg.ESP_Item and Items[o.Name] then AddESP(r,o,Items[o.Name],Color3.fromRGB(255,215,75),false,Cfg.Txt_Item)
                elseif Cfg.ESP_Closet and o.Name=="HidePrompt" and o.Parent then
                    local model=o.Parent:IsA("Model") and o.Parent or o.Parent.Parent
                    AddESP(r,model,"Укрытие",Color3.fromRGB(115,185,255),true,Cfg.Txt_Closet)
                end
            end
        end
    end
end

LP:GetAttributeChangedSignal("CurrentRoom"):Connect(RefreshESP)
Rooms.ChildAdded:Connect(function() task.wait(0.3) RefreshESP() end)

local Alerts={RushMoving={"RUSH","Быстро в шкаф!"},AmbushMoving={"AMBUSH","Прячься (несколько волн)!"},Eyes={"EYES","Не смотри на него!"},Lookman={"EYES","Не смотри на него!"},BackdoorLookman={"LOOKMAN","Отведи камеру!"},BackdoorRush={"BLITZ","Срочно в укрытие!"},A60={"A-60","Срочно в шкаф!"},A120={"A-120","Срочно в шкаф!"},SallyMoving={"SALLY","Выброси ей предмет!"},GloombatSwarm={"GLOOMBATS","Выключи свет!"}}
local function TrackEnt(o)
    if FigNames[o.Name] then TrackFig(o) return end
    local inf=Alerts[o.Name]
    if not inf then return end
    if Cfg.NotifyEnt then Notify("ОПАСНОСТЬ: "..inf[1],inf[2],Color3.fromRGB(255,65,65),6,true) end
    if Cfg.Txt_Ent and not EntESP[o] then
        task.wait(0.1)
        local part=o:IsA("BasePart") and o or o:FindFirstChildWhichIsA("BasePart",true) or o
        local bb=Instance.new("BillboardGui",Gui) bb.Size=UDim2.new(0,100,0,20) bb.StudsOffset=Vector3.new(0,2.5,0) bb.AlwaysOnTop=true bb.Adornee=part
        local lb=Instance.new("TextLabel",bb) lb.Size=UDim2.new(1,0,1,0) lb.BackgroundTransparency=1 lb.Font=Enum.Font.GothamBold lb.Text="⚠ "..inf[1] lb.TextColor3=Color3.fromRGB(255,70,70) lb.TextStrokeTransparency=0.2 lb.TextSize=10
        EntESP[o]={nil,bb}
        o.AncestryChanged:Connect(function(_,p) if not p and EntESP[o] then bb:Destroy() EntESP[o]=nil end end)
    end
end
Workspace.ChildAdded:Connect(function(c) TrackEnt(c) end)
for _,c in ipairs(Workspace:GetChildren()) do TrackEnt(c) end

local function ApplySoap(obj)
    if obj:IsA("BasePart") then obj.Material=Enum.Material.SmoothPlastic obj.Reflectance=0
    elseif obj:IsA("Decal") or obj:IsA("Texture") then obj.Transparency=1 end
end
--// INFO
LabelBox(PageInfo,"Автор: Samurai Jack",Color3.fromRGB(110,175,255))
LabelBox(PageInfo,"Статус: Private Script v5.3",Color3.fromRGB(95,235,140))
local RoomInfoLbl=LabelBox(PageInfo,"Этаж: "..tostring(GameData.Floor.Value).." | Комната: 0")
Button(PageInfo,"Выгрузить скрипт (Close UI)",function() Gui:Destroy() end)

--// MAIN
Toggle(PageMain,"Мягкое ночное зрение",Cfg.Fullbright,function(v) Cfg.Fullbright=v end)
Toggle(PageMain,"Убрать туман (No Fog)",Cfg.NoFog,function(v) Cfg.NoFog=v end)
Toggle(PageMain,"Убрать тряску (No Shake)",Cfg.NoShake,function(v) Cfg.NoShake=v end)
Toggle(PageMain,"Убрать скримеры",Cfg.NoJumpscare,function(v)
    Cfg.NoJumpscare=v
    local mui=LP:FindFirstChild("PlayerGui") and LP.PlayerGui:FindFirstChild("MainUI")
    if mui and mui:FindFirstChild("Jumpscare") then mui.Jumpscare.Visible=not v end
end)
Toggle(PageMain,"Мыльные текстуры (FPS)",Cfg.FPSBoost,function(v)
    Cfg.FPSBoost=v
    if v then for _,o in ipairs(Workspace:GetDescendants()) do ApplySoap(o) end end
end)
Toggle(PageMain,"Включить ускорение",Cfg.SpeedOn,function(v) Cfg.SpeedOn=v end)
do
    local f=Instance.new("Frame",PageMain) f.Size=UDim2.new(1,-4,0,26) f.BackgroundColor3=Color3.fromRGB(25,28,37) f.BorderSizePixel=0
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,5)
    local l=Instance.new("TextLabel",f) l.Size=UDim2.new(1,-80,1,0) l.Position=UDim2.new(0,8,0,0) l.BackgroundTransparency=1 l.Font=Enum.Font.GothamSemibold l.Text="Скорость (макс +6): +"..Cfg.SpeedAdd l.TextColor3=Color3.fromRGB(220,224,235) l.TextSize=10 l.TextXAlignment=Enum.TextXAlignment.Left
    local m=Instance.new("TextButton",f) m.Size=UDim2.new(0,24,0,20) m.Position=UDim2.new(1,-56,0.5,-10) m.BackgroundColor3=Color3.fromRGB(45,50,65) m.Font=Enum.Font.GothamBold m.Text="-" m.TextColor3=Color3.new(1,1,1) m.TextSize=12
    Instance.new("UICorner",m).CornerRadius=UDim.new(0,4)
    local p=Instance.new("TextButton",f) p.Size=UDim2.new(0,24,0,20) p.Position=UDim2.new(1,-28,0.5,-10) p.BackgroundColor3=Color3.fromRGB(45,50,65) p.Font=Enum.Font.GothamBold p.Text="+" p.TextColor3=Color3.new(1,1,1) p.TextSize=12
    Instance.new("UICorner",p).CornerRadius=UDim.new(0,4)
    m.MouseButton1Click:Connect(function() Cfg.SpeedAdd=math.max(0,Cfg.SpeedAdd-1) l.Text="Скорость (макс +6): +"..Cfg.SpeedAdd end)
    p.MouseButton1Click:Connect(function() Cfg.SpeedAdd=math.min(10,Cfg.SpeedAdd+1) l.Text="Скорость (макс +10): +"..Cfg.SpeedAdd end)
end
Toggle(PageMain,"Мгновенное нажатие E",Cfg.InstantE,function(v) Cfg.InstantE=v end)
Toggle(PageMain,"Авто-сбор золота и лута",Cfg.AutoLoot,function(v) Cfg.AutoLoot=v end)

--// VISUALS (Включение самих ESP)
Toggle(PageVis,"Уведомления о монстрах",Cfg.NotifyEnt,function(v) Cfg.NotifyEnt=v end)
Toggle(PageVis,"ESP: Двери (3 вперед)",Cfg.ESP_Door,function(v) Cfg.ESP_Door=v RefreshESP() end)
Toggle(PageVis,"ESP: Ключи, книги, рычаги",Cfg.ESP_Item,function(v) Cfg.ESP_Item=v RefreshESP() end)
Toggle(PageVis,"ESP: Шкафы и укрытия",Cfg.ESP_Closet,function(v) Cfg.ESP_Closet=v RefreshESP() end)
Toggle(PageVis,"ESP: Фигура (50/100 комн.)",Cfg.ESP_Figure,function(v) Cfg.ESP_Figure=v RefreshESP() end)
Toggle(PageVis,"Изменить угол обзора (FOV)",Cfg.FOVOn,function(v)
    Cfg.FOVOn=v
    if not v and Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView=70 end
end)
do
    local f=Instance.new("Frame",PageVis) f.Size=UDim2.new(1,-4,0,26) f.BackgroundColor3=Color3.fromRGB(25,28,37) f.BorderSizePixel=0
    Instance.new("UICorner",f).CornerRadius=UDim.new(0,5)
    local l=Instance.new("TextLabel",f) l.Size=UDim2.new(1,-80,1,0) l.Position=UDim2.new(0,8,0,0) l.BackgroundTransparency=1 l.Font=Enum.Font.GothamSemibold l.Text="Угол обзора (FOV): "..Cfg.FOV l.TextColor3=Color3.fromRGB(220,224,235) l.TextSize=10 l.TextXAlignment=Enum.TextXAlignment.Left
    local m=Instance.new("TextButton",f) m.Size=UDim2.new(0,24,0,20) m.Position=UDim2.new(1,-56,0.5,-10) m.BackgroundColor3=Color3.fromRGB(45,50,65) m.Font=Enum.Font.GothamBold m.Text="-" m.TextColor3=Color3.new(1,1,1) m.TextSize=12
    Instance.new("UICorner",m).CornerRadius=UDim.new(0,4)
    local p=Instance.new("TextButton",f) p.Size=UDim2.new(0,24,0,20) p.Position=UDim2.new(1,-28,0.5,-10) p.BackgroundColor3=Color3.fromRGB(45,50,65) p.Font=Enum.Font.GothamBold p.Text="+" p.TextColor3=Color3.new(1,1,1) p.TextSize=12
    Instance.new("UICorner",p).CornerRadius=UDim.new(0,4)
    m.MouseButton1Click:Connect(function() Cfg.FOV=math.max(70,Cfg.FOV-5) l.Text="Угол обзора (FOV): "..Cfg.FOV end)
    p.MouseButton1Click:Connect(function() Cfg.FOV=math.min(120,Cfg.FOV+5) l.Text="Угол обзора (FOV): "..Cfg.FOV end)
end

--// ESP SET (Настройка текста для каждого ESP отдельно)
Toggle(PageEspSet,"Текст: Двери",Cfg.Txt_Door,function(v) Cfg.Txt_Door=v RefreshESP() end)
Toggle(PageEspSet,"Текст: Ключи и предметы",Cfg.Txt_Item,function(v) Cfg.Txt_Item=v RefreshESP() end)
Toggle(PageEspSet,"Текст: Шкафы и укрытия",Cfg.Txt_Closet,function(v) Cfg.Txt_Closet=v RefreshESP() end)
Toggle(PageEspSet,"Текст: Фигура",Cfg.Txt_Figure,function(v) Cfg.Txt_Figure=v RefreshESP() end)
Toggle(PageEspSet,"Текст: Монстры (Rush/Ambush)",Cfg.Txt_Ent,function(v) Cfg.Txt_Ent=v end)

--// EXPLOITS
Toggle(PageExp,"Беск. отмычки / Скелет. ключ",Cfg.InfLockpick,function(v) Cfg.InfLockpick=v end)
Toggle(PageExp,"Анти-Eyes и Lookman (Фикс)",Cfg.AntiEyes,function(v) Cfg.AntiEyes=v end)
Toggle(PageExp,"Авто-проход щитка (100 комн.)",Cfg.AutoBreaker,function(v) Cfg.AutoBreaker=v end)
Toggle(PageExp,"Анти-Screech",Cfg.AntiScreech,function(v)
    if Remotes and Remotes:FindFirstChild("Screech") then Remotes.Screech.Name=v and "Screech_Off" or "Screech" end
end)
Toggle(PageExp,"Анти-A90",Cfg.AntiA90,function(v)
    if Remotes and Remotes:FindFirstChild("A90") then Remotes.A90.Name=v and "A90_Off" or "A90" end
end)
Button(PageExp,"Показать код Библиотеки (50)",function()
    local ch=LP.Character
    local p=(ch and (ch:FindFirstChild("LibraryHintPaper") or ch:FindFirstChild("LibraryHintPaperHard"))) or LP.Backpack:FindFirstChild("LibraryHintPaper") or LP.Backpack:FindFirstChild("LibraryHintPaperHard")
    if not p or not p:FindFirstChild("UI") then Notify("Библиотека","Сначала возьми листок со стола!",Color3.fromRGB(255,185,60),4,false) return end
    local code={"_","_","_","_","_"}
    for _,h in ipairs(LP.PlayerGui.PermUI.Hints:GetChildren()) do
        for _,s in ipairs(p.UI:GetChildren()) do
            if h:IsA("ImageLabel") and s:IsA("ImageLabel") and h.ImageRectOffset==s.ImageRectOffset then
                local i=tonumber(s.Name) if i and code[i] then code[i]=h.TextLabel.Text end
            end
        end
    end
    Notify("Код Библиотеки","Код: "..table.concat(code," "),Color3.fromRGB(95,235,140),8,true)
end)

PPS.PromptTriggered:Connect(function(prompt,plr)
    if plr==LP and Cfg.InfLockpick and Remotes and Remotes:FindFirstChild("DropItem") then
        local ch=LP.Character
        local tool=ch and (ch:FindFirstChild("Lockpick") or ch:FindFirstChild("SkeletonKey"))
        if tool and (prompt.Name=="UnlockPrompt" or prompt.Parent.Name:find("Lock") or prompt.Parent.Name:find("Chest")) then
            Remotes.DropItem:FireServer(tool)
        end
    end
end)

Workspace.DescendantAdded:Connect(function(o) if Cfg.FPSBoost then ApplySoap(o) end end)

local Light=Instance.new("PointLight") Light.Brightness=1.1 Light.Range=55 Light.Shadows=false Light.Color=Color3.fromRGB(235,240,255) Light.Enabled=false
RunService.RenderStepped:Connect(function()
    local ch=LP.Character
    local rt=ch and ch:FindFirstChild("HumanoidRootPart")
    local hum=ch and ch:FindFirstChildOfClass("Humanoid")
    local cur=tonumber(LP:GetAttribute("CurrentRoom")) or GameData.LatestRoom.Value
    RoomInfoLbl.Text="Этаж: "..tostring(GameData.Floor.Value).." | Комната: "..tostring(cur)

    if Cfg.Fullbright then
        Lighting.Brightness=1.6 Lighting.ClockTime=14 Lighting.GlobalShadows=false Lighting.Ambient=Color3.fromRGB(115,115,115) Lighting.OutdoorAmbient=Color3.fromRGB(115,115,115)
        for _,v in ipairs(Lighting:GetChildren()) do if v:IsA("ColorCorrectionEffect") then v.Enabled=false end end
        if rt then Light.Parent=rt Light.Enabled=true end
    else Light.Enabled=false end

    if Cfg.NoFog then
        Lighting.FogEnd=100000
        for _,v in ipairs(Lighting:GetChildren()) do if v:IsA("Atmosphere") then v.Density=0 end end
    end
    if Cfg.NoShake and hum then hum.CameraOffset=Vector3.zero end
        if Cfg.FOVOn and Workspace.CurrentCamera then Workspace.CurrentCamera.FieldOfView=Cfg.FOV end
    if ch then ch:SetAttribute("SpeedBoostExtra", Cfg.SpeedOn and Cfg.SpeedAdd or 0) end

    if Cfg.AntiEyes and Remotes and Remotes:FindFirstChild("MotorReplication") then
        if Workspace:FindFirstChild("Eyes") or Workspace:FindFirstChild("Lookman") or Workspace:FindFirstChild("BackdoorLookman") then
            Remotes.MotorReplication:FireServer(-650)
        end
    end
end)
-- Вставь этот блок здесь:
local ch = game.Players.LocalPlayer.Character
if ch and ch:FindFirstChild("Humanoid") then
    local hum = ch.Humanoid
    hum.WalkSpeed = 50 -- Скорость увеличена
end

local root = ch:FindFirstChild("HumanoidRootPart")
if root then
    local speed = 50
    game:GetService("RunService").RenderStepped:Connect(function()
        local vel = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z) * speed
        root.CFrame = CFrame.new(root.Position) * CFrame.new(vel * 0.05, 0, 0)
    end)
end

local anti = game:GetService("ReplicatedStorage"):FindFirstChild("RemotesFolder") or game:GetService("ReplicatedStorage"):FindFirstChild("EntityInfo")
if anti then
    for _, v in ipairs(anti:GetChildren()) do
        if v:IsA("RemoteEvent") then
            v:FireServer()
        end
    end
end

task.spawn(function()
    while task.wait(0.2) do
        local ch=LP.Character
        local rt=ch and ch:FindFirstChild("HumanoidRootPart")
        if not rt then continue end
        local cur=tonumber(LP:GetAttribute("CurrentRoom")) or GameData.LatestRoom.Value

        if Cfg.AutoBreaker and cur==100 and Remotes and Remotes:FindFirstChild("EBF") then
            pcall(function() Remotes.EBF:FireServer() end)
        end

        if not Cfg.InstantE and not Cfg.AutoLoot then continue end
        for r=cur-1,cur+1 do
            local m=Rooms:FindFirstChild(tostring(r))
            if m then
                for _,p in ipairs(m:GetDescendants()) do
                    if p:IsA("ProximityPrompt") and p.Enabled then
                        if Cfg.InstantE then p.HoldDuration=0 end
                        if Cfg.AutoLoot and fireproximityprompt then
                            local par=p.Parent
                            local pos=par:IsA("BasePart") and par.Position or (par:IsA("Model") and par:GetPivot().Position)
                            if pos and (rt.Position-pos).Magnitude<=p.MaxActivationDistance and (par.Name=="GoldPile" or Items[par.Name]) then
                                fireproximityprompt(p)
                            end
                        end
                    end
                end
            end
        end
    end
end)

RefreshESP()
Notify("Samurai Jack // Private","v5.3 загружен! Скорость переделана.",Color3.fromRGB(110,175,255),5,true)
