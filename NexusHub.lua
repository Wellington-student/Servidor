-- NEXUS HUB | Blox Fruits UI shell
-- Executor-compatible Luau interface. UI controls are local preferences only.
-- No raid automation, teleport, attack injection, damage manipulation, or server exploits.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local guiParent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

pcall(function()
    local old = guiParent:FindFirstChild("NexusHub")
    if old then old:Destroy() end
end)

local C = {
    bg = Color3.fromRGB(13,18,27), panel = Color3.fromRGB(22,30,43),
    panel2 = Color3.fromRGB(29,41,57), border = Color3.fromRGB(43,59,77),
    cyan = Color3.fromRGB(70,204,235), cyanDark = Color3.fromRGB(35,117,145),
    text = Color3.fromRGB(235,243,250), muted = Color3.fromRGB(137,155,174),
    green = Color3.fromRGB(85,210,151), red = Color3.fromRGB(235,105,119)
}
local function new(class, props, parent)
    local o = Instance.new(class)
    for k,v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end
local function round(o, n) new("UICorner", {CornerRadius=UDim.new(0,n or 8)}, o) end
local function outline(o)
    new("UIStroke", {Color=C.border, Thickness=1}, o)
end
local function label(parent, text, pos, size, font, color, textSize)
    return new("TextLabel", {
        Position=pos, Size=size, BackgroundTransparency=1, Text=text,
        TextXAlignment=Enum.TextXAlignment.Left, TextYAlignment=Enum.TextYAlignment.Center,
        Font=font or Enum.Font.Gotham, TextSize=textSize or 11,
        TextColor3=color or C.text
    }, parent)
end
local gui = new("ScreenGui", {Name="NexusHub", ResetOnSpawn=false, ZIndexBehavior=Enum.ZIndexBehavior.Sibling}, guiParent)
local main = new("Frame", {Size=UDim2.fromOffset(770,510), Position=UDim2.new(.5,-385,.5,-255), BackgroundColor3=C.bg, BorderSizePixel=0, ClipsDescendants=true}, gui)
round(main,14) outline(main)
local top = new("Frame", {Size=UDim2.new(1,0,0,62), BackgroundColor3=C.bg, BorderSizePixel=0}, main)
local logo = new("Frame", {Position=UDim2.fromOffset(17,13), Size=UDim2.fromOffset(36,36), BackgroundColor3=C.cyan, BorderSizePixel=0}, top)
round(logo,9)
local mark = label(logo,"N",UDim2.fromScale(0,0),UDim2.fromScale(1,1),Enum.Font.GothamBlack,C.bg,21)
mark.TextXAlignment=Enum.TextXAlignment.Center
label(top,"NEXUS HUB",UDim2.fromOffset(63,10),UDim2.fromOffset(220,25),Enum.Font.GothamBold,C.text,17)
label(top,"BLOX FRUITS  /  EXECUTOR EDITION",UDim2.fromOffset(64,34),UDim2.fromOffset(250,15),Enum.Font.GothamMedium,C.muted,9)
local status = new("TextLabel", {Position=UDim2.new(1,-147,0,18), Size=UDim2.fromOffset(94,25), BackgroundColor3=Color3.fromRGB(24,53,49), Text="● UI READY", Font=Enum.Font.GothamSemibold, TextSize=9, TextColor3=C.green}, top)
round(status,12)
local minBtn = new("TextButton", {Position=UDim2.new(1,-48,0,17), Size=UDim2.fromOffset(28,28), BackgroundColor3=C.panel2, Text="—", Font=Enum.Font.GothamBold, TextSize=16, TextColor3=C.text, AutoButtonColor=false}, top)
round(minBtn,8)
local closeBtn = new("TextButton", {Position=UDim2.new(1,-14,0,17), Size=UDim2.fromOffset(28,28), BackgroundColor3=Color3.fromRGB(62,35,45), Text="×", Font=Enum.Font.GothamBold, TextSize=18, TextColor3=C.red, AutoButtonColor=false}, top)
round(closeBtn,8)
new("Frame", {Position=UDim2.fromOffset(0,61), Size=UDim2.new(1,0,0,1), BackgroundColor3=C.border, BorderSizePixel=0}, main)

local side = new("Frame", {Position=UDim2.fromOffset(14,77), Size=UDim2.new(0,165,1,-92), BackgroundColor3=C.panel, BorderSizePixel=0}, main)
round(side,11)
label(side,"WORKSPACE",UDim2.fromOffset(13,9),UDim2.fromOffset(130,18),Enum.Font.GothamBold,C.muted,9)
local nav = new("Frame", {Position=UDim2.fromOffset(8,35), Size=UDim2.new(1,-16,1,-43), BackgroundTransparency=1}, side)
new("UIListLayout", {Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder}, nav)

local body = new("Frame", {Position=UDim2.fromOffset(193,77), Size=UDim2.new(1,-207,1,-92), BackgroundTransparency=1}, main)
local title = label(body,"Dungeon",UDim2.fromOffset(0,0),UDim2.new(1,0,0,30),Enum.Font.GothamBold,C.text,23)
local subtitle = label(body,"Raid controls and session overview",UDim2.fromOffset(0,31),UDim2.new(1,0,0,19),Enum.Font.Gotham,C.muted,10)
local tabs = new("Frame", {Position=UDim2.fromOffset(0,58), Size=UDim2.new(1,0,0,31), BackgroundTransparency=1}, body)
local page = new("ScrollingFrame", {Position=UDim2.fromOffset(0,98), Size=UDim2.new(1,0,1,-98), BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=3, ScrollBarImageColor3=C.cyan, CanvasSize=UDim2.new()}, body)
local layout = new("UIListLayout", {Padding=UDim.new(0,9), SortOrder=Enum.SortOrder.LayoutOrder}, page)
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() page.CanvasSize=UDim2.fromOffset(0,layout.AbsoluteContentSize.Y+10) end)

local sections = {
    Dungeon={"Overview","Automation","Checklist"},
    Leviathan={"Overview","Automation","Preparation"},
    Combat={"NPC","Boss","Combo"},
    Character={"Overview","Movement","Display"},
    Locations={"Bookmarks","Routes","Notes"},
    Settings={"General","Appearance","Config"}
}
local descriptions = {
    Dungeon="Raid preferences and session checklist",
    Leviathan="Event preparation and tracking notes",
    Combat="Target preferences and combo planning",
    Character="Character information and display preferences",
    Locations="Saved place names and route notes",
    Settings="Hub behavior and visual preferences"
}
local values, navButtons, tabButtons = {}, {}, {}
local current, currentTab = "Dungeon", {}

local function clearPage()
    for _,v in ipairs(page:GetChildren()) do if not v:IsA("UIListLayout") then v:Destroy() end end
end
local function card(head, desc)
    local f=new("Frame",{Size=UDim2.new(1,-4,0,72),BackgroundColor3=C.panel,BorderSizePixel=0},page)
    round(f,9) outline(f)
    label(f,head,UDim2.fromOffset(13,8),UDim2.new(1,-25,0,18),Enum.Font.GothamBold,C.text,10)
    local d=label(f,desc,UDim2.fromOffset(13,29),UDim2.new(1,-25,0,34),Enum.Font.Gotham,C.muted,10)
    d.TextWrapped=true
end
local function toggle(text,key,default)
    local f=new("Frame",{Size=UDim2.new(1,-4,0,43),BackgroundColor3=C.panel,BorderSizePixel=0},page)
    round(f,8) outline(f)
    label(f,text,UDim2.fromOffset(13,0),UDim2.new(1,-78,1,0),Enum.Font.GothamMedium,C.text,10)
    local on=values[key]; if on==nil then on=default or false end
    local b=new("TextButton",{Position=UDim2.new(1,-55,0,10),Size=UDim2.fromOffset(42,23),BackgroundColor3=on and C.cyanDark or C.panel2,Text=on and "ON" or "OFF",Font=Enum.Font.GothamBold,TextSize=9,TextColor3=on and C.cyan or C.muted,AutoButtonColor=false},f)
    round(b,7)
    b.MouseButton1Click:Connect(function()
        on=not on; values[key]=on; b.Text=on and "ON" or "OFF"
        b.BackgroundColor3=on and C.cyanDark or C.panel2; b.TextColor3=on and C.cyan or C.muted
    end)
end
local function dropdown(text,key,items,default)
    local f=new("Frame",{Size=UDim2.new(1,-4,0,45),BackgroundColor3=C.panel,BorderSizePixel=0},page)
    round(f,8) outline(f)
    label(f,text,UDim2.fromOffset(13,0),UDim2.new(.5,-10,1,0),Enum.Font.GothamMedium,C.text,10)
    local index=values[key] or default or 1
    local b=new("TextButton",{Position=UDim2.new(1,-150,0,7),Size=UDim2.fromOffset(138,31),BackgroundColor3=C.panel2,Text=items[index].."  ▾",Font=Enum.Font.GothamMedium,TextSize=9,TextColor3=C.cyan,AutoButtonColor=false},f)
    round(b,7)
    b.MouseButton1Click:Connect(function()
        index=index%#items+1; values[key]=index; b.Text=items[index].."  ▾"
    end)
end
local function slider(text,key,lo,hi,default)
    local f=new("Frame",{Size=UDim2.new(1,-4,0,62),BackgroundColor3=C.panel,BorderSizePixel=0},page)
    round(f,8) outline(f)
    label(f,text,UDim2.fromOffset(13,5),UDim2.new(1,-70,0,17),Enum.Font.GothamMedium,C.text,10)
    local val=values[key] or default
    local num=label(f,tostring(val),UDim2.new(1,-53,0,5),UDim2.fromOffset(40,17),Enum.Font.GothamBold,C.cyan,10)
    num.TextXAlignment=Enum.TextXAlignment.Right
    local track=new("TextButton",{Position=UDim2.fromOffset(13,37),Size=UDim2.new(1,-26,0,7),BackgroundColor3=C.panel2,Text="",AutoButtonColor=false},f)
    round(track,4)
    local fill=new("Frame",{Size=UDim2.new((val-lo)/(hi-lo),0,1,0),BackgroundColor3=C.cyan,BorderSizePixel=0},track)
    round(fill,4)
    track.MouseButton1Click:Connect(function()
        val=val+1; if val>hi then val=lo end; values[key]=val; num.Text=tostring(val)
        fill.Size=UDim2.new((val-lo)/(hi-lo),0,1,0)
    end)
end

local function renderInner(name, tab)
    currentTab[name]=tab; current=name; title.Text=name; subtitle.Text=descriptions[name]
    clearPage()
    if name=="Dungeon" and tab=="Overview" then
        card("DUNGEON OVERVIEW","Painel local para organizar a sessão. Nenhuma ação é enviada ao servidor do jogo.")
        toggle("Show raid checklist","d_check",true)
        dropdown("Preferred difficulty","d_diff",{"Normal","Hard"},2)
    elseif name=="Dungeon" and tab=="Automation" then
        card("AUTOMATION PREFERENCES","Esses controles salvam preferências visuais; não iniciam raids nem controlam o personagem.")
        toggle("Show auto-start reminder","d_start",true)
        toggle("Show combat reminder","d_combat",true)
        slider("Reminder interval","d_interval",1,10,3)
    elseif name=="Dungeon" and tab=="Checklist" then
        card("RAID CHECKLIST","Marque os itens conforme prepara sua própria raid.")
        for _,s in ipairs({"Equip your preferred fruit","Prepare fragments","Check your party","Review raid objective"}) do toggle(s,"d_"..s,false) end
    elseif name=="Leviathan" and tab=="Overview" then
        card("LEVIATHAN TRACKER","Acompanhamento manual e notas locais; não detecta eventos automaticamente.")
        toggle("Show event checklist","l_check",true)
        toggle("Show party reminders","l_party",true)
    elseif name=="Leviathan" and tab=="Automation" then
        card("EVENT PREFERENCES","Lembretes locais, sem automação de servidor ou movimentação.")
        toggle("Preparation reminder","l_prepare",true)
        toggle("Reward reminder","l_reward",true)
        dropdown("Party note","l_size",{"Solo","Small party","Full party"},3)
    elseif name=="Leviathan" and tab=="Preparation" then
        card("PREPARATION","Checklist manual para organizar a sessão.")
        for _,s in ipairs({"Crew ready","Equipment checked","Boat plan ready","Objective reviewed"}) do toggle(s,"lp_"..s,false) end
    elseif name=="Combat" and tab=="NPC" then
        card("NPC TARGET NOTES","Preferências para organizar seus alvos; não injeta ataques.")
        toggle("Show NPC notes","c_npc",true)
        dropdown("Priority","c_npctype",{"Nearest","Strongest","Quest target"},1)
    elseif name=="Combat" and tab=="Boss" then
        card("BOSS TARGET NOTES","Planeje seus encontros sem alterar dano ou vida dos NPCs.")
        toggle("Show boss checklist","c_boss",true)
        dropdown("Boss priority","c_bossprio",{"Quest boss","Nearest boss","Custom"},1)
    elseif name=="Combat" and tab=="Combo" then
        card("COMBO PLANNER","Monte uma sequência de referência. O planejador não executa habilidades.")
        dropdown("First ability","combo1",{"Z","X","C","V","F"},1)
        dropdown("Second ability","combo2",{"Z","X","C","V","F"},2)
        dropdown("Third ability","combo3",{"Z","X","C","V","F"},3)
    elseif name=="Character" and tab=="Overview" then
        card("CHARACTER PANEL","Espaço reservado para informações locais do personagem.")
        toggle("Show status reminders","ch_status",true)
        toggle("Compact character panel","ch_compact",false)
    elseif name=="Character" and tab=="Movement" then
        card("MOVEMENT PREFERENCES","Valores de referência locais; não alteram a velocidade do personagem.")
        slider("Preferred walk-speed note","ch_walk",8,32,16)
        slider("Preferred jump note","ch_jump",25,100,50)
    elseif name=="Character" and tab=="Display" then
        card("DISPLAY","Ajustes de apresentação da interface.")
        toggle("Show health reminder","ch_health",true)
        toggle("Show level reminder","ch_level",true)
    elseif name=="Locations" and tab=="Bookmarks" then
        card("LOCATION BOOKMARKS","Anote lugares para consultar depois. Sem teleporte automático.")
        dropdown("Sea","loc_sea",{"First Sea","Second Sea","Third Sea"},3)
    elseif name=="Locations" and tab=="Routes" then
        card("ROUTE NOTES","Organize manualmente o percurso desejado.")
        toggle("Show route reminders","loc_route",true)
        slider("Route reminder count","loc_count",1,10,3)
    elseif name=="Locations" and tab=="Notes" then
        card("TRAVEL NOTES","Use suas anotações para registrar objetivos e pontos de interesse.")
        toggle("Show saved notes panel","loc_notes",true)
    elseif name=="Settings" and tab=="General" then
        toggle("Reduce interface animations","s_motion",false)
        toggle("Show status indicator","s_status",true)
        toggle("RightShift visibility shortcut","s_hotkey",true)
    elseif name=="Settings" and tab=="Appearance" then
        slider("Interface scale preference","s_scale",80,120,100)
        slider("Transparency preference","s_trans",0,30,0)
        toggle("Cyan highlights","s_cyan",true)
    elseif name=="Settings" and tab=="Config" then
        card("CONFIGURATION","As preferências ficam em memória até o script ser encerrado.")
        local reset=new("TextButton",{Size=UDim2.new(1,-4,0,40),BackgroundColor3=Color3.fromRGB(62,35,45),Text="RESET LOCAL SETTINGS",Font=Enum.Font.GothamBold,TextSize=10,TextColor3=C.red,AutoButtonColor=false},page)
        round(reset,8)
        reset.MouseButton1Click:Connect(function() table.clear(values); renderInner("Settings","Config") end)
    end
    for tabName,b in pairs(tabButtons) do
        local active=tabName==tab
        b.BackgroundColor3=active and Color3.fromRGB(34,63,79) or C.panel
        b.TextColor3=active and C.cyan or C.muted
    end
    page.CanvasPosition=Vector2.new(0,0)
end

local function render(name)
    current=name
    for _,v in ipairs(tabs:GetChildren()) do v:Destroy() end
    table.clear(tabButtons)
    local items=sections[name]
    local width=math.floor((body.AbsoluteSize.X-(#items-1)*6)/#items)
    for i,tabName in ipairs(items) do
        local b=new("TextButton",{Position=UDim2.fromOffset((i-1)*(width+6),0),Size=UDim2.fromOffset(width,29),BackgroundColor3=C.panel,Text=tabName,Font=Enum.Font.GothamSemibold,TextSize=9,TextColor3=C.muted,AutoButtonColor=false},tabs)
        round(b,7) outline(b); tabButtons[tabName]=b
        b.MouseButton1Click:Connect(function() renderInner(name,tabName) end)
    end
    for navName,b in pairs(navButtons) do
        local active=navName==name
        b.BackgroundColor3=active and Color3.fromRGB(34,63,79) or C.panel
        b.TextColor3=active and C.cyan or C.muted
    end
    renderInner(name,currentTab[name] or items[1])
end

for i,name in ipairs({"Dungeon","Leviathan","Combat","Character","Locations","Settings"}) do
    local b=new("TextButton",{Size=UDim2.new(1,0,0,38),BackgroundColor3=C.panel,Text="   "..name,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.GothamMedium,TextSize=11,TextColor3=C.muted,AutoButtonColor=false,LayoutOrder=i},nav)
    round(b,8); navButtons[name]=b
    b.MouseButton1Click:Connect(function() render(name) end)
end

local dragging, dragStart, startPos
top.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 then
        dragging=true; dragStart=input.Position; startPos=main.Position
        input.Changed:Connect(function() if input.UserInputState==Enum.UserInputState.End then dragging=false end end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType==Enum.UserInputType.MouseMovement then
        local d=input.Position-dragStart
        main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
    end
end)
local minimized=false
minBtn.MouseButton1Click:Connect(function()
    minimized=not minimized; side.Visible=not minimized; body.Visible=not minimized
    main.Size=minimized and UDim2.fromOffset(770,62) or UDim2.fromOffset(770,510)
    minBtn.Text=minimized and "+" or "—"
end)
closeBtn.MouseButton1Click:Connect(function() gui:Destroy() end)
UIS.InputBegan:Connect(function(input,processed)
    if not processed and input.KeyCode==Enum.KeyCode.RightShift then main.Visible=not main.Visible end
end)
render("Dungeon")
print("[NEXUS HUB] UI loaded. RightShift toggles visibility.")
