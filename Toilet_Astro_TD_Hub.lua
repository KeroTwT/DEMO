-- Kero | Aether Tower Defense | WindUI local test
if not game:IsLoaded() then game.Loaded:Wait() end
if game.PlaceId~=77316609620504 and game.PlaceId~=95692685016945 then return end
local source=[=============================[
-- KERO_EXECUTOR_GATE_V1: one startup identity check; no sUNC benchmark.
do
 local executor = ""
 local identify = identifyexecutor or getexecutorname
 if type(identify) == "function" then
  local ok, value = pcall(identify)
  if ok and type(value) == "string" then executor = value:lower() end
 end
 local blocked = executor:match("%f[%a]xeno%f[%A]") or executor:match("%f[%a]solara%f[%A]")
 if blocked then
  print("[KERO HUB] Stop Using Xeno And Solara Baka")
  pcall(function()


local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local parent = player:WaitForChild("PlayerGui")
local name = "KeroExecutorNoticePreview"
local old = parent:FindFirstChild(name)
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = name
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 10000
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local function create(class, properties, container)
    local item = Instance.new(class)
    for key, value in pairs(properties) do item[key] = value end
    item.Parent = container
    return item
end
local overlay = create("Frame", {
    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(5, 6, 12),
    BackgroundTransparency = 0.3, BorderSizePixel = 0,
}, gui)
local camera = workspace.CurrentCamera
local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
local panel = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(440, 360), BackgroundColor3 = Color3.fromRGB(21, 20, 32),
    BorderSizePixel = 0,
}, overlay)
create("UICorner", {CornerRadius = UDim.new(0, 22)}, panel)
create("UIGradient", {Color = ColorSequence.new(Color3.fromRGB(31, 27, 48), Color3.fromRGB(15, 16, 25)), Rotation = 65}, panel)
create("UIStroke", {Color = Color3.fromRGB(150, 128, 208), Thickness = 1, Transparency = 0.65}, panel)
local scale = create("UIScale", {Scale = 1}, panel)
local function fit()
    local view = camera and camera.ViewportSize or viewport
    return math.min(1, (view.X - 32) / 440, (view.Y - 32) / 360)
end
local function text(container, value, x, y, w, h, size, color, font, alignment)
    return create("TextLabel", {
        BackgroundTransparency = 1, Position = UDim2.fromOffset(x, y),
        Size = UDim2.fromOffset(w, h), Text = value, TextColor3 = color,
        TextSize = size, Font = font or Enum.Font.Gotham,
        TextWrapped = true, TextXAlignment = alignment or Enum.TextXAlignment.Center,
    }, container)
end
text(panel, "K E R O   H U B", 28, 21, 220, 22, 12, Color3.fromRGB(198, 178, 246), Enum.Font.GothamBold, Enum.TextXAlignment.Left)
local badge = create("Frame", {Position = UDim2.fromOffset(319, 23), Size = UDim2.fromOffset(93, 21), BackgroundColor3 = Color3.fromRGB(54, 36, 46), BorderSizePixel = 0}, panel)
create("UICorner", {CornerRadius = UDim.new(1, 0)}, badge)
text(badge, "UNSUPPORTED", 0, 0, 93, 21, 9, Color3.fromRGB(249, 166, 179), Enum.Font.GothamBold)
local divider = create("Frame", {Position = UDim2.fromOffset(28, 58), Size = UDim2.fromOffset(384, 1), BackgroundColor3 = Color3.fromRGB(127, 112, 157), BackgroundTransparency = 0.8, BorderSizePixel = 0}, panel)
local halo = create("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 81), Size = UDim2.fromOffset(68, 68), BackgroundColor3 = Color3.fromRGB(147, 96, 236), BackgroundTransparency = 0.92, BorderSizePixel = 0}, panel)
create("UICorner", {CornerRadius = UDim.new(1, 0)}, halo)
local icon = create("Frame", {Position = UDim2.fromOffset(8, 8), Size = UDim2.fromOffset(52, 52), BackgroundColor3 = Color3.fromRGB(53, 38, 78), BorderSizePixel = 0}, halo)
create("UICorner", {CornerRadius = UDim.new(0, 17)}, icon)
create("UIStroke", {Color = Color3.fromRGB(168, 121, 249), Transparency = 0.55, Thickness = 1}, icon)
text(icon, "!", 0, 0, 52, 52, 32, Color3.fromRGB(212, 186, 255), Enum.Font.GothamBold)
text(panel, "Stop Using Xeno And Solara", 24, 169, 392, 32, 23, Color3.fromRGB(248, 245, 255), Enum.Font.GothamBold)
text(panel, "Baka!", 24, 202, 392, 31, 26, Color3.fromRGB(188, 149, 255), Enum.Font.GothamBold)
text(panel, "Please use a supported executor.", 24, 246, 392, 22, 14, Color3.fromRGB(159, 156, 177))
local close = create("TextButton", {
    Position = UDim2.fromOffset(28, 291), Size = UDim2.fromOffset(384, 43),
    BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    Text = "", TextSize = 14, TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = Enum.Font.GothamBold, AutoButtonColor = true,
}, panel)
create("UICorner", {CornerRadius = UDim.new(0, 12)}, close)
create("UIGradient", {Color = ColorSequence.new(Color3.fromRGB(144, 96, 232), Color3.fromRGB(103, 72, 185)), Rotation = 15}, close)

local caption = text(close, "Okay, Baka!", 0, 0, 384, 43, 14, Color3.fromRGB(255, 255, 255), Enum.Font.GothamBold)
caption.ZIndex = close.ZIndex + 1
caption.Active = false
local closing = false
close.Activated:Connect(function()
    if closing then return end
    closing = true
    TweenService:Create(scale, TweenInfo.new(0.13), {Scale = fit() * 0.94}):Play()
    TweenService:Create(overlay, TweenInfo.new(0.13), {BackgroundTransparency = 1}):Play()
    task.delay(0.14, function() gui:Destroy() end)
end)
local resize
if camera then
    resize = camera:GetPropertyChangedSignal("ViewportSize"):Connect(function() scale.Scale = fit() end)
    gui.Destroying:Connect(function() resize:Disconnect() end)
end
scale.Scale = fit() * 0.94
TweenService:Create(scale, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Scale = fit()}):Play()

  end)
  return
 end
end

local createDispatcher=assert(loadstring([============[
-- Create this dispatcher at executor startup, before game/logger callbacks run.
-- Numeric identity alone does not describe a callback thread's capabilities.
return function(C,failure)
 local queue,head,tail={},1,0
 local worker
 local function invoke(fn,args)
  local get=getthreadidentity or getidentity or get_thread_identity
  local set=setthreadidentity or setidentity or set_thread_identity
  local old
  if type(get)=="function"then local ok,value=pcall(get);if ok and type(value)=="number"then old=value end end
  -- Some executors report 8 on a thread whose capability set still needs refreshing.
  if type(set)=="function"then pcall(set,8)end
  local result=table.pack(pcall(fn,table.unpack(args,1,args.n)))
  if old~=nil and type(set)=="function"then pcall(set,old)end
  if not result[1]then failure("UI",result[2])
  elseif type(C.LastError)=="string"and C.LastError:sub(1,3)=="UI:"then C.LastError=nil end
  return result
 end
 C.UIWorker=task.spawn(function()
  worker=coroutine.running()
  while C.Alive do
   if head<=tail then
    local request=queue[head];queue[head]=nil;head=head+1
    if not request.Cancelled then
     request.Started=true;request.Result=invoke(request.Fn,request.Args)
    end
   else queue={};head,tail=1,0;task.wait(.03)end
  end
  for _,request in pairs(queue)do request.Result={n=2,false,"Dashboard closed"}end
 end)
 function C.UI(fn,...)
  if not C.Alive then return false,"Dashboard closed"end
  if coroutine.running()==worker then
   local result=invoke(fn,table.pack(...));return table.unpack(result,1,result.n)
  end
  if tail-head>=63 then failure("UI","Dashboard queue busy");return false,"Dashboard queue busy"end
  local request={Fn=fn,Args=table.pack(...),At=os.clock()};tail=tail+1;queue[tail]=request
  repeat
   if request.Result then return table.unpack(request.Result,1,request.Result.n)end
   if not C.Alive then request.Cancelled=true;return false,"Dashboard closed"end
   if not request.Started and os.clock()-request.At>8 then
    request.Cancelled=true;failure("UI","Dashboard worker unavailable");return false,"Dashboard worker unavailable"
   end
   task.wait(.01)
  until false
 end
 return C.UI
end

]============],"Aether.createDispatcher"))()
local createLedger=assert(loadstring([============[
-- Versioned per-account/per-game accounting; repeated observations enrich the same receipt.
return function(options)
    local M = {Dirty = false, LastTick = options.Clock()}
    local function valid(v) return type(v)=="number" and v==v and v>=0 and v<1e15 end
    local function fresh()
        return {Version=2,UserId=options.UserId,UniverseId=options.UniverseId,Elapsed=0,Wins=0,Losses=0,
            Draws=0,Completed=0,Totals={},Rounds={},Order={},Labels={}}
    end
    M.Data = fresh()
    local function restore(saved)
        if type(saved)~="table" or saved.Version~=2 or saved.UserId~=options.UserId or saved.UniverseId~=options.UniverseId then return false end
        if type(saved.Totals)~="table" or type(saved.Rounds)~="table" or type(saved.Order)~="table" then return false end
        local d=fresh()
        for _,k in ipairs({"Elapsed","Wins","Losses","Draws","Completed"}) do if not valid(saved[k]) then return false end;d[k]=saved[k] end
        for k,v in pairs(saved.Totals) do if type(k)=="string" and #k<=160 and valid(v) then d.Totals[k]=v end end
        for _,k in ipairs(saved.Order) do
            local r=type(k)=="string" and saved.Rounds[k]
            if type(r)=="table" and type(r.Rewards)=="table" and #d.Order<256 then
                local copy={Rewards={},Outcome=(r.Outcome=="Win" or r.Outcome=="Loss" or r.Outcome=="Draw") and r.Outcome or nil,Suppress=r.Suppress==true}
                for field,v in pairs(r.Rewards) do if type(field)=="string" and valid(v) then copy.Rewards[field]=v end end
                d.Rounds[k]=copy;d.Order[#d.Order+1]=k
            end
        end
        d.LatestKey=d.Rounds[saved.LatestKey] and saved.LatestKey or nil
        d.Cursors=type(saved.Cursors)=="table" and saved.Cursors or {}
        M.Data=d;return true
    end
    local ok,saved=pcall(options.Read)
    if not ok or not restore(saved) then local backupOK,backup=pcall(options.ReadBackup or function()end);if backupOK then restore(backup) end end
    M.Data.Cursors=M.Data.Cursors or {}
    function M.Tick()
        local now=options.Clock();M.Data.Elapsed=M.Data.Elapsed+math.max(0,now-M.LastTick);M.LastTick=now
    end
    function M.Apply(key,outcome,rewards)
        local d=M.Data;local r=d.Rounds[key]
        if r and r.Suppress then return false end
        local changed=false
        if not r then r={Rewards={}};d.Rounds[key]=r;d.Order[#d.Order+1]=key;d.Completed=d.Completed+1;changed=true end
        if not r.Outcome and (outcome=="Win" or outcome=="Loss" or outcome=="Draw") then
            r.Outcome=outcome;local field=outcome=="Win" and "Wins" or outcome=="Loss" and "Losses" or "Draws"
            d[field]=d[field]+1;changed=true
        end
        for k,v in pairs(type(rewards)=="table" and rewards or {}) do
            if type(k)=="string" and #k>0 and #k<=160 and valid(v) and (r.Rewards[k]==nil or v>r.Rewards[k]) then
                d.Totals[k]=(d.Totals[k] or 0)+v-(r.Rewards[k] or 0);r.Rewards[k]=v;changed=true
            end
        end
        while #d.Order>256 do d.Rounds[table.remove(d.Order,1)]=nil end
        d.LatestKey=key;M.Dirty=M.Dirty or changed;return changed
    end
    function M.Save()
        M.Tick();local success,result=pcall(options.Write,M.Data)
        if success and result~=false then M.Dirty=false;return true end
        M.Dirty=true;return false
    end
    function M.Reset(key)
        local cursors=M.Data.Cursors;M.Data=fresh();M.Data.Cursors=cursors
        if key then M.Data.Rounds[key]={Rewards={},Suppress=true};M.Data.Order={key} end
        M.LastTick=options.Clock();M.Dirty=true;return M.Save()
    end
    function M.Snapshot()
        local d=M.Data;local pending=0
        for _,r in pairs(d.Rounds) do if not r.Outcome and not r.Suppress then pending=pending+1 end end
        return {Elapsed=d.Elapsed,Wins=d.Wins,Losses=d.Losses,Draws=d.Draws,Completed=d.Completed,Pending=pending,
            Totals=d.Totals,Latest=d.Rounds[d.LatestKey],WinRate=d.Wins+d.Losses>0 and d.Wins/(d.Wins+d.Losses)*100 or nil}
    end
    return M
end

]============],"Aether.createLedger"))()
local createView=assert(loadstring([============[
-- Shared native AFK Dashboard V2 view; generated from the reviewed local Camera view.
return function(C,config)
    local P,WS,S = config.Player,workspace,config.Privacy
    local Players,RunService = game:GetService("Players"),game:GetService("RunService")
    local disconnectView,remember,syncToggle = C.DisconnectView,C.Remember,C.SyncToggle
    local function make(class, properties, parent)
        local item = Instance.new(class)
        for key, value in pairs(properties) do item[key] = value end
        item.Parent = parent
        return item
    end
    local white, secondary = Color3.fromRGB(243, 248, 255), Color3.fromRGB(173, 195, 220)
    local mint, coral = Color3.fromRGB(141, 243, 202), Color3.fromRGB(255, 159, 162)
    -- Lucide atlas subset from dvorfkar6-lab/uis, revision d31e0a7f8352c78f8b0e9c992c4272cd9fcaa7c1.
    -- Static image rectangles: no remote Lua loader or emoji/font dependency for dashboard icons.
    local icons = {
        Coins = {"113826256227095", 512, 640}, Exp = {"113826256227095", 64, 256},
        Crates = {"124334518624683", 256, 832}, Legs = {"129900432084566", 0, 0},
        Candy = {"113826256227095", 448, 0}, Map = {"118976126805967", 256, 448},
        Mode = {"118976126805967", 576, 128}, Wave = {"93555120675964", 768, 320},
        Clock = {"113826256227095", 832, 512}, Monitor = {"118976126805967", 320, 704},
        Macro = {"113826256227095", 0, 832}, Wins = {"93555120675964", 128, 64},
        Losses = {"83798598825627", 896, 256}, WinRate = {"83798598825627", 384, 832},
        Seeds = {"83798598825627", 512, 384}, Gems = {"129900432084566", 448, 640},
        Tix = {"83798598825627", 0, 960}, ["Toilet Paper"] = {"83798598825627", 256, 64},
    }
    local rewardColors = {Coins = Color3.fromRGB(248, 207, 113), Exp = Color3.fromRGB(185, 164, 255),
        Crates = Color3.fromRGB(126, 202, 255), Legs = Color3.fromRGB(245, 174, 132), Candy = Color3.fromRGB(247, 159, 217)}
    local function applyIcon(node, name, color)
        name=({XP="Exp",EXP="Exp",coins="Coins",xp="Exp",Cash="Coins"})[name] or name
        local data = icons[name] or icons.Crates
        node.Image, node.ImageRectSize, node.ImageRectOffset = "rbxassetid://" .. data[1], Vector2.new(64, 64), Vector2.new(data[2], data[3])
        node.ImageColor3 = color or secondary
    end
    local function icon(parent, name, x, y, size, color)
        local node = make("ImageLabel", {Name = name .. "Icon", BackgroundTransparency = 1,
            Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(size or 20, size or 20)}, parent)
        applyIcon(node, name, color)
        return node
    end
    local function corner(item, radius) make("UICorner", {CornerRadius = UDim.new(0, radius or 20)}, item) end
    local function panel(parent, x, y, width, height)
        local item = make("Frame", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height),
            BackgroundColor3 = Color3.fromRGB(9, 21, 37), BackgroundTransparency = .12, BorderSizePixel = 0}, parent)
        corner(item)
        make("UIStroke", {Color = Color3.fromRGB(142, 174, 210), Transparency = .55, Thickness = 1}, item)
        return item
    end
    local function label(parent, key, value, x, y, width, height, size, color, bold)
        local item = make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(x, y),
            Size = UDim2.fromOffset(width, height), Text = value, TextSize = size or 18,
            TextColor3 = color or white, Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd, RichText = false}, parent)
        if key then C.Nodes[key] = item end
        return item
    end
    function C.Build()
        local screen = make("ScreenGui", {Name = "KeroAFKDashboard_" .. config.Key, ResetOnSpawn = false,
            IgnoreGuiInset = true, DisplayOrder = 2147483647, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, nil)
        C.Gui, C.Nodes, C.TextCache, C.ViewHasFifth = screen, {}, {}, nil
        local playerGui = P:FindFirstChildOfClass("PlayerGui")
        local parents = {}
        if type(gethui) == "function" then local ok, parent = pcall(gethui); if ok and parent then parents[#parents + 1] = parent end end
        local coreOK, core = pcall(game.GetService, game, "CoreGui")
        if coreOK and core then parents[#parents + 1] = core end
        local parented = false
        for _, parent in ipairs(parents) do
            if pcall(function()
                if playerGui and (parent == playerGui or parent:IsDescendantOf(playerGui)) then return end
                screen.Parent = parent
            end) and screen.Parent == parent then parented = true; break end
        end
        if not parented then screen:Destroy(); C.Gui = nil; error("Dashboard overlay unavailable on this executor") end
        local background = make("ImageLabel", {Name = "Background", Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(6, 13, 26), BorderSizePixel = 0, Image = "rbxassetid://128223656057196",
            ScaleType = Enum.ScaleType.Crop}, screen)
        make("Frame", {Name = "Dim", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(1, 8, 22),
            BackgroundTransparency = .46, BorderSizePixel = 0, Active = true}, background)
        local scroll = make("ScrollingFrame", {Name = "DashboardContent", BackgroundTransparency = 1,
            BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.fromOffset(0, 0), ScrollBarThickness = 3}, screen)
        local canvas = make("Frame", {Name = "Canvas", BackgroundTransparency = 1, Size = UDim2.fromOffset(1500, 850)}, scroll)
        local scale = make("UIScale", {Scale = 1}, canvas)
        local shell = panel(canvas, 80, 80, 1340, 690)
        shell.Name, shell.BackgroundTransparency = "DashboardV2", .08
        local function line(parent, x, y, width)
            return make("Frame", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, 1),
                BackgroundColor3 = Color3.fromRGB(125, 155, 190), BackgroundTransparency = .82, BorderSizePixel = 0}, parent)
        end
        local header = make("Frame", {Size = UDim2.fromOffset(1340, 86), BackgroundTransparency = 1}, shell)
        local logo = make("ImageLabel", {Position = UDim2.fromOffset(30, 21), Size = UDim2.fromOffset(44, 44),
            BackgroundTransparency = 1, Image = "rbxassetid://110505314175305"}, header); corner(logo, 22)
        label(header, nil, "KERO HUB", 90, 20, 200, 44, 24, white, true)
        label(header, nil, "AFK DASHBOARD", 300, 23, 260, 40, 15, secondary, true)
        local button = make("TextButton", {Name = "ReturnToGame", Position = UDim2.new(1, -224, 0, 21),
            Size = UDim2.fromOffset(194, 44), BackgroundColor3 = Color3.fromRGB(107, 114, 231), BorderSizePixel = 0,
            Text = "Return to game  →", TextColor3 = white, TextSize = 16, Font = Enum.Font.GothamBold}, header)
        corner(button, 12)
        C.Connections[#C.Connections + 1] = button.Activated:Connect(function() C.Set(false) end)
        local divider = line(shell, 30, 86, 1280)
        local account = make("Frame", {Position = UDim2.fromOffset(30, 105), Size = UDim2.fromOffset(1280, 88), BackgroundTransparency = 1}, shell)
        local avatar = make("ImageLabel", {Position = UDim2.fromOffset(0, 5), Size = UDim2.fromOffset(66, 66),
            BackgroundColor3 = Color3.fromRGB(40, 61, 91), Image = "rbxassetid://110505314175305"}, account)
        corner(avatar, 33); C.Nodes.Avatar = avatar
        label(account, "AccountName", "—", 84, 3, 420, 32, 23, white, true)
        label(account, "AccountUser", "—", 84, 38, 230, 27, 15, secondary)
        label(account, nil, "● SESSION ACTIVE", 320, 38, 220, 27, 12, mint, true)
        label(account, "SessionCaption", "SESSION TIME", 1020, 0, 260, 26, 12, secondary, true)
        label(account, "Elapsed", "00:00:00", 1020, 28, 260, 43, 33, white, true)
        local clockIcon = icon(account, "Clock", 990, 3, 20)
        local accountDivider = line(shell, 30, 201, 1280)
        local main = make("Frame", {Position = UDim2.fromOffset(30, 225), Size = UDim2.fromOffset(730, 390), BackgroundTransparency = 1}, shell)
        label(main, nil, config.Name:upper(), 0, 0, 550, 26, 14, secondary, true)
        local badge = label(main, "StatusBadge", "IDLE", 595, 0, 125, 28, 12, mint, true)
        badge.TextXAlignment = Enum.TextXAlignment.Right
        label(main, "Headline", "In match", 0, 42, 720, 48, 34, white, true)
        label(main, "Detail", "—", 0, 95, 720, 30, 17, secondary)
        icon(main, "Map", 0, 153, 20)
        label(main, "MapLabel", "Map", 28, 152, 220, 23, 12, secondary)
        label(main, "Map", "—", 0, 178, 260, 29, 18, white, true)
        icon(main, "Mode", 280, 153, 20)
        label(main, "ModeLabel", "Difficulty", 308, 152, 172, 23, 12, secondary)
        label(main, "Mode", "—", 280, 178, 200, 29, 18, white, true)
        label(main, "Wave", "Wave —", 520, 178, 200, 29, 18, white, true)
        icon(main, "Wave", 520, 153, 20)
        label(main, nil, "Progress", 548, 152, 172, 23, 12, secondary)
        icon(main, "Macro", 0, 239, 20)
        label(main, nil, "Macro", 28, 238, 372, 23, 12, secondary)
        label(main, "Macro", "None", 0, 267, 510, 28, 18, white, true)
        label(main, nil, "Actions", 550, 238, 170, 23, 12, secondary)
        label(main, "Action", "—", 550, 267, 170, 28, 18, white, true)
        local track = make("Frame", {Position = UDim2.fromOffset(0, 312), Size = UDim2.fromOffset(720, 6),
            BackgroundColor3 = Color3.fromRGB(36, 49, 76), BorderSizePixel = 0}, main); corner(track, 3)
        local fill = make("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.fromRGB(158, 158, 255), BorderSizePixel = 0}, track); corner(fill, 3)
        C.Nodes.ProgressTrack, C.Nodes.ProgressFill = track, fill
        local stats = make("Frame", {Position = UDim2.fromOffset(0, 343), Size = UDim2.fromOffset(720, 86), BackgroundTransparency = 1}, main)
        for i, item in ipairs({{"WINS", "Wins", mint}, {"LOSSES", "Losses", coral}, {"WIN RATE", "WinRate", white}}) do
            icon(stats, item[2], (i - 1) * 250, 1, 19, item[3])
            label(stats, nil, item[1], 28 + (i - 1) * 250, 0, 172, 22, 12, secondary, true)
            label(stats, item[2], "0", (i - 1) * 250, 26, 200, 43, 31, item[3], true)
        end
        local rewards = make("Frame", {Position = UDim2.fromOffset(820, 225), Size = UDim2.fromOffset(490, 430), BackgroundTransparency = 1}, shell)
        label(rewards, nil, "Earned this session", 0, 0, 490, 31, 23, white, true)
        label(rewards, "Completed", "0 matches completed", 0, 39, 490, 24, 14, secondary)
        local rewardGrid = make("ScrollingFrame", {Name = "RewardGrid", Position = UDim2.fromOffset(0,85),
            Size = UDim2.fromOffset(490,205), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 3, CanvasSize = UDim2.fromOffset(0,205)}, rewards)
        C.RewardGrid = rewardGrid
        for i = 1, 32 do
            local x, y = ((i - 1) % 2) * 251, math.floor((i - 1) / 2) * 102
            local row = panel(rewardGrid, x, y, 237, 90)
            row.BackgroundColor3, row.BackgroundTransparency = Color3.fromRGB(28, 42, 63), .32
            C.Nodes["RewardRow" .. i] = row
            C.Nodes["RewardIcon" .. i] = icon(row, "Coins", 17, 13, 24)
            label(row, "RewardName" .. i, "—", 53, 12, 169, 25, 13, secondary)
            label(row, "RewardValue" .. i, "—", 17, 44, 205, 36, 27, mint, true)
        end
        local rewardIconFields = {}
        C.SetRewardIcon = function(i, field)
            if rewardIconFields[i] == field then return end
            rewardIconFields[i] = field
            applyIcon(C.Nodes["RewardIcon" .. i], field, rewardColors[field] or mint)
            C.Nodes["RewardValue" .. i].TextColor3 = rewardColors[field] or mint
        end
        local latestCaption = label(rewards, nil, "LATEST RESULT", 0, 305, 490, 22, 12, secondary, true)
        local latest = label(rewards, "Latest", "No completed matches yet", 0, 337, 490, 34, 17, white, true)
        C.LayoutRewards = function(count)
            C.RewardGrid.CanvasSize = UDim2.fromOffset(0,math.max(205,math.ceil(count/2)*102))
        end
        local footer = make("Frame", {Position = UDim2.fromOffset(30, 635), Size = UDim2.fromOffset(1280, 42), BackgroundTransparency = 1}, shell)
        icon(footer, "Monitor", 0, 5, 19)
        label(footer, "Render", "3D rendering paused", 28, 0, 402, 30, 13, secondary)
        local note = label(footer, "RewardNote", "Confirmed match rewards · this session", 720, 0, 560, 30, 12, secondary)
        note.TextXAlignment = Enum.TextXAlignment.Right
        local function layout()
            local camera = WS.CurrentCamera
            local viewport = camera and camera.ViewportSize or Vector2.new(1500, 850)
            local portrait = viewport.X / math.max(1, viewport.Y) < 1.15
            local desktopHeight = 850
            local designWidth, designHeight = portrait and 800 or 1500, portrait and 1300 or desktopHeight
            local factor = portrait and math.max(.1, (viewport.X - 16) / 800)
                or math.max(.1, math.min((viewport.X - 24) / 1500, (viewport.Y - 24) / desktopHeight))
            scale.Scale = factor
            canvas.Size = UDim2.fromOffset(designWidth, designHeight)
            canvas.Position = portrait and UDim2.fromOffset(8, 8) or UDim2.fromOffset((viewport.X - 1500 * factor) / 2, (viewport.Y - desktopHeight * factor) / 2)
            scroll.CanvasSize = UDim2.fromOffset(0, portrait and designHeight * factor + 16 or 0)
            shell.Position, shell.Size = UDim2.fromOffset(portrait and 10 or 80, portrait and 10 or 80), UDim2.fromOffset(portrait and 780 or 1340, portrait and 1280 or 690)
            header.Size = UDim2.fromOffset(portrait and 780 or 1340, 86)
            divider.Size, accountDivider.Size = UDim2.fromOffset(portrait and 720 or 1280, 1), UDim2.fromOffset(portrait and 720 or 1280, 1)
            C.Nodes.SessionCaption.Position, C.Nodes.Elapsed.Position = UDim2.fromOffset(portrait and 520 or 1020, 0), UDim2.fromOffset(portrait and 520 or 1020, 28)
            clockIcon.Position = UDim2.fromOffset(portrait and 490 or 990, 3)
            rewards.Position = UDim2.fromOffset(portrait and 30 or 820, portrait and 700 or 225)
            footer.Position = UDim2.fromOffset(30, portrait and 1215 or 635)
            note.Position, note.Size = UDim2.fromOffset(portrait and 300 or 720, 0), UDim2.fromOffset(portrait and 420 or 560, 42)
            note.TextWrapped = portrait
        end
        C.ViewLayout = layout
        layout()
        if WS.CurrentCamera then C.Connections[#C.Connections + 1] = WS.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() C.UI(layout) end) end
        C.Connections[#C.Connections + 1] = screen.Destroying:Connect(function()
            if C.Gui ~= screen or C.Closing then return end
            C.UI(function()
                C.Gui, C.Enabled = nil, false
                disconnectView()
                if C.RenderDisabled then
                    if pcall(RunService.Set3dRenderingEnabled, RunService, true) then C.RenderDisabled = false end
                end
                remember(false); syncToggle(false)
            end)
        end)
        task.spawn(function()
            if S.HideName or S.HideUser then return end
            local ok, image = pcall(Players.GetUserThumbnailAsync, Players, P.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
            if ok and type(image) == "string" then C.UI(function()
                if C.Gui == screen and not S.HideName and not S.HideUser then C.AvatarImage = image; avatar.Image = image end
            end) end
        end)
    end


    return C.Build
end

]============],"Aether.createView"))()
local createDashboard=assert(loadstring([============[
-- Passive reporting only. Game-specific readers own all result/reward semantics.
return function(config,createLedger,createView,createDispatcher)
    local E=type(getgenv)=="function" and getgenv() or _G
    local P=config.Player or game:GetService("Players").LocalPlayer
    config.Player=P;config.Privacy=config.Privacy or {}
    local RS,HTTP=game:GetService("RunService"),game:GetService("HttpService")
    local C={Alive=true,Enabled=false,Nodes={},Connections={},GlobalConnections={},TextCache={},Hooks={},Cleanups={}}
    local previous=E.__KeroBlackScreen
    if previous and type(previous.Destroy)=="function" and previous.Destroy()==false then return previous end
    E.__KeroBlackScreen=C;config.Owner.BlackScreenController=C;config.Owner.AFKDashboard=C
    local root="KeroHub_AFK";local folder=root.."/"..tostring(game.GameId);local file=folder.."/"..tostring(P.UserId)..".json"
    local fs=type(readfile)=="function" and type(writefile)=="function" and type(isfile)=="function" and type(makefolder)=="function" and type(isfolder)=="function"
    if fs then local ok=pcall(function()if not isfolder(root)then makefolder(root)end;if not isfolder(folder)then makefolder(folder)end end);fs=ok end
    local function read(path) if fs and isfile(path) then return HTTP:JSONDecode(readfile(path)) end end
    local writing=false
    C.Session=createLedger({UserId=P.UserId,UniverseId=game.GameId,Clock=os.clock,
        Read=function()return read(file)end,ReadBackup=function()return read(file..".bak")end,
        Write=function(data)
            if not fs or writing then return false end
            writing=true
            local ok,reason=pcall(function()
                local raw=HTTP:JSONEncode(data)
                writefile(file..".pending",raw);assert(readfile(file..".pending")==raw,"Pending session verification failed")
                -- Back up only a readable session from this account/game.
                local oldOK,old=pcall(read,file)
                if oldOK and type(old)=="table" and old.Version==2 and old.UserId==P.UserId and old.UniverseId==game.GameId then
                    writefile(file..".bak",HTTP:JSONEncode(old))
                end
                writefile(file,raw);assert(readfile(file)==raw,"Session verification failed")
            end)
            writing=false;if not ok then C.SaveError=tostring(reason):sub(1,300) end
            return ok
        end})
    local function notify(message)
        pcall(function()config.Library:Notify({Title="AFK Dashboard",Content=message,Duration=5})end)
    end
    local function failure(stage,reason)
        local message=stage..": "..tostring(reason):sub(1,300)
        if C.LastError~=message then C.LastError=message;warn("[AFK Dashboard/"..config.Key.."] "..message) end
    end
    createDispatcher(C,failure)
    local location=tostring(game.PlaceId).."/"..tostring(game.JobId)
    local cursors=C.Session.Data.Cursors
    local cursor=type(cursors[location])=="table" and cursors[location] or {Epoch=0}
    if type(cursor.Epoch)~="number" or cursor.Epoch<0 then cursor={Epoch=0}end
    cursors[location]=cursor
    local function round(snapshot)
        local core=tostring(snapshot.Round or "")
        local final=snapshot.Final==true
        if cursor.Ended and not final and snapshot.Active==true then
            cursor.Epoch=cursor.Epoch+1;cursor.Ended=false;cursor.Core=core;C.Observation=nil
        elseif not cursor.Ended and cursor.Core and core~=cursor.Core and snapshot.Active==true then
            cursor.Epoch=cursor.Epoch+1;cursor.Core=core;C.Observation=nil
        end
        cursor.Core=cursor.Core or core
        if final then cursor.Ended=true end
        C.RoundKey=location.."/"..tostring(cursor.Epoch)
        return C.RoundKey
    end
    local observing=false
    function C.Observe()
        if not C.Alive or observing then return end
        observing=true
        local ok,snapshot=pcall(config.Read)
        if not ok or type(snapshot)~="table" then observing=false;failure("Reader",snapshot);return end
        C.Snapshot=snapshot
        local key=round(snapshot)
        if snapshot.Final==true then
            local now=os.clock();local observation=C.Observation
            if not observation or observation.Key~=key then observation={Key=key,At=now};C.Observation=observation end
            local rewards=snapshot.Rewards or {}
            local parts={};for name,amount in pairs(rewards)do parts[#parts+1]=tostring(name).."="..tostring(amount)end;table.sort(parts)
            local signature=table.concat(parts,";")
            if observation.Signature~=signature then observation.Signature=signature;observation.ChangedAt=now end
            if observation.Outcome~=snapshot.Outcome then observation.Outcome=snapshot.Outcome;observation.OutcomeChangedAt=now end
            local outcomeSettled=snapshot.TrustedOutcome~=false or now-observation.At>=.15 and now-(observation.OutcomeChangedAt or now)>=.1
            local settled=snapshot.TrustedRewards==true or now-observation.At>=.8 and now-(observation.ChangedAt or now)>=.35
            local changed=C.Session.Apply(key,outcomeSettled and snapshot.Outcome or nil,settled and rewards or nil)
            if changed then C.Persist()end
        end
        observing=false
    end
    function C.Persist()
        C.Session.Data.Diagnostic={Build="windui-afk-v2-1",Key=config.Key,LastError=C.LastError,SaveError=C.SaveError,
            RoundKey=C.RoundKey,PlaceId=game.PlaceId,JobId=game.JobId,SavedAt=os.time()}
        local ok=C.Session.Save();if not ok and fs then failure("Save",C.SaveError or "Retrying")end
        return ok
    end
    function C.Save()C.Observe();return C.Persist()end
    function C.DisconnectView()
        for _,connection in ipairs(C.Connections)do pcall(function()connection:Disconnect()end)end;C.Connections={}
    end
    local syncing=false
    function C.SyncToggle(value)
        if C.Toggle and not syncing then syncing=true;pcall(function()C.Toggle:Set(value)end);syncing=false end
    end
    function C.Remember(value)
        if not C.Cleaning and config.Preference and config.Preference.Get()~=value then config.Preference.Set(value)end
    end
    local function text(key,value)
        local node=C.Nodes[key];value=tostring(value or "—")
        if node and C.TextCache[key]~=value then node.Text=value;C.TextCache[key]=value end
    end
    local function number(value,sign)
        if type(value)~="number"then return "—"end
        local t=tostring(math.floor(value)):reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","")
        return (sign and "+" or "")..t
    end
    local function timer(value)
        value=math.floor(value);return string.format("%02d:%02d:%02d",math.floor(value/3600),math.floor(value/60)%60,value%60)
    end
    function C.Update()
        if not C.Gui then return end
        local s=C.Snapshot or {};local d=C.Session.Snapshot()
        local hidden=config.Privacy.HideName==true or config.Privacy.HideUser==true
        text("AccountName",hidden and "Hidden account" or P.DisplayName or P.Name)
        text("AccountUser",hidden and "@Hidden" or "@"..P.Name)
        C.Nodes.Avatar.Image=hidden and "rbxassetid://110505314175305" or C.AvatarImage or "rbxassetid://110505314175305"
        text("Elapsed",timer(d.Elapsed));text("Render",C.RenderDisabled and "3D rendering paused" or "3D rendering active")
        local heading=s.Final and "Match complete" or s.Lobby and "In lobby" or s.Recording and "Recording macro" or s.Playing and "Macro playing" or "In match"
        text("Headline",heading);text("Detail",s.Status or "Waiting for game state")
        text("StatusBadge",s.Final and "RESULT" or s.Playing and "PLAYING" or s.Recording and "RECORDING" or "IDLE")
        text("MapLabel",s.Map and "Map" or "Selected map");text("Map",s.Map or s.SelectedMap)
        text("ModeLabel",s.Mode and "Mode" or "Selected mode");text("Mode",s.Mode or s.SelectedMode)
        text("Wave",s.Wave and "Wave "..tostring(s.Wave) or "Wave —")
        text("Macro",s.Macro or "None");local count=tonumber(s.ActionTotal) or 0;local index=tonumber(s.ActionIndex) or 0
        text("Action",count>0 and index.." / "..count or "—")
        C.Nodes.ProgressFill.Size=UDim2.fromScale(count>0 and math.max(0,math.min(1,index/count))or 0,1)
        text("Wins",number(d.Wins));text("Losses",number(d.Losses));text("WinRate",d.WinRate and string.format("%.1f%%",d.WinRate)or "—")
        text("Completed",d.Completed..(d.Completed==1 and " match completed" or " matches completed"))
        local names,seen={},{}
        if config.AlwaysShowDefaults then for _,name in ipairs(config.DefaultRewards or {})do names[#names+1]=name;seen[name]=true end end
        local extra={};for name in pairs(d.Totals)do if not seen[name]then extra[#extra+1]=name end end;table.sort(extra)
        for _,name in ipairs(extra)do names[#names+1]=name end
        if #names==0 then names=config.DefaultRewards or {}end
        for i=1,32 do
            C.Nodes["RewardRow"..i].Visible=names[i]~=nil
            if names[i]then text("RewardName"..i,(config.RewardLabels or {})[names[i]]or names[i]);text("RewardValue"..i,number(d.Totals[names[i]],true));C.SetRewardIcon(i,names[i])end
        end
        C.LayoutRewards(math.min(32,#names))
        local latest=d.Latest;local result=latest and (latest.Outcome=="Win" and "Victory" or latest.Outcome=="Loss" and "Defeat" or latest.Outcome=="Draw" and "Draw" or "Awaiting result")
        text("Latest",latest and result or "No completed matches yet")
        text("RewardNote",not fs and "Session memory only · file APIs unavailable" or #names>32 and "Showing 32 reward types · all totals saved" or d.Pending>0 and "Awaiting explicit result · confirmed rewards only" or "Confirmed match rewards · this session")
    end
    C.Build=createView(C,config)
    local function set(enabled)
        if enabled and (not C.Alive or config.Owner.Running==false)then return false end
        if not enabled then
            if C.RenderDisabled and not pcall(RS.Set3dRenderingEnabled,RS,true)then notify("Could not restore 3D rendering; press Return to game to retry.");C.SyncToggle(true);return false end
            C.RenderDisabled=false;C.Enabled=false;C.Closing=true;C.DisconnectView()
            local gui=C.Gui;C.Gui=nil;if gui then gui:Destroy()end;C.Closing=false
            C.Remember(false);C.SyncToggle(false);C.Save();return true
        end
        if C.Enabled and C.Gui and C.Gui.Parent then return true end
        local ok,reason=pcall(C.Build)
        if not ok then
            C.Closing=true;if C.Gui then pcall(function()C.Gui:Destroy()end)end;C.Gui=nil;C.Closing=false;C.DisconnectView()
            C.Remember(false);C.SyncToggle(false);notify("Dashboard unavailable: "..tostring(reason));return false
        end
        C.RenderDisabled=pcall(RS.Set3dRenderingEnabled,RS,false);C.Enabled=true;C.Remember(true);C.SyncToggle(true);C.Update();return true
    end
    function C.Set(value)local ok,result=C.UI(set,value==true);return ok and result==true end
    function C.Destroy()
        if not C.Alive then return true end
        C.Cleaning=true;if not C.Set(false)then C.Cleaning=false;return false end
        C.Alive=false
        for _,connection in ipairs(C.GlobalConnections)do pcall(function()connection:Disconnect()end)end
        for _,hook in ipairs(C.Hooks)do if hook.Target[hook.Name]==hook.Wrapper then hook.Target[hook.Name]=hook.Original end end
        for _,cleanup in ipairs(C.Cleanups)do pcall(cleanup)end
        if E.__KeroBlackScreen==C then E.__KeroBlackScreen=nil end
        return true
    end
    local function hook(target,name,before,after)
        local original=target and target[name];if type(original)~="function"then return end
        local wrapper=function(...)
            if C.Alive and before then pcall(before,...)end
            local result=table.pack(original(...))
            if C.Alive and after then pcall(after,...)end
            return table.unpack(result,1,result.n)
        end
        target[name]=wrapper;C.Hooks[#C.Hooks+1]={Target=target,Name=name,Original=original,Wrapper=wrapper}
    end
    hook(config.Owner,"QueueTeleport",C.Save)
    for _,name in ipairs({"EndStep","EndMatchStep"})do hook(config.Owner,name,C.Observe)end
    for _,name in ipairs({"Destroy","Cleanup"})do hook(config.Owner,name,C.Save,C.Destroy)end
    for _,name in ipairs({"OnMatchEnded","HandleMatchEnded","StateEvent","CheckEnd"})do hook(config.Owner,name,nil,C.Observe)end
    hook(config.Owner,"MatchStep",C.Observe,C.Observe)
    if config.InstallHooks then config.InstallHooks(C,hook)end
    local restoreEnabled=config.Preference and config.Preference.Get()==true
    syncing=true
    C.Toggle=config.Tab:Toggle({Title="AFK Dashboard",Desc="Account, match status and confirmed session rewards.",
        Value=false,Callback=function(value)if not syncing then C.Set(value)end end})
    syncing=false
    config.Tab:Button({Title="Reset AFK Session",Callback=function()
        C.Observe();C.Session.Reset(C.Snapshot and C.Snapshot.Final and C.RoundKey or nil);C.UI(C.Update)
    end})
    C.GlobalConnections[#C.GlobalConnections+1]=P.OnTeleport:Connect(function()C.Save()end)
    if config.Subscribe then config.Subscribe(C,C.GlobalConnections)end
    local lastTick,lastSave=0,0
    C.GlobalConnections[#C.GlobalConnections+1]=RS.Heartbeat:Connect(function()
        if not C.Alive then return end
        if config.IsRunning and not config.IsRunning()or config.Owner.Running==false then C.Destroy();return end
        local now=os.clock();if now-lastTick<.5 then return end;lastTick=now
        C.Session.Tick();local ok,why=pcall(C.Observe);if not ok then observing=false;failure("Observe",why)end
        if now-lastSave>=5 then lastSave=now;C.Persist()end
        if C.Gui then C.UI(C.Update)end
    end)
    C.Observe()
    if restoreEnabled then C.Set(true)end
    return C
end

]============],"Aether.createDashboard"))()

local KeroBrand = {
 Author = "Kero",
 OpenButton = "Kero | Aether Tower Defense Hub",
 ToggleHint = "Kero | RightShift to toggle",
}
do
 local function digest(value)
  if type(value)~="string"then return nil end
  local hash=0;for i=1,#value do hash=(hash*131+string.byte(value,i))%10000019 end;return hash
 end
 local function valid(options)
  if digest(KeroBrand.Author)~=354808 or digest(KeroBrand.OpenButton)~=6586143 or digest(KeroBrand.ToggleHint)~=9097319 then return false end
  return not options or type(options.OpenButton)=="table"and digest(options.Author)==354808 and digest(options.OpenButton.Title)==6586143
 end
 function KeroBrand.Assert(options)
  if valid(options)then return true end
  KeroBrand.Stopped=true
  if KeroBrand.Cleanup then pcall(KeroBrand.Cleanup)end
  if KeroBrand.Window then pcall(function()KeroBrand.Window:Destroy()end)end
  error("Kero hub attribution check failed",0)
 end
 function KeroBrand.Check(options)KeroBrand.Assert(options);KeroBrand.Options=options;return options end
 function KeroBrand.Bind(window,alive,cleanup,library)
  KeroBrand.Window=window;KeroBrand.Cleanup=cleanup;KeroBrand.Assert(KeroBrand.Options)
  if library and type(library.Notify)=="function"then pcall(function()library:Notify({Title="Kero",Content=KeroBrand.ToggleHint,Duration=3})end)end
  task.spawn(function()while not KeroBrand.Stopped and alive()do KeroBrand.Assert(KeroBrand.Options);task.wait(1)end end)
  return window
 end
 KeroBrand.Assert()
end

-- Native client integration. Never register Blink .On callbacks: they replace the game's sole listener.
if not game:IsLoaded() then game.Loaded:Wait() end
if game.PlaceId~=77316609620504 and game.PlaceId~=95692685016945 then return end
local E=type(getgenv)=="function" and getgenv() or _G
if E.AetherTDHub and E.AetherTDHub.Destroy then assert(E.AetherTDHub.Destroy()~=false,"Return to game before reloading the hub") end
local P=game:GetService("Players").LocalPlayer
local RS,WS=game:GetService("ReplicatedStorage"),workspace
local HTTP,TP=game:GetService("HttpService"),game:GetService("TeleportService")
local H={Running=true,Alive=true,Folder="AetherTD_Macros",LobbyId=77316609620504,MatchId=95692685016945,
 Build="aether-local-20261126-2",Connections={},Restorers={},Next={},Busy={},Widgets={},FPS={},Hidden={},
 Actions={},Existing={},Handles={},RecordHandles={},Known={},Serial=0,Round=1,Wave=0,Status="Loading",Errors={},Results={},MaterialRewards={}}
local S={Mode="Story",Map="Chapter 1",Difficulty="Normal",AutoJoin=false,JoinDelay=1,
 Amount="10",AutoSummon=false,SummonDelay=1,SellRarities={},AutoReady=false,AutoSkip=false,StopSkipAt="",SkipDelay=1,
 AutoSpeed=false,Speed="1.5",AutoAbility=false,AbilityDelay=1,EndAction="None",EndDelay=1,
 ReturnAfter=false,MatchLimit=10,ReturnCount=0,ReturnPending=false,AutoSell=false,SellWave=20,SellDelay=1,
 Profile="",PlaybackMode="Hybrid",AutoPlayback=false,AutoExecute=true,AntiAFK=true,
 HideName=false,HideUser=false,FPSBoost=false,MoveAround=false,Dashboard=false,BlackScreen=false,
 TraitUnit="",TraitTargets={},AutoTrait=false,TraitDelay=1,ProtectLocked=true,
 WebhookURL="",WebhookEnabled=false,WebhookHideUser=true}
H.Settings=S;E.AetherTDHub=H
function H.Path(root,path)
 for part in path:gmatch("[^/]+") do root=root and root:FindFirstChild(part) end;return root
end
function H.Module(root,path,required)
 local object=H.Path(root,path)
 if not object then if required then error("Missing game module: "..path) end;return end
 local ok,value=pcall(require,object)
 if not ok then if required then error("Cannot load "..path..": "..tostring(value)) end;return end
 return value
end
function H.Connect(signal,fn)
 if not signal or type(signal.Connect)~="function" then return end
 local c=signal:Connect(function(...) if H.Running then
  local ok,why=pcall(fn,...);if not ok then H.Error("Signal",why) end
 end end);H.Connections[#H.Connections+1]=c;return c
end
function H.Error(stage,why)
 local message=stage..": "..tostring(why):sub(1,350)
 if H.Errors[#H.Errors]~=message then H.Errors[#H.Errors+1]=message;if #H.Errors>40 then table.remove(H.Errors,1) end end
 H.LastError=message
end
function H.Notify(message)
 H.Status=tostring(message)
 if H.UI then pcall(function() H.UI:Notify({Title="Aether Tower Defense",Content=tostring(message),Duration=4}) end) end
end
function H.Due(key,delay)
 if os.clock()<(H.Next[key] or 0) then return false end
 H.Next[key]=os.clock()+delay;return true
end
function H.Job(key,fn)
 if H.Busy[key] then return end;H.Busy[key]=true
 task.spawn(function() local ok,why=pcall(fn);H.Busy[key]=nil;if not ok then H.Error(key,why);H.Status=key..": retrying" end end)
end
function H.Clean(name)
 return tostring(name or ""):gsub('[%c<>:"/\\|?*]',''):match('^%s*(.-)%s*$'):sub(1,72)
end
function H.ProfilePath(name)
 name=H.Clean(name);local lower=name:lower()
 if name=="" or name=="." or name==".." or lower=="settings" or lower=="debug" or lower=="hubconfig" then return end
 return H.Folder.."/"..name..".json"
end
H.FS=type(readfile)=="function" and type(writefile)=="function" and type(isfile)=="function" and type(makefolder)=="function" and type(isfolder)=="function"
if H.FS then local ok=pcall(function() if not isfolder(H.Folder) then makefolder(H.Folder) end end);H.FS=ok end
function H.WriteVerified(file,data)
 if not H.FS then return false,"File APIs unavailable" end
 return pcall(function()
  local text=HTTP:JSONEncode(data);writefile(file..".pending",text);assert(readfile(file..".pending")==text,"Pending write verification failed")
  if isfile(file) then writefile(file..".bak",readfile(file)) end
  writefile(file,text);assert(readfile(file)==text,"Write verification failed")
  if type(delfile)=="function" then pcall(delfile,file..".pending") end
 end)
end
local configPath=H.Folder.."/Settings_"..tostring(P.UserId)..".json"
if H.FS then
 for _,file in ipairs({configPath,configPath..".bak"}) do
  local ok,data=pcall(function() if isfile(file) then return HTTP:JSONDecode(readfile(file)) end end)
  if ok and type(data)=="table" then
   for k,v in pairs(S) do if type(data[k])==type(v) then S[k]=data[k] end end;break
  end
 end
end
for _,k in ipairs({"JoinDelay","SummonDelay","SkipDelay","AbilityDelay","EndDelay","SellDelay","TraitDelay"}) do S[k]=math.clamp(S[k],.1,10) end
S.MatchLimit=math.clamp(math.floor(S.MatchLimit),1,10000);S.SellWave=math.clamp(math.floor(S.SellWave),1,10000)
function H.SaveConfig() return H.WriteVerified(configPath,S) end
function H.QueueSave() H.ConfigDirty=true;H.ConfigAt=os.clock()+.3 end
if game.PlaceId==H.LobbyId and S.ReturnPending then
 S.ReturnPending=false;S.ReturnCount=0;S.AutoJoin=false;H.SaveConfig()
end
function H.Call(service,method,...)
 local target=H.Net and H.Net[service] and H.Net[service][method]
 if not target then return false,"Unavailable: "..service.."."..method end
 local args=table.pack(...)
 local ok,result=pcall(function()
  if target.Invoke then
   local promise=target.Invoke(table.unpack(args,1,args.n))
   if promise and promise.timeout then promise=promise:timeout(12) end
   return promise:expect()
  end
  target.Fire(table.unpack(args,1,args.n));return true
 end)
 if not ok then H.Error(service.."."..method,result) end
 return ok,result
end
function H.Await(promise)
 if promise.timeout then promise=promise:timeout(12) end
 return promise:expect()
end
function H.LiveMap()
 local map=WS:FindFirstChild("Map")
 return map and map:GetAttribute("SelectedMap") or RS:GetAttribute("SelectedMap")
end
function H.LiveDifficulty()
 local map=WS:FindFirstChild("Map")
 return map and map:GetAttribute("SelectedDifficulty") or RS:GetAttribute("SelectedDifficulty") or H.GameClient and H.GameClient.SelectedDifficulty
end
function H.Cash()
 local value=H.Path(P,"leaderstats/Cash");return value and tonumber(value.Value)
end
function H.Clock() return H.Time and H.Time:Now() or 0 end
function H.Troops()
 local out={};for id,t in pairs(H.TowerClient and H.TowerClient.ActiveTowers or {}) do if t.Owner==P then out[id]=t end end;return out
end
function H.Cost(name,level)
 local tower=H.TowerData.ByName[name];local stats=tower and tower.Stats and tower.Stats[level]
 return stats and tonumber(stats.Cost)
end
function H.PackPosition(v) return {v.X,v.Y,v.Z} end
function H.Position(v) return Vector3.new(v[1],v[2],v[3]) end
function H.Description(t) return {Name=t.Name,Position=H.PackPosition(t.Position),Level=t.Level or 0,Target=t.Target or "First"} end
function H.Wrap(target,key,after)
 if not target or type(target[key])~="function" then return false end
 local original=target[key]
 local wrapper=function(...)
  local args=table.pack(...);local result=table.pack(original(...))
  if H.Running then local ok,why=pcall(after,args,result);if not ok then H.Error("Receipt "..key,why) end end
  return table.unpack(result,1,result.n)
 end
 local ok=pcall(function() target[key]=wrapper end)
 if ok then H.Restorers[#H.Restorers+1]=function() if target[key]==wrapper then target[key]=original end end end
 return ok
end
function H.StopPlayback() H.Serial=H.Serial+1;H.Playing=false end
function H.QueueTeleport()
 if H.Recording then H.StopRecord(true) end
 H.SaveConfig();if H.AFKDashboard then H.AFKDashboard.Save() end
 local queue=queue_on_teleport or queueonteleport or syn and syn.queue_on_teleport
 if not S.AutoExecute or H.Queued or E.__AetherTDQueued or not H.FS or type(queue)~="function" then return end
 local file=H.Folder.."/Hub.lua"
 if not isfile(file) then H.Error("Teleport","Local Hub.lua cache missing");return end
 local code=string.format('if not game:IsLoaded() then game.Loaded:Wait() end;local f=%q;local c=%q;local ok,s=pcall(function()return game:GetService("HttpService"):JSONDecode(readfile(c))end);if ok and s.AutoExecute==true and isfile(f) then assert(loadstring(readfile(f),"AetherTDHub"))() end',file,configPath)
 local ok,why=pcall(queue,code);if ok then H.Queued=true;E.__AetherTDQueued=true else H.Error("Teleport",why) end
end
function H.Destroy()
 if not H.Running then return end
 if H.Recording then H.StopRecord(true) end
 H.StopPlayback();H.SaveConfig()
 for _,key in ipairs({"AFKDashboard","PlainBlackScreen","HideUserController","MoveAroundController"}) do
  local c=H[key];if c and c.Destroy then local ok,value=pcall(c.Destroy);if ok and value==false then return false end end
 end
 H.Running=false;H.Alive=false
 for _,c in ipairs(H.Connections) do pcall(function() c:Disconnect() end) end
 for _,restore in ipairs(H.Restorers) do pcall(restore) end
 if H.SetFPS then S.FPSBoost=false;H.SetFPS(false) end
 if H.SetHide then S.HideName=false;H.SetHide(false) end
 if H.Window then pcall(function() H.Window:Destroy() end) end
 if E.AetherTDHub==H then E.AetherTDHub=nil end
 return true
end
assert(RS:WaitForChild("Shared",30),"Aether game client unavailable")
H.Net=H.Module(RS,"Shared/Net",true)
H.MapData=H.Module(RS,"Settings/Data/MapData",true)
H.TowerData=H.Module(RS,"Settings/Data/TowerData",true)
H.TraitData=H.Module(RS,"Settings/Data/TraitData",false) or {}
if game.PlaceId==H.MatchId then
 -- The native modules require this exact StarterPlayer instance. Requiring its
 -- PlayerScripts clone creates a separate signal bus and misses every receipt.
 local scripts=game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts",30)
 assert(scripts and scripts:WaitForChild("Client",30),"Match signal bus unavailable")
 H.Signals=H.Module(scripts,"Client/ClientSignals",true)
 H.TowerClient=H.Module(RS,"Shared/Services/Entities/TowerService/TowerClient",true)
 H.Skills=H.Module(RS,"Shared/Services/Entities/TowerService/TowerClient/TowerSkills",true)
 H.Renderer=H.Module(RS,"Shared/Services/Entities/TowerService/TowerClient/TowerRenderer",true)
 H.GameClient=H.Module(RS,"Shared/Services/System/GameClient",true)
 H.Time=H.Module(RS,"Shared/Services/System/TimeService",true)
 H.Active=H.GameClient.IsGameStarted==true;H.Wave=H.GameClient.CurrentWave or 0
else
 H.Party=H.Module(RS,"Shared/Controllers/PartyController",true)
 H.Inventory=H.Module(RS,"Shared/Controllers/InventoryClient",true)
 H.TraitClient=H.Module(RS,"Shared/Controllers/TraitClient",false)
 H.NativeSettings=H.Module(RS,"Shared/Controllers/SettingsClient",true)
 H.Data=H.Module(RS,"Shared/Controllers/DataClient",true)
 H.Progression=H.Module(RS,"Shared/Modules/Core/MapProgression",true)
end
H.Status="Ready"

local targetModes={First=true,Last=true,Strongest=true,Weakest=true,Closest=true,Farthest=true,Random=true}
local actionKinds={Place=true,Upgrade=true,Sell=true,Target=true,Ability=true}
local function finite(v) return type(v)=="number" and v==v and math.abs(v)<1e12 end
local function position(v)
 return type(v)=="table" and #v==3 and finite(v[1]) and finite(v[2]) and finite(v[3])
end
function H.ValidMacro(data)
 if type(data)~="table" or data.Schema~=1 or data.Game~="Aether Tower Defense" then return false,"Unsupported macro format" end
 if type(data.Actions)~="table" or #data.Actions>50000 or type(data.Existing)~="table" then return false,"Invalid macro data" end
 local known={}
 local function desc(d)
  return type(d)=="table" and type(d.Name)=="string" and H.TowerData.ByName[d.Name] and position(d.Position)
   and finite(d.Level or 0) and (d.Level or 0)>=0 and (d.Level or 0)%1==0
 end
 for key,d in pairs(data.Existing) do
  if type(key)~="string" or #key>80 or not desc(d) then return false,"Invalid existing unit" end;known[key]=true
 end
 local count=0
 for key in pairs(data.Actions) do
  count=count+1
  if type(key)~="number" or key%1~=0 or key<1 or key>#data.Actions then return false,"Actions must be a list" end
 end
 if count~=#data.Actions then return false,"Actions must be a list" end
 for _,a in ipairs(data.Actions) do
  if type(a)~="table" or not actionKinds[a.Kind]
   or type(a.Unit)~="string" or #a.Unit>80 or not finite(a.Time) or a.Time<0 or not finite(a.Wave)
   or a.Wave<0 or a.Wave%1~=0 or not finite(a.Cost) or a.Cost<0 then return false,"Invalid action" end
  if a.Kind=="Place" then
   if known[a.Unit] or not desc(a) or a.Level~=0 then return false,"Invalid placement" end;known[a.Unit]=true
  elseif not known[a.Unit] then return false,"Missing unit reference" end
  if a.Kind=="Upgrade" and (not finite(a.Level) or a.Level<1 or a.Level%1~=0) then return false,"Invalid upgrade" end
  if a.Kind=="Target" and not targetModes[a.Target] then return false,"Invalid target mode" end
  if a.Kind=="Ability" and (type(a.Skill)~="string" or #a.Skill<1 or #a.Skill>150) then return false,"Invalid ability" end
  if a.Kind=="Sell" then known[a.Unit]=nil end
 end
 return true
end
function H.MacroData()
 return {Schema=1,Game="Aether Tower Defense",Name=S.Profile,Map=H.RecordMap,Difficulty=H.RecordDifficulty,
  Actions=H.Actions,Existing=H.Existing}
end
function H.SaveMacro()
 local file=H.ProfilePath(S.Profile);if not file then return false,"Choose a macro name" end
 local data=H.MacroData();local valid,why=H.ValidMacro(data);if not valid then return false,why end
 local ok,reason=H.WriteVerified(file,data)
 if ok then H.RecordDirty=false else H.Error("Save macro",reason);H.Status="Macro save failed; recording remains in memory" end
 return ok,reason
end
function H.ListMacros()
 local names={}
 if H.FS and type(listfiles)=="function" then
  local ok,files=pcall(listfiles,H.Folder)
  if ok then for _,file in ipairs(files) do local name=file:match("([^/\\]+)%.json$")
   if name and H.ProfilePath(name) and not name:match("^Settings_") then names[#names+1]=name end
  end end
 end
 table.sort(names);return names
end
function H.LoadMacro(name)
 if H.Recording or H.Playing then return false,"Stop the current macro first" end
 local file=H.ProfilePath(name);if not H.FS or not file then return false,"File APIs or macro name missing" end
 local reason="Macro not found"
 for _,path in ipairs({file,file..".bak"}) do
  local ok,data=pcall(function() if isfile(path) then return HTTP:JSONDecode(readfile(path)) end end)
  if ok then local valid,why=H.ValidMacro(data);if valid then
   H.Actions,H.Existing=data.Actions,data.Existing;H.RecordMap,H.RecordDifficulty=data.Map,data.Difficulty
   S.Profile=H.Clean(name);H.QueueSave();return true
  else reason=why end else reason=tostring(data) end
 end
 return false,reason
end
function H.GameElapsed() return math.max(0,H.Clock()-(H.RoundStartClock or 0)) end
function H.Capture(kind,id,fields,cost)
 if not H.Recording or H.Playing or H.Ended then return end
 local unit=H.RecordHandles[id];if not unit then return end
 if #H.Actions>=50000 then H.StopRecord(true);H.Notify("Recording saved: action limit reached");return end
 local action={Kind=kind,Unit=unit,Time=H.GameElapsed(),Wave=H.Wave,Cost=cost or 0}
 for k,v in pairs(fields or {}) do action[k]=v end
 H.Actions[#H.Actions+1]=action;H.RecordDirty=true;H.RecordSaveAt=os.clock()+.35
end
function H.RegisterReceipt(id,t)
 if not t or t.Owner~=P or not t.Position then return end
 if H.Recording and not H.RecordHandles[id] then
  H.RecordCounter=H.RecordCounter+1;H.RecordHandles[id]="u"..H.RecordCounter
  local d=H.Description(t);d.Level=0
  H.Capture("Place",id,d,H.Cost(t.Name,0) or 0)
 end
 H.Known[id]={Level=t.Level or 0,Target=t.Target or "First",Name=t.Name,Position=t.Position}
end
function H.CheckUnit(id,t)
 if not t or t.Owner~=P then return end
 local old=H.Known[id];if not old then H.RegisterReceipt(id,t);old=H.Known[id] end
 if not old then return end
 local level=t.Level or 0
 if level>old.Level then
  for n=old.Level+1,level do H.Capture("Upgrade",id,{Level=n},H.Cost(t.Name,n) or 0) end
  old.Level=level
 end
 local target=t.Target or "First"
 if target~=old.Target then H.Capture("Target",id,{Target=target},0);old.Target=target end
end
function H.StartRecord()
 if game.PlaceId~=H.MatchId or H.Ended then return false,"Record inside an active match" end
 if H.Playing then return false,"Stop playback first" end
 if not H.FS or not H.ProfilePath(S.Profile) then return false,"Create a macro first; file APIs are required" end
 if H.Recording then return true end
 -- Starting again creates a fresh recording only after the old recording was saved.
 if H.RecordDirty then local ok,why=H.SaveMacro();if not ok then return false,why end end
 H.Actions={};H.Existing={};H.RecordHandles={};H.RecordCounter=0;H.Known={}
 for id,t in pairs(H.Troops()) do
  H.RecordCounter=H.RecordCounter+1;local key="u"..H.RecordCounter;H.RecordHandles[id]=key
  H.Existing[key]=H.Description(t);H.Known[id]={Level=t.Level or 0,Target=t.Target or "First",Name=t.Name,Position=t.Position}
 end
 H.RecordMap=H.LiveMap();H.RecordDifficulty=H.LiveDifficulty();H.Recording=true;H.RecordDirty=true;H.Status="Recording"
 local ok,why=H.SaveMacro();if not ok then H.Recording=false;return false,why end
 return true
end
function H.StopRecord(save)
 if H.Recording then H.PollRecord();H.Recording=false end
 if save and H.RecordDirty then return H.SaveMacro() end
 return true
end
function H.PollRecord()
 if not H.Recording then return end
 for id,t in pairs(H.Troops()) do H.CheckUnit(id,t) end
end
function H.Wait(fn,serial,timeout)
 local deadline=timeout and os.clock()+timeout
 repeat
  if not H.Running or not H.Playing or serial~=H.Serial or H.Ended then return false,"Playback stopped" end
  if fn() then return true end
  if deadline and os.clock()>=deadline then return false,"Confirmation timed out" end
  task.wait(.03)
 until false
end
function H.FindUnit(d,used)
 local found;local p=H.Position(d.Position)
 for id,t in pairs(H.Troops()) do
  if not used[id] and t.Name==d.Name and (t.Position-p).Magnitude<.15 then
   if found then return nil,"Ambiguous unit at recorded position" end;found=id
  end
 end
 return found
end
function H.BindExisting(serial)
 local used={}
 for key,d in pairs(H.Existing) do
  local id=H.FindUnit(d,used)
  if not id then return false,"Existing unit missing: "..d.Name..". Start recording before placing units." end
  local t=H.Troops()[id]
  if t.Level~=(d.Level or 0) then return false,"Existing unit level differs from recording" end
  H.Handles[key]=id;used[id]=true
 end
 return true
end
function H.ReadyForAction(a,mode)
 if mode~="Money" and H.GameElapsed()+.015<a.Time then return false end
 if mode=="Hybrid" and H.Wave<a.Wave then return false end
 if a.Cost>0 then local cash=H.Cash();if not cash or cash<a.Cost then return false end end
 return true
end
function H.SpawnAction(a,serial)
 local entry=H.TowerData.ByName[a.Name];if not entry then return false,"Unit no longer exists" end
 local ok,loadout=H.Call("DataService","GetDataValue","Loadout")
 if not ok then return false,loadout end
 local towerKey
 for _,unit in pairs(type(loadout)=="table" and loadout or {}) do if type(unit)=="table" and unit.Name==a.Name and type(unit.Key)=="string" then towerKey=unit.Key;break end end
 if not towerKey then return false,"Equip "..a.Name.." before playback" end
 local round=H.Round;local pos=H.Position(a.Position)
 local called,result=H.Call("TowerService","SpawnNewTower",{towerIndex=entry.Index,towerKey=towerKey,spawnLocation=pos})
 -- An RPC timeout may hide an accepted placement. Never blindly place again.
 if not called then return false,"Placement outcome unknown; stopped to prevent duplicate units" end
 if not H.Running or round~=H.Round then return false,"Round changed" end
 local id=type(result)=="table" and result.TowerId
 if not id then return false,"Placement rejected by game" end
 H.Handles[a.Unit]=id
 if not H.TowerClient.ActiveTowers[id] then
  local assets=H.Module(RS,"Shared/Modules/Utils/TowerAssets",true)
  local radius=assets.GetPlacementRadius(a.Name)
  local model=H.TowerClient._CreateTowerModel(a.Name,pos,0,result.SkinName)
  if model and radius then H.TowerClient.RegisterTower(P,id,{towerName=a.Name,towerModel=model,position=pos,borderData={x=pos.X,z=pos.Z,r=radius}}) end
 end
 return H.Wait(function() local t=H.Troops()[id];return t and t.Name==a.Name end,serial,8)
end
function H.PlayAction(a,serial)
 if a.Kind=="Place" then return H.SpawnAction(a,serial) end
 local id=H.Handles[a.Unit];local t=id and H.Troops()[id]
 if not t then return false,"Recorded unit missing: "..a.Unit end
 if a.Kind=="Upgrade" then
  if t.Level>=a.Level then return true end
  if t.Level~=a.Level-1 then return false,"Upgrade sequence mismatch" end
  local cost=H.Cost(t.Name,a.Level);if not cost then return false,"Upgrade no longer exists" end
  local ready,why=H.Wait(function() return (H.Cash() or -1)>=math.max(a.Cost,cost) end,serial)
  if not ready then return false,why end
  local ok,result=H.Call("TowerService","UpgradeTower",id)
  if not ok or not result then return false,"Upgrade rejected or unconfirmed" end
  return H.Wait(function() local unit=H.Troops()[id];return unit and unit.Level>=a.Level end,serial,8)
 elseif a.Kind=="Sell" then
  local ok,result=H.Call("TowerService","SellTower",id);if not ok or not result then return false,"Sell rejected" end
  local sold,why=H.Wait(function() return not H.Troops()[id] end,serial,8)
  if sold then H.Handles[a.Unit]=nil end;return sold,why
 elseif a.Kind=="Target" then
  if t.Target==a.Target then return true end
  local ok,result=H.Call("TowerService","SetTargetMode",{towerId=id,targetMode=a.Target})
  if not ok or not result then return false,"Target change rejected" end
  return H.Wait(function() local unit=H.Troops()[id];return unit and unit.Target==a.Target end,serial,8)
 elseif a.Kind=="Ability" then
  local ready,why=H.Wait(function() return H.Skills.CanUseSkill(id,a.Skill) end,serial)
  if not ready then return false,why end
  local ok,result=pcall(H.Skills.UseSkill,id,a.Skill)
  return ok and result==true,ok and "Ability rejected" or result
 end
 return false,"Unknown action"
end
function H.StartPlayback()
 if H.Playing then return false,"Playback is already running" end
 if H.Recording then return false,"Stop recording first" end
 if game.PlaceId~=H.MatchId or not H.Active or H.Ended then return false,"Waiting for an active match" end
 local valid,why=H.ValidMacro(H.MacroData());if not valid or #H.Actions==0 then return false,why or "Selected macro is empty" end
 if H.RecordMap and H.LiveMap() and H.RecordMap~=H.LiveMap() then return false,"Macro belongs to another map" end
 H.Serial=H.Serial+1;local serial=H.Serial;local mode=S.PlaybackMode
 H.Playing=true;H.Handles={};H.PlaybackIndex=0
 task.spawn(function()
  local ok,reason=pcall(function()
   local bound,message=H.BindExisting(serial);assert(bound,message)
   for index,a in ipairs(H.Actions) do
    H.Status="Playback "..index.." / "..#H.Actions
    local ready,err=H.Wait(function() return H.ReadyForAction(a,mode) end,serial);assert(ready,err)
    local done,failure=H.PlayAction(a,serial);assert(done,failure)
    if serial~=H.Serial then return end;H.PlaybackIndex=index
   end
  end)
  if serial==H.Serial then H.Playing=false;H.Status=ok and "Playback complete" or "Playback stopped: "..tostring(reason);if not ok then H.Error("Playback",reason) end end
 end)
 return true
end
function H.InstallRecorder()
 if not H.TowerClient then return end
 H.Wrap(H.TowerClient,"RegisterTower",function(args)
  local id=args[2];H.RegisterReceipt(id,H.TowerClient.ActiveTowers[id])
 end)
 H.Connect(H.Signals.TowerUpdated,function(id,t) H.CheckUnit(id,t) end)
 H.Connect(H.Signals.ChangeTargetRequested,function(id)
  local round=H.Round
  task.spawn(function() for _=1,30 do
   if not H.Running or H.Round~=round then return end
   local t=H.Troops()[id];if t then H.CheckUnit(id,t) end;task.wait(.05)
  end end)
 end)
 H.Connect(H.Signals.SellRequested,function(id) H.SellIntent=H.SellIntent or {};H.SellIntent[id]=os.clock() end)
 H.Connect(H.Signals.TowerDestroyed,function(id)
  if H.SellIntent and H.SellIntent[id] and os.clock()-H.SellIntent[id]<15 then H.Capture("Sell",id,nil,0) end
  H.Known[id]=nil;if H.SellIntent then H.SellIntent[id]=nil end
 end)
 H.Wrap(H.Renderer,"OnSkillTriggered",function(args)
  if H.Troops()[args[1]] then H.Capture("Ability",args[1],{Skill=args[2]},0) end
 end)
end

function H.Snapshot()
 local final=H.Final;local map=H.LiveMap();local info=map and H.MapData[map]
 return {Lobby=game.PlaceId==H.LobbyId,Active=H.Active and not H.Ended,Round=H.Round,
  Final=H.Ended==true,Outcome=final and final.Outcome,Rewards=final and final.Rewards or {},
  TrustedOutcome=true,TrustedRewards=final and final.Complete==true,Map=info and info.MapName or map,
  Mode=H.LiveDifficulty(),SelectedMap=S.Map,SelectedMode=S.Difficulty,Wave=H.Wave,
  Recording=H.Recording,Playing=H.Playing,Macro=S.Profile,ActionIndex=H.PlaybackIndex or 0,
  ActionTotal=#H.Actions,Status=H.Status.." | Cash: "..tostring(H.Cash() or "—")}
end
function H.RecordMaterial(name,amount)
 if not (H.Active or H.Ended and H.Final) then return end
 if type(name)~="string" or not H.MaterialCatalog[name] then return end
 if type(amount)~="number" or amount<=0 or amount>=1e12 or amount%1~=0 then return end
 local receipt=H.Ended and H.Final
 local rewards=receipt and receipt.Rewards or H.MaterialRewards
 rewards[name]=(rewards[name] or 0)+amount
 rewards["Materials Gained"]=(rewards["Materials Gained"] or 0)+amount
 if receipt and receipt.Complete and H.AFKDashboard then
  H.AFKDashboard.Observe()
 end
end
function H.EndMatch(isWin)
 if type(isWin)~="boolean" or H.Ended then return end
 -- Stop recording before unit cleanup. Save the explicit result before any teleport/replay.
 if H.Recording then H.StopRecord(true) end
 H.StopPlayback();H.Active=false;H.Ended=true;H.EndAt=os.clock();H.Status=isWin and "Victory" or "Defeat"
 local receipt={Outcome=isWin and "Win" or "Loss",Rewards=H.MaterialRewards,Round=H.Round,At=os.clock(),Complete=false}
 H.Final=receipt;H.Results[#H.Results+1]=receipt;if #H.Results>16 then table.remove(H.Results,1) end
 S.ReturnCount=S.ReturnCount+1;H.SaveConfig()
 if H.AFKDashboard then H.AFKDashboard.Observe();receipt.Key=H.AFKDashboard.RoundKey;H.AFKDashboard.Save() end
end
function H.ResultRewards(isWin,coins,exp,aether)
 if type(isWin)~="boolean" then return end
 if not H.Ended and #H.Results==0 then H.EndMatch(isWin) end
 local receipt
 for _,r in ipairs(H.Results) do if not r.Complete and r.Outcome==(isWin and "Win" or "Loss") then receipt=r;break end end
 if not receipt then return end
 for name,value in pairs({Coins=coins,EXP=exp,Aether=aether}) do
  if type(value)=="number" and value==value and value>=0 and value<1e12 then receipt.Rewards[name]=value end
 end
 receipt.Complete=true
 local dashboard=H.AFKDashboard
 if dashboard then
  if receipt==H.Final and H.Ended then dashboard.Observe();receipt.Key=receipt.Key or dashboard.RoundKey
  elseif receipt.Key then dashboard.Session.Apply(receipt.Key,receipt.Outcome,receipt.Rewards) end
  dashboard.Persist()
 end
 H.Job("Webhook",function() H.SendWebhook(false,receipt) end)
end
function H.NewRound()
 if H.Recording then H.StopRecord(true) end
 H.StopPlayback();H.Round=H.Round+1;H.RoundStartClock=H.Clock();H.Active=false;H.Ended=false
 H.MaterialRewards={}
 H.Wave=0;H.Final=nil;H.EndAt=nil;H.AutoPlayedRound=nil;H.Handles={};H.Known={};H.SellIntent={}
 H.CanSkip=false;H.SkipVotedWave=nil
 H.Next.Ready=0;H.Next.Speed=0;H.Next.Skip=0;H.Next.End=0;H.SoldRound=nil;H.EndAttempts=0;H.Status="Waiting for match"
end
function H.SendWebhook(test,receipt)
 if not test and not S.WebhookEnabled then return false,"Webhook disabled" end
 local url=tostring(S.WebhookURL)
 if not (url:match("^https://discord%.com/api/webhooks/%d+/[%w_%-]+$") or url:match("^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$")) then return false,"Invalid Discord webhook URL" end
 local request=http_request or request or syn and syn.request
 if type(request)~="function" then return false,"HTTP request API unavailable" end
 local fields={}
 if receipt then
  fields[#fields+1]={name="Result",value=receipt.Outcome,inline=true}
  for _,name in ipairs({"Coins","EXP","Aether"}) do local value=receipt.Rewards[name]
   if value~=nil then fields[#fields+1]={name=name,value="+"..tostring(value),inline=true} end
  end
 end
 if H.AFKDashboard then local d=H.AFKDashboard.Session.Snapshot()
  fields[#fields+1]={name="Session",value=tostring(d.Wins).." wins · "..tostring(d.Losses).." losses",inline=false}
 end
 local body=(assert(loadstring([============================[
-- Presentation only: consumes the existing report and confirmed client snapshots.
-- No requests, remotes, listeners, timers or account mutations.
-- KERO_MATCH_WEBHOOK_FORMAT_V1
return function(payload,meta)
 meta=meta or {}
 local old=type(payload)=="table"and type(payload.embeds)=="table"and payload.embeds[1]or {}
 local reportTitle=tostring(old.title or ""):lower()
 if reportTitle:find("summon",1,true)or reportTitle:find("trait",1,true)then return payload end
 local owner,state,receipt=meta.Owner or {},meta.State or {},meta.Receipt or {}
 local function safe(fn,...)if type(fn)~="function"then return end;local ok,v=pcall(fn,...);if ok then return v end end
 local function finite(v)return type(v)=="number"and v==v and v>=0 and v<1e12 end
 local function text(v)
  if v==nil or v==""then return "Unavailable"end
  return tostring(v):gsub("@","＠"):gsub("|","¦")
 end
 local function amount(v)
  if not finite(v)then return text(v)end
  local whole=math.floor(v);local result=tostring(whole)
  while true do local n;result,n=result:gsub("^(%d+)(%d%d%d)","%1,%2");if n==0 then break end end
  if v~=whole then result=result..string.format("%.2f",v-whole):sub(2):gsub("0+$","")end
  return "+"..result
 end
 local function duration(v)
  if finite(v)then return string.format("%02d:%02d",math.floor(v/60),math.floor(v%60))end
  return text(v):gsub("⏱️%s*",""):gsub("^%s+","")
 end
 local function plain(v)return tostring(v or ""):gsub("%*",""):gsub("`","")end
 local previous={};for _,field in ipairs(old.fields or {})do if type(field)=="table"and type(field.name)=="string"then previous[field.name]=field.value end end
 local description=tostring(old.description or "")
 local function line(label)
  for row in description:gmatch("[^\r\n]+")do
   local clean=plain(row);local name,value=clean:match("^%s*([^:]+):%s*(.*)$")
   if name and name:lower()==label:lower()then return value end
  end
 end
 local snapshot={};local dashboard=owner.AFKDashboard
 -- A late reward callback must not borrow the next round's map/wave.
 local sameRound=receipt.Round==nil or owner.Round==nil or receipt.Round==owner.Round
 if sameRound then
  local value=safe(owner.Snapshot)
  if type(value)=="table"then snapshot=value
  elseif dashboard and type(dashboard.Snapshot)=="table"then snapshot=dashboard.Snapshot end
 end
 local session=dashboard and dashboard.Session and safe(dashboard.Session.Snapshot)or {}
 if type(session)~="table"then session={}end
 local native=type(state.Result)=="table"and state.Result or {}
 local outcome=receipt.Outcome or snapshot.Outcome or state.LastResult
 if outcome==nil and type(receipt.victory)=="boolean"then outcome=receipt.victory and "Win"or "Loss"end
 if outcome==nil and type(native.victory)=="boolean"then outcome=native.victory and "Win"or "Loss"end
 local title=tostring(old.title or "");local lower=title:lower()
 local test=meta.Test==true or receipt.Outcome=="Test"or lower:find("test",1,true)~=nil or lower:find("connected",1,true)~=nil
 if not outcome then
  outcome=previous.Result or line("Result")
  if not outcome and lower:find("victory",1,true)then outcome="Win"end
  if not outcome and lower:find("defeat",1,true)then outcome="Loss"end
 end
 local result
 if outcome=="Win"or outcome=="Victory"then result="Victory"
 elseif outcome=="Loss"or outcome=="Lost"or outcome=="Defeat"then result="Defeat"
 elseif outcome=="Draw"then result="Draw"else result="Unavailable"end
 if test then result="Webhook Test"end
 local map=receipt.Map or snapshot.Map or line("Map")or line("Stage")
 local mode=receipt.Mode or snapshot.Mode or line("Mode")or line("Difficulty")
 if meta.Map~=nil then map=meta.Map end;if meta.Mode~=nil then mode=meta.Mode end
 local wave=receipt.Wave or snapshot.Wave or native.wavesBeaten or line("Wave")or line("Waves")
 if wave==nil and sameRound then wave=safe(owner.Wave)or owner.Wave or state.Wave end
 if type(wave)=="function"then wave=nil end
 local player=meta.Player
 if not player and game then player=safe(function()return game:GetService("Players").LocalPlayer end)end
 local hidden=state.WebhookHideUser==true or state.HideName==true or description:lower():find("hidden",1,true)~=nil
 local playerName=hidden and "Hidden"or player and player.Name or line("Player")
 local fields={{name="Player Info",value="👤 Name: ||"..text(playerName).."||\n🌊 Waves: "..text(wave).."\n🎮 Matches: "..text(session.Completed or meta.Matches or state.MainMatches),inline=false}}
 local elapsed=receipt.Duration or receipt.duration or native.duration or previous["Clear Time"]or previous.Duration
 if elapsed==nil and sameRound then
  if finite(owner.RoundStartClock)and owner.RoundStartClock>0 then elapsed=safe(owner.GameElapsed)
  elseif finite(state.MatchStartedAt)and state.MatchStartedAt>0 and os then elapsed=math.max(0,os.clock()-state.MatchStartedAt)end
 end
 fields[#fields+1]={name="Clear Time",value="⏱️ "..duration(elapsed),inline=true}
 local rewards=meta.Rewards or receipt.Rewards or snapshot.Rewards
 local rewardLines={}
 local icons={Coins="💵",Gold="💵",Cash="💵",EXP="⭐",Exp="⭐",Aether="💠",Gems="💎",Candy="🍬",["Toilet Coins"]="🪙",["Quest Points"]="🎯"}
 if type(rewards)=="table"then
  local order={Coins=1,Gold=2,Cash=3,EXP=4,Exp=4,Gems=5,Aether=6}
  local names={};for name,value in pairs(rewards)do if finite(value)then names[#names+1]=tostring(name)end end
  table.sort(names,function(a,b)local x,y=order[a]or 100,order[b]or 100;if x~=y then return x<y end;return a<b end)
  for _,name in ipairs(names)do rewardLines[#rewardLines+1]=(icons[name]or "📦").." "..text(name)..": "..amount(rewards[name])end
 end
 if #rewardLines==0 then
  if previous["Match Rewards"]then rewardLines[1]=tostring(previous["Match Rewards"])end
  for _,field in ipairs(old.fields or {})do
   if field.name~="Result"and field.name~="Session"and field.name~="Player Info"and field.name~="Player"and field.name~="Clear Time"and field.name~="Duration"and field.name~="Match"and field.name~="Account Totals"and field.name~="Match Rewards"and field.name~="Waves"and field.name~="Matches"then
    rewardLines[#rewardLines+1]=text(field.name)..": "..tostring(field.value or "Unavailable")
   end
  end
 end
 if #rewardLines==0 and previous["Match Rewards"]then rewardLines[1]=tostring(previous["Match Rewards"])end
 fields[#fields+1]={name="Match Rewards",value=#rewardLines>0 and table.concat(rewardLines,"\n"):sub(1,1024)or "Unavailable",inline=false}
 -- Preserve existing supplemental report data rather than dropping it during layout changes.
 local stats={}
 if previous.Match then stats[#stats+1]=tostring(previous.Match)end
 if previous.Session then stats[#stats+1]=tostring(previous.Session)end
 for row in description:gmatch("[^\r\n]+")do
  local name=plain(row):match("^%s*([^:]+):")
  if name and(name=="Cash"or name=="Place ID"or name=="Base HP")then stats[#stats+1]=row end
 end
 if #stats>0 then fields[#fields+1]={name="Match Stats",value=table.concat(stats,"\n"):sub(1,1024),inline=false}end
 if previous["Account Totals"]then fields[#fields+1]={name="Account Totals",value=tostring(previous["Account Totals"]):sub(1,1024),inline=false}end
 local embed={title=text(meta.Game)..(test and " Webhook Test"or " Match Report"),
  description="**Stage:** "..text(map).."\n**Mode:** "..text(mode).."\n**Result:** "..result,
  color=result=="Victory"and 65280 or result=="Defeat"and 16711680 or 16776960,fields=fields,
  footer={text="Made By Kero",icon_url="https://i.postimg.cc/HWKcyfKJ/download-(2).jpg"},
  image={url="https://i.postimg.cc/1RYRdwrS/Bo-suu-tap.jpg"}}
 if DateTime then embed.timestamp=DateTime.now():ToIsoDate()elseif os and os.date then embed.timestamp=os.date("!%Y-%m-%dT%H:%M:%SZ")end
 local out={};for key,value in pairs(payload)do out[key]=value end
 out.embeds={embed};out.username=out.username or "Kero Hub"
 out.allowed_mentions=out.allowed_mentions or {parse={}}
 return out
end
]============================],"Kero.MatchWebhook.V1"))())({username="Kero Hub",embeds={{title=test and "Aether TD · Webhook test" or "Aether TD · Match complete",
  description=S.WebhookHideUser and "Hidden account" or P.DisplayName.." (@"..P.Name..")",fields=fields,color=7642111}}},{Game="Aether Tower Defense",Owner=H,State=S,Player=P,Receipt=receipt,Test=test})
 local ok,response=pcall(request,{Url=url,Method="POST",Headers={["Content-Type"]="application/json"},Body=HTTP:JSONEncode(body)})
 local status=ok and type(response)=="table" and tonumber(response.StatusCode)
 return status and status>=200 and status<300 or false,ok and "Webhook rejected" or "Webhook request failed"
end
function H.JoinStep()
 if not H.Party or not S.AutoJoin or not H.Due("Join",S.JoinDelay) then return end
 H.Job("Join",function()
  local entry=H.MapData[S.Map];if not entry then H.Status="Choose an available map";return end
  if not table.find(entry.Difficulties,S.Difficulty) then S.Difficulty=entry.Difficulties[1];H.QueueSave() end
  local clears=H.Data and H.Data.MapClears() or {}
  if not H.Progression.IsUnlocked(S.Map,clears) then H.Status="Selected map is locked";return end
  local party=H.Party:GetCachedParty();local settings={Map=S.Map,Difficulty=S.Difficulty}
  if party and party.LeaderUserId~=P.UserId then H.Status="Waiting for party leader";return end
  if party and party.State~="Open" and party.State~="Retryable" then H.Status="Party is starting";return end
  local round=H.Round
  if not party then
   local result=H.Await(H.Party:CreateParty(settings))
   if not result.Success then H.Status="Join: "..tostring(result.Code);return end
   party=result.Data
  elseif party.State=="Open" and (party.Settings.Map~=S.Map or party.Settings.Difficulty~=S.Difficulty) then
   local result=H.Await(H.Party:UpdateSettings(settings))
   if not result.Success then H.Status="Join: "..tostring(result.Code);return end
   party=result.Data
  end
  if not H.Running or not S.AutoJoin or H.Round~=round then return end
  if party and party.Settings and (party.Settings.Map~=S.Map or party.Settings.Difficulty~=S.Difficulty) then H.Status="Party settings differ from selection";return end
  H.QueueTeleport();local result=H.Await(H.Party:StartParty())
  H.Next.Join=os.clock()+(result.Success and 15 or 3)
  H.Status=result.Success and "Joining match" or "Join: "..tostring(result.Code)
 end)
end
function H.ApplySummonFilters()
 local chosen={};for k,v in pairs(S.SellRarities) do if type(k)=="number" then chosen[v]=true elseif v then chosen[k]=true end end
 local data=H.Module(RS,"Settings/Data/SettingsData",true)
 for key,entry in pairs(data.ByName) do if entry.Category=="Auto Sell" and key:sub(1,3)=="AS_" then
  H.NativeSettings.ApplySetting(key,chosen[key:sub(4)]==true)
 end end
 H.Await(H.NativeSettings.FlushAutoSellSettings())
end
function H.SummonStep()
 if not S.AutoSummon or not H.Inventory or not H.Due("Summon",S.SummonDelay) then return end
 H.Job("Summon",function()
  local amount=tonumber(S.Amount)==1 and 1 or 10
  if #H.Inventory.GetTowerIds()+amount>H.Inventory.GetTowerCapacity() then H.Status="Summon paused: inventory full";return end
  if H.Data.Coins()<=0 then H.Status="Summon paused: insufficient Coins";return end
  H.ApplySummonFilters();if not H.Running or not S.AutoSummon then return end
  local ok,result=H.Call("SummonService","DoSummon",amount)
  H.Status=ok and type(result)=="table" and result.Success and "Summon complete" or "Summon paused: rejected or insufficient Coins"
 end)
end
function H.TraitStep()
 if not S.AutoTrait or not H.TraitClient or not H.Due("Trait",S.TraitDelay) then return end
 H.Job("Trait",function()
  local selected=H.TraitChoices and H.TraitChoices[S.TraitUnit]
  if not selected then S.AutoTrait=false;H.Notify("Select a trait unit first");H.QueueSave();return end
  local wanted={};for k,v in pairs(S.TraitTargets) do if type(k)=="number" then wanted[v]=true elseif v then wanted[k]=true end end
  if not next(wanted) then S.AutoTrait=false;H.Notify("Select at least one target trait");H.QueueSave();return end
  local tower=H.Inventory.GetTower(selected.Name,selected.Key)
  if not tower or S.ProtectLocked and tower.Locked or tower and wanted[tower.Trait] then
   S.AutoTrait=false;H.Notify(tower and wanted[tower.Trait] and "Target trait reached" or "Unit unavailable or locked");H.QueueSave();return
  end
  local ok,value=pcall(function() return H.Await(H.TraitClient.Roll(selected.Name,selected.Key)) end)
  if not ok or value~=true then S.AutoTrait=false;H.QueueSave();H.Notify("Trait roll stopped: protected trait, rejected roll or insufficient Aether");return end
  local fresh=H.Inventory.GetTower(selected.Name,selected.Key)
  if fresh and wanted[fresh.Trait] then S.AutoTrait=false;H.QueueSave();H.Notify("Target trait reached: "..fresh.Trait) end
 end)
end
function H.MatchStep()
 if not H.GameClient then return end
 H.ManageSkip()
 if not H.Ended then H.Active=H.GameClient.IsGameStarted==true;H.Wave=H.GameClient.CurrentWave or H.Wave end
 if S.AutoReady and not H.Active and not H.Ended and H.Due("Ready",4) then H.Call("GameEvent","Ready") end
 if H.Active and not H.Ended then
  if S.AutoSkip and H.Due("Skip",S.SkipDelay) then
   local stop=false;for v in tostring(S.StopSkipAt):gmatch("%d+") do if tonumber(v)==H.Wave then stop=true end end
   -- Use manual votes so the stop-wave list cannot be bypassed by the game's AutoSkip setting.
   local frame=P:FindFirstChildOfClass("PlayerGui")
   frame=frame and frame:FindFirstChild("SkipFrame",true)
   local title=frame and frame:FindFirstChild("Title",true)
   local offered=frame and frame.Visible and title and title.Text=="Skip?"
   if not stop and H.SkipManaged and H.SkipVotedWave~=H.Wave and (H.CanSkip or offered) then
    local ok=H.Call("GameEvent","VoteSkip")
    if ok then H.SkipVotedWave=H.Wave;H.CanSkip=false end
   end
  end
  if S.AutoSpeed and H.Due("Speed",5) and tonumber(S.Speed)~=H.Time:GetGameSpeed() then
   H.Job("Speed",function() local ok,changed=pcall(H.Time.SetGameSpeed,H.Time,tonumber(S.Speed))
    if not ok or not changed then H.Next.Speed=os.clock()+30;H.Status="Speed not applied; check speed entitlement" end
   end)
  end
  if S.AutoPlayback and H.AutoPlayedRound~=H.Round and not H.Recording and not H.Playing then
   H.AutoPlayedRound=H.Round;local ok,why=H.StartPlayback();if not ok then H.Notify(why) end
  end
  if S.AutoAbility and not H.Playing and not H.Recording and H.Due("Ability",S.AbilityDelay) then
   H.Job("Ability",function()
    for name,group in pairs(H.Skills.GroupByName or {}) do for id in pairs(group.Towers) do
     if not H.Running or not S.AutoAbility or H.Ended or H.Playing or H.Recording then return end
     if H.Troops()[id] and H.Skills.CanUseSkill(id,name) then pcall(H.Skills.UseSkill,id,name) end
    end end
   end)
  end
  if S.AutoSell and not H.Playing and not H.Recording and H.Wave>=S.SellWave and H.SoldRound~=H.Round and H.Due("Sell",S.SellDelay) then
   H.Job("Sell",function()
    local round=H.Round
    for id in pairs(H.Troops()) do
     if not H.Running or H.Round~=round or H.Ended or not S.AutoSell then return end
     H.Call("TowerService","SellTower",id);task.wait(.1)
    end
    if not next(H.Troops()) then H.SoldRound=round end
   end)
  end
 end
end
function H.EndStep()
 if not H.Ended or not H.Final then return end
 local shouldReturn=S.ReturnAfter and (S.ReturnPending or S.ReturnCount>=S.MatchLimit)
 local action=shouldReturn and "Return to Lobby" or S.EndAction
 if action=="None" then return end
 -- Give the native result calculation time to enrich the already-persisted outcome.
 local waitTime=H.Final.Complete and S.EndDelay or math.max(S.EndDelay,8)
 if os.clock()-H.EndAt<waitTime or not H.Due("End",5) then return end
 H.EndAttempts=(H.EndAttempts or 0)+1
 if H.EndAttempts>5 then H.Next.End=os.clock()+30;H.EndAttempts=0;return end
 if shouldReturn and not S.ReturnPending then
  S.ReturnPending=true;S.AutoJoin=false;H.SaveConfig()
 end
 H.QueueTeleport()
 if action=="Return to Lobby" then
  H.Call("GameEvent","TeleportToLobby")
 else H.Call("GameEvent","VoteRestart") end
end
function H.ManageSkip()
 if not H.MatchSettings or not H.Due("SkipSetting",1) then return end
 H.Job("SkipSetting",function()
  local settings=H.MatchSettings.GetSettings()
  if S.AutoSkip then
   if H.PreviousAutoSkip==nil then H.PreviousAutoSkip=settings.AutoSkip==true end
   if settings.AutoSkip~=false then H.MatchSettings.ApplySetting("AutoSkip",false) end
   H.SkipManaged=true
  elseif H.PreviousAutoSkip~=nil then
   if settings.AutoSkip==false then H.MatchSettings.ApplySetting("AutoSkip",H.PreviousAutoSkip) end
   H.PreviousAutoSkip=nil;H.SkipManaged=false
  end
 end)
end
function H.InstallEvents()
 if not H.Signals then return end
 H.InstallRecorder()
 local itemData=H.Module(RS,"Settings/Data/ItemData",false)
 H.MaterialCatalog=itemData and itemData.ByName or {}
 local loot=H.Module(RS,"Shared/Services/System/LootClient",false)
 H.Wrap(loot,"AnimateDrop",function(args)
  H.RecordMaterial(args[2],args[3])
 end)
 H.Connect(H.Signals.WaveStarted,function(wave) H.Active=true;H.Ended=false;H.Wave=wave;H.Status="In match · Wave "..tostring(wave) end)
 H.Connect(H.Signals.GameEnding,H.EndMatch)
 H.Connect(H.Signals.GameOver,H.ResultRewards)
 H.Connect(H.Signals.Restarted,H.NewRound)
 H.Connect(H.Signals.CanSkip,function() H.CanSkip=true end)
 H.Connect(H.Signals.TowerSelected,function(id) local t=H.Troops()[id];if t then H.CheckUnit(id,t) end end)
 H.Connect(H.Signals.CashChanged,function() if H.Playing then H.LastCashChange=os.clock() end end)
 -- If the game's built-in auto skip is enabled, switch it off only while this hub manages skip votes.
 local settings=H.Module(RS,"Shared/Services/System/SettingsClient",false)
 H.MatchSettings=settings
 H.Restorers[#H.Restorers+1]=function()
  if H.PreviousAutoSkip~=nil and settings and settings.GetSettings().AutoSkip==false then settings.ApplySetting("AutoSkip",H.PreviousAutoSkip) end
 end
end
function H.ExportDebug()
 local settings={};for k,v in pairs(S) do if k~="WebhookURL" then settings[k]=v end end
 local units={};for id,t in pairs(H.Troops()) do units[#units+1]={Id=id,Name=t.Name,Level=t.Level,Target=t.Target,Position=H.PackPosition(t.Position),StunRemaining=t.StunRemaining} end
 local data={Game="Aether Tower Defense",Build=H.Build,PlaceId=game.PlaceId,JobId=game.JobId,Status=H.Status,
  Settings=settings,Errors=H.Errors,Wave=H.Wave,Round=H.Round,Recording=H.Recording==true,Playing=H.Playing==true,
  Actions=H.Actions,Existing=H.Existing,Units=units,Result=H.Final,FileAPIs=H.FS==true,Clock=H.Clock(),Cash=H.Cash()}
 local folder="kerohub_debug";local file=folder.."/Aether_TD_"..os.time()..".json"
 if H.FS then local ok,why=pcall(function() if not isfolder(folder) then makefolder(folder) end;writefile(file,HTTP:JSONEncode(data)) end)
  H.Notify(ok and "Debug exported: "..file or "Debug export failed: "..tostring(why))
 elseif type(setclipboard)=="function" then setclipboard(HTTP:JSONEncode(data));H.Notify("Debug copied to clipboard")
 else H.Notify("Debug export requires file or clipboard APIs") end
end
H.InstallEvents()


function H.Restore(cache)
    for object,values in pairs(cache)do for key,value in pairs(values)do pcall(function()object[key]=value end)end;cache[object]=nil end
end
function H.SetFPS(enabled)
    H.NativeGraphics=enabled;H.Next.Graphics=0
    H.FPSGeneration=(H.FPSGeneration or 0)+1;local generation=H.FPSGeneration
    if H.FPSConnection then H.FPSConnection:Disconnect();H.FPSConnection=nil end
    if not enabled then H.Restore(H.FPS);return end
    local function values(o)
        if o:IsA("Decal")and o.Name:lower()=="face"and P.Character and o:IsDescendantOf(P.Character)then return end
        if o:IsA("BasePart")then return {CastShadow=false,Material=Enum.Material.SmoothPlastic,Reflectance=0}
        elseif o:IsA("Decal")or o:IsA("Texture")then return {Transparency=1}
        elseif o:IsA("ParticleEmitter")or o:IsA("Trail")or o:IsA("Beam")or o:IsA("Smoke")or o:IsA("Fire")or o:IsA("Sparkles")or o:IsA("PostEffect")then return {Enabled=false}end
    end
    local function apply(o,properties)
        if H.FPS[o]then return end
        local saved={};for key,value in pairs(properties)do pcall(function()saved[key]=o[key];o[key]=value end)end;H.FPS[o]=saved
    end
    local pending,queued,head,tail,working={},setmetatable({},{__mode="k"}),1,0,false
    local function queue(o)
        if H.FPS[o]or queued[o]then return end
        local properties=values(o);if not properties then return end
        tail=tail+1;pending[tail]={o,properties};queued[o]=true
        if working then return end;working=true
        task.defer(function()
            local at=os.clock();local work=0
            while H.Running and S.FPSBoost and H.FPSGeneration==generation and head<=tail do
                local entry=pending[head];pending[head]=nil;head=head+1;queued[entry[1]]=nil
                if entry[1].Parent then apply(entry[1],entry[2])end
                work=work+1;if work%16==0 and os.clock()-at>=.001 then task.wait();at=os.clock()end
            end
            pending={};head=1;tail=0;working=false
        end)
    end
    H.FPSConnection=WS.DescendantAdded:Connect(queue)
    local lighting=game:GetService("Lighting")
    apply(lighting,{GlobalShadows=false,EnvironmentDiffuseScale=0,EnvironmentSpecularScale=0})
    task.spawn(function()
        local at=os.clock()
        for _,root in ipairs({WS,lighting})do for _,o in ipairs(root:GetDescendants())do
            if not H.Running or not S.FPSBoost or H.FPSGeneration~=generation then return end
            queue(o);if os.clock()-at>=.001 then task.wait();at=os.clock()end
        end end
    end)
end
function H.SetHide(enabled)
    H.HideGeneration=(H.HideGeneration or 0)+1;local generation=H.HideGeneration
    for _,c in ipairs(H.HideConnections or {})do c:Disconnect()end;H.HideConnections={}
    for _,entry in pairs(H.HideWatches or {})do entry.Text:Disconnect();if entry.Destroy then entry.Destroy:Disconnect()end end;H.HideWatches=setmetatable({},{__mode="k"})
    if not enabled then H.Restore(H.Hidden);return end
    local function mask(text)
        for _,name in ipairs({P.Name,P.DisplayName})do
            if name~=""then text=text:gsub("%f[%w_]"..name:gsub("(%W)","%%%1").."%f[^%w_]","Player")end
        end;return text
    end
    local function bind(o)
        if o:IsA("Humanoid")and P.Character and o:IsDescendantOf(P.Character)then
            if not H.Hidden[o]then H.Hidden[o]={DisplayDistanceType=o.DisplayDistanceType}end;o.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None
        elseif o:IsA("TextLabel")or o:IsA("TextButton")then
            local text=o.Text
            local name=o.Name:lower()
            local identityLabel=name=="username"or name=="displayname"or name=="playername"or name=="namelabel"or name=="playerlabel"or name=="ownername"
            if H.HideWatches[o]or (mask(text)==text and not identityLabel and not (H.IsHideNameLabel and H.IsHideNameLabel(o)))then return end
            local lastMasked
            local function update()
                if not H.Running or not S.HideName then return end
                local raw=o.Text
                if raw==lastMasked then return end
                local changed=mask(raw)
                if changed~=raw then
                    H.Hidden[o]={Text=raw}
                    lastMasked=changed
                    o.Text=changed
                elseif H.Hidden[o]and H.Hidden[o].Text then
                    H.Hidden[o]=nil
                    lastMasked=nil
                end
            end
            local c=o:GetPropertyChangedSignal("Text"):Connect(update);local entry={Text=c};H.HideWatches[o]=entry
            if o.Destroying then entry.Destroy=o.Destroying:Connect(function()c:Disconnect();H.HideWatches[o]=nil end)end
            update()
        end
    end
    local roots={};local pg=P:FindFirstChildOfClass("PlayerGui");if pg then roots[#roots+1]=pg end
    local coreOK,core=pcall(game.GetService,game,"CoreGui");if coreOK and core then roots[#roots+1]=core end
    if P.Character then roots[#roots+1]=P.Character end
    for _,root in ipairs(roots)do
        if root then
            H.HideConnections[#H.HideConnections+1]=root.DescendantAdded:Connect(function(o)task.defer(function()if H.Running and S.HideName and generation==H.HideGeneration then pcall(bind,o)end end)end)
            task.spawn(function()
                local at=os.clock()
                local ok,objects=pcall(root.GetDescendants,root);if not ok then return end
                for _,o in ipairs(objects)do
                    if not H.Running or not S.HideName or generation~=H.HideGeneration then return end
                    pcall(bind,o);if os.clock()-at>=.001 then task.wait();at=os.clock()end
                end
            end)
        end
    end
end


function H.UIUpdate()
 if not H.Window then return end
 local function title(key,value) local w=H.Widgets[key];if w and w.SetTitle then w:SetTitle(value) end end
 local function desc(key,value) local w=H.Widgets[key];if w and w.SetDesc then w:SetDesc(value) end end
 H.Syncing=true
 title("State","State: "..(H.Recording and "Recording" or H.Playing and "Playback" or "Idle"))
 desc("State",H.Status)
 desc("Live","Wave "..H.Wave.." | "..S.PlaybackMode.." | Cash: "..tostring(H.Cash() or "—").." | "..tostring(H.LiveMap() or S.Map))
 title("Actions","Recorded actions: "..#H.Actions)
 desc("Actions","Selected: "..(S.Profile~="" and S.Profile or "None")..(H.Playing and " | "..tostring(H.PlaybackIndex or 0).." / "..#H.Actions or ""))
 for key,value in pairs({Record=H.Recording==true,Playback=S.AutoPlayback,AutoTrait=S.AutoTrait}) do local w=H.Widgets[key];if w then w:Set(value) end end
 H.Syncing=false
end
function H.MapValues()
 local out={};H.MapLabels={}
 for key,entry in pairs(H.MapData) do if entry.Mode==S.Mode then out[#out+1]=key;H.MapLabels[key]=entry.MapName end end
 table.sort(out,function(a,b) return (H.MapData[a].LayoutOrder or 0)<(H.MapData[b].LayoutOrder or 0) end)
 return out
end
function H.RefreshMaps()
 local maps=H.MapValues();if not table.find(maps,S.Map) then S.Map=maps[1] end
 local entry=H.MapData[S.Map];local difficulties=entry and entry.Difficulties or {}
 if not table.find(difficulties,S.Difficulty) then S.Difficulty=difficulties[1] end
 H.Syncing=true
 if H.Widgets.Map then H.Widgets.Map:Refresh(maps);H.Widgets.Map:Select(S.Map) end
 if H.Widgets.Difficulty then H.Widgets.Difficulty:Refresh(difficulties);H.Widgets.Difficulty:Select(S.Difficulty) end
 if H.Widgets.MapInfo then H.Widgets.MapInfo:SetDesc(entry and entry.MapName or "No maps available") end
 H.Syncing=false;H.QueueSave()
end
function H.RefreshTraits()
 local selected=H.TraitChoices and H.TraitChoices[S.TraitUnit]
 local values={};H.TraitChoices={}
 if H.Inventory then for name,units in pairs(H.Inventory.GetTowers()) do for key,unit in pairs(units) do
  local text=name.." · "..tostring(unit.Trait or "No trait").." · "..tostring(key)
  values[#values+1]=text;H.TraitChoices[text]={Name=name,Key=tostring(key)}
  if selected and selected.Name==name and selected.Key==tostring(key) then S.TraitUnit=text end
 end end end
 table.sort(values);H.Syncing=true
 if H.Widgets.TraitUnit then H.Widgets.TraitUnit:Refresh(values);H.Widgets.TraitUnit:Select(H.TraitChoices[S.TraitUnit] and S.TraitUnit or nil) end
 H.Syncing=false
end
function H.BuildUI()
 local ui=E.__AetherTDWindUI
 if not ui then ui=assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"),"WindUI"))();E.__AetherTDWindUI=ui end
 H.UI=ui
 local window=KeroBrand.Bind(ui:CreateWindow(KeroBrand.Check({Title="Aether Tower Defense Hub",Author=KeroBrand.Author,
  Icon="orbit",Folder="KeroAetherTD",Size=UDim2.fromOffset(660,540),Theme="Dark",Transparent=true,ToggleKey=Enum.KeyCode.RightShift,
  OpenButton={Title=KeroBrand.OpenButton,Enabled=true,Draggable=true,OnlyMobile=false}})),function() return H.Running end,H.Destroy,ui)
 H.Window=window
 local lobby=window:Tab({Title="Lobby",Icon="door-open"})
 local match=window:Tab({Title="Match",Icon="swords"})
 local macro=window:Tab({Title="Macros",Icon="clapperboard"})
 local traits=window:Tab({Title="Traits",Icon="sparkles"})
 local webhook=window:Tab({Title="Webhook",Icon="webhook"})
 local misc=window:Tab({Title="Misc",Icon="settings"})
 local function section(tab,name) tab:Section({Title=name}) end
 local function toggle(tab,title,key,changed,desc)
  return tab:Toggle({Title=title,Value=S[key],Desc=desc,Callback=function(value)
   if H.Syncing then return end;S[key]=value==true;H.QueueSave();if changed then changed(S[key]) end
  end})
 end
 local function input(tab,title,key,placeholder,number)
  return tab:Input({Title=title,Value=tostring(S[key] or ""),Placeholder=placeholder,Callback=function(value)
   if H.Syncing then return end
   if number then local n=tonumber(value);if not n or n~=n then return end;S[key]=math.clamp(math.floor(n),1,10000)
   else S[key]=tostring(value or "") end;H.QueueSave()
  end})
 end
 local function dropdown(tab,title,key,values,changed,multi)
  return tab:Dropdown({Title=title,Values=values,Value=S[key],Multi=multi==true,AllowNone=multi==true,
   SearchBarEnabled=true,Callback=function(value)
    if H.Syncing then return end
    if multi then if type(value)~="table" then return end
    elseif type(value)~="string" then return end
    S[key]=value;H.QueueSave();if changed then changed(value) end
   end})
 end
 local function delay(tab,title,key)
  return tab:Slider({Title=title,Step=.1,Value={Min=.1,Max=10,Default=S[key]},Callback=function(value)
   if not H.Syncing then S[key]=math.clamp(tonumber(value) or 1,.1,10);H.QueueSave() end
  end})
 end
 H.Syncing=true
 section(lobby,"Auto Join")
 local modes={};local seen={};for _,entry in pairs(H.MapData) do if not seen[entry.Mode] then modes[#modes+1]=entry.Mode;seen[entry.Mode]=true end end;table.sort(modes)
 dropdown(lobby,"Mode","Mode",modes,H.RefreshMaps)
 H.Widgets.Map=dropdown(lobby,"Map","Map",H.MapValues(),H.RefreshMaps)
 H.Widgets.MapInfo=lobby:Paragraph({Title="Selected Map",Desc=""})
 H.Widgets.Difficulty=dropdown(lobby,"Difficulty","Difficulty",H.MapData[S.Map] and H.MapData[S.Map].Difficulties or {"Normal"})
 delay(lobby,"Join Delay","JoinDelay")
 toggle(lobby,"Auto Join & Start","AutoJoin")
 section(lobby,"Auto Summon")
 dropdown(lobby,"Amount","Amount",{"1","10"})
 local rarities={};local settingsData=H.Module(RS,"Settings/Data/SettingsData",false)
 if settingsData then for key,value in pairs(settingsData.ByName) do if value.Category=="Auto Sell" and key:sub(1,3)=="AS_" then rarities[#rarities+1]=key:sub(4) end end end;table.sort(rarities)
 dropdown(lobby,"Auto Sell Rarities","SellRarities",rarities,nil,true)
 delay(lobby,"Summon Delay","SummonDelay")
 toggle(lobby,"Auto Summon","AutoSummon")
 section(match,"Start & Waves")
 toggle(match,"Auto Ready","AutoReady")
 toggle(match,"Auto Skip Waves","AutoSkip",function() H.Next.SkipSetting=0 end)
 input(match,"Stop Auto Skip At","StopSkipAt","5, 10, 15")
 delay(match,"Skip Delay","SkipDelay")
 section(match,"Speed")
 dropdown(match,"Speed","Speed",{"1","1.5","2"},function() H.Next.Speed=0 end)
 toggle(match,"Auto Speed","AutoSpeed",nil,"2x requires the game entitlement.")
 section(match,"Abilities")
 toggle(match,"Auto Use Available Abilities","AutoAbility")
 delay(match,"Ability Delay","AbilityDelay")
 section(match,"Sell Units")
 toggle(match,"Auto Sell All At Wave","AutoSell")
 input(match,"Sell Wave","SellWave","20",true)
 delay(match,"Sell Delay","SellDelay")
 section(match,"End of Match")
 dropdown(match,"After Match","EndAction",{"None","Replay","Return to Lobby"})
 delay(match,"End Action Delay","EndDelay")
 toggle(match,"Auto Return After X Matches","ReturnAfter",function() S.ReturnCount=0;S.ReturnPending=false;H.QueueSave() end)
 input(match,"Match Limit","MatchLimit","10",true)
 section(macro,"Macro State")
 H.Widgets.State=macro:Paragraph({Title="State: Idle",Desc="Ready"})
 H.Widgets.Live=macro:Paragraph({Title="Live Match",Desc="Waiting for match data"})
 H.Widgets.Actions=macro:Paragraph({Title="Recorded actions: 0",Desc="No macro selected"})
 input(macro,"Create Macro","NewProfile","Macro name")
 local function refresh()
  H.Syncing=true;H.Widgets.Profiles:Refresh(H.ListMacros());H.Widgets.Profiles:Select(S.Profile~="" and S.Profile or nil);H.Syncing=false
 end
 macro:Button({Title="Create New Macro",Callback=function()
  if H.Recording or H.Playing then H.Notify("Stop the current macro first");return end
  if H.RecordDirty then local saved,why=H.SaveMacro();if not saved then H.Notify(why);return end end
  local name=H.Clean(S.NewProfile);local file=H.ProfilePath(name)
  if not file or not H.FS then H.Notify("Enter a macro name; file APIs are required");return end
  if isfile(file) then H.Notify("Macro name already exists");return end
  S.Profile=name;H.Actions={};H.Existing={};H.RecordMap=nil;H.RecordDifficulty=nil
  local ok,why=H.SaveMacro();H.QueueSave();H.Notify(ok and "Macro created" or why);refresh()
 end})
 H.Widgets.Profiles=macro:Dropdown({Title="Select Macro",Values=H.ListMacros(),Value=S.Profile,AllowNone=true,SearchBarEnabled=true,Callback=function(name)
  if H.Syncing or type(name)~="string" or name=="" then return end
  local ok,why=H.LoadMacro(name);if not ok then H.Notify(why) end
 end})
 macro:Button({Title="Refresh Macros",Callback=refresh})
 macro:Button({Title="Delete Selected Macro",Callback=function()
  if H.Recording or H.Playing or S.AutoPlayback then H.Notify("Stop macro and Auto Playback first");return end
  local file=H.ProfilePath(S.Profile)
  if not H.FS or not file or not isfile(file) or type(delfile)~="function" then H.Notify("Macro or delete API unavailable");return end
  if H.DeleteProfile~=S.Profile or os.clock()>(H.DeleteUntil or 0) then H.DeleteProfile=S.Profile;H.DeleteUntil=os.clock()+5;H.Notify("Click again to delete");return end
  writefile(file..".bak",readfile(file));delfile(file);S.Profile="";H.Actions={};H.Existing={};H.QueueSave();refresh()
 end})
 dropdown(macro,"Playback Mode","PlaybackMode",{"Money","Time","Hybrid"})
 H.Widgets.Record=macro:Toggle({Title="Record",Value=false,Callback=function(value)
  if H.Syncing then return end
  if value then S.AutoPlayback=false;H.QueueSave();local ok,why=H.StartRecord();if not ok then H.Notify(why) end
  else local ok,why=H.StopRecord(true);if not ok then H.Notify(why) end end
 end})
 H.Widgets.Playback=toggle(macro,"Auto Playback Every Match","AutoPlayback",function(value)
  if value then if H.Recording then H.StopRecord(true) end;H.AutoPlayedRound=nil else H.StopPlayback() end
 end)
 macro:Button({Title="Play Selected Macro",Callback=function() local ok,why=H.StartPlayback();if not ok then H.Notify(why) end end})
 macro:Button({Title="Stop",Callback=function() H.StopPlayback();H.StopRecord(true);H.Status="Stopped" end})
 -- BEGIN KERO MACRO IMPORT
do
    local opts={Tab=macro,Owner=H,HTTP=HTTP,StateTables={H,S},Games={"Aether Tower Defense"},
KindKey="Kind",Kinds={"Place","Upgrade","Sell","Target","Ability"},
FS=function()return H.FS end,Busy=function()return H.Recording or H.Playing or S.AutoPlayback end,
Clean=H.Clean,Path=H.ProfilePath,Load=H.LoadMacro,Validate=H.ValidMacro,Notify=H.Notify,
Refresh=function()refresh();H.QueueSave()end}
    assert(type(opts.Load)=="function"and type(opts.Path)=="function"and type(opts.Clean)=="function","Macro import adapter unavailable")
    local I={}
    -- BEGIN KERO MACRO INPUT
local function ResolveMacroInput(value)
    if type(value)~="string"then return nil,"Please paste a Discord link from Kero Server."end
    value=value:match("^%s*(.-)%s*$")
    if value:sub(1,3)=="```"then value=value:sub(4):gsub("%s*```$",""):gsub("^[jJ][sS][oO][nN]%s+",""):match("^%s*(.-)%s*$")end
    if value==""then return nil,"Please paste a Discord link from Kero Server."end
    if value:sub(1,6)~="[Kero]"then return nil,"Please paste a Discord link from Kero Server."end
    value=value:sub(7)
    local fromLink=true
    do
        if #value>4096 or value:find("[%s%c<>\\]")then return nil,"Paste one complete Discord file link"end
        local host,path=value:match("^https://([^/%?#]+)(/[^#]*)$")
        if not host or not (host:lower()=="cdn.discordapp.com"or host:lower()=="media.discordapp.net")
            or not path:match("^/attachments/%d+/%d+/[^%?#]+")then
            return nil,"Use the Discord file link, not a message or Copy Link page URL"
        end
        local transport=type(request)=="function"and request or type(http_request)=="function"and http_request
            or type(syn)=="table"and type(syn.request)=="function"and syn.request
            or type(http)=="table"and type(http.request)=="function"and http.request
        local ok,result,reason=pcall(function()
            if transport then
                local response=transport({Url=value,Method="GET",Headers={Accept="application/json"},Redirect=false})
                assert(type(response)=="table","Invalid HTTP response")
                local status=tonumber(response.StatusCode or response.Status)
                if status==403 or status==404 then return nil,"Link expired or unavailable; copy a fresh file link from Discord"end
                if status and (status<200 or status>=300)then return nil,"Download failed (HTTP "..status..")"end
                return response.Body or response.body
            end
            return game:HttpGet(value)
        end)
        if not ok then return nil,"Cannot download macro; check the link, network and executor HTTP support"end
        if type(result)~="string"or result==""then return nil,reason or "Link expired or unavailable; copy a fresh file link from Discord"end
        value=result
    end
    if #value>200*1024 then return nil,"Macro exceeds 200 KB"end
    value=value:gsub("^\239\187\191","")
    return value,fromLink
end
-- END KERO MACRO INPUT

    local function snapshot()
        local copies={}
        for _,state in ipairs(opts.StateTables)do
            local copy={};for key,value in pairs(state)do copy[key]=value end
            copies[#copies+1]={State=state,Copy=copy}
        end
        return function()
            for _,entry in ipairs(copies)do
                for key in pairs(entry.State)do entry.State[key]=nil end
                for key,value in pairs(entry.Copy)do entry.State[key]=value end
            end
        end
    end
    local function cleanData(value,depth)
        assert(depth<40,"Macro nesting is too deep")
        if type(value)=="number"then assert(value==value and math.abs(value)<math.huge,"Invalid macro number")end
        if type(value)~="table"then return value end
        local copy={}
        for key,item in pairs(value)do
            local private=type(key)=="string"and (key:lower()=="owneruserid"or key:lower()=="ownerid")
            if not private then copy[key]=cleanData(item,depth+1)end
        end
        return copy
    end
    function I.Import(raw,name)
        if I.Busy or I.Fetching or opts.Busy()then return false,"Stop recording and Auto Playback before importing"end
        if not opts.FS()or type(delfile)~="function"then return false,"File read/write/delete APIs required"end
        I.Fetching=true
        local resolved,fromLink=ResolveMacroInput(raw)
        I.Fetching=false
        if not resolved then return false,fromLink end
        if I.Busy or opts.Busy()then return false,"Stop recording and Auto Playback before importing"end
        raw=resolved
        local ok,data=pcall(opts.HTTP.JSONDecode,opts.HTTP,raw)
        if not ok or type(data)~="table"then return false,fromLink and "Link did not return macro JSON; copy a fresh Discord file link"or "Invalid JSON; paste the complete macro file"end
        if not table.find(opts.Games,data.Game)and not (opts.Legacy and opts.Legacy(data))then return false,"This macro belongs to another game"end
        if type(data.Actions)~="table"or #data.Actions==0 or #data.Actions>50000 then return false,"Invalid macro actions"end
        local count=0
        for key,action in pairs(data.Actions)do
            count=count+1
            if type(key)~="number"or key%1~=0 or key<1 or key>#data.Actions or type(action)~="table"
                or not table.find(opts.Kinds,action[opts.KindKey])then return false,"Invalid macro action"end
            for _,field in ipairs({"Time","At","Wave","WaveAt","WaveTime"})do
                local value=action[field]
                if value~=nil and (type(value)~="number"or value~=value or value<0 or value==math.huge)then return false,"Invalid action "..field end
            end
        end
        if count~=#data.Actions then return false,"Macro actions must be a list"end
        ok,data=pcall(cleanData,data,0)
        if not ok then return false,tostring(data)end
        if opts.Validate then
            local called,valid,why=pcall(opts.Validate,data)
            if not called or not valid then return false,called and (why or "Invalid macro data")or "Invalid macro data"end
        end
        name=tostring(name or ""):match("^%s*(.-)%s*$")
        if name==""then name=type(data.Name)=="string"and data.Name or type(data.Profile)=="string"and data.Profile or "Imported Macro"end
        name=opts.Clean(name)
        local lower=name:lower()
        if name==""or lower=="settings"or lower=="hubconfig"or lower=="playback_debug"or lower:match("_config$")then return false,"Enter another macro name"end
        local file=opts.Path(name)
        if not file then return false,"Invalid macro name"end
        local checked,exists=pcall(isfile,file)
        if not checked then return false,"Cannot check existing macro files"end
        if exists then return false,"Macro name already exists; choose another name"end
        local restore=snapshot()
        I.Busy=true
        local called,why=pcall(function()
            local encoded=opts.HTTP:JSONEncode(data)
            writefile(file..".pending",encoded)
            assert(readfile(file..".pending")==encoded,"Pending verification failed")

            assert(not isfile(file),"Macro name already exists")
            I.Created=file
            writefile(file,encoded);assert(readfile(file)==encoded,"Save verification failed")
            local loaded,reason=opts.Load(name)
            assert(loaded,reason or "Macro failed its game-specific validation")
        end)
        if not called then
            restore()
            if I.Created then pcall(delfile,I.Created)end
            I.Created=nil;I.Busy=false;pcall(delfile,file..".pending")
            return false,"Import failed: "..tostring(why)
        end
        I.Created=nil;I.Busy=false;pcall(delfile,file..".pending")
        return true,name,#data.Actions
    end
    opts.Owner.MacroImport=I
    opts.Tab:Section({Title="Import Macro"})
    local nameValue,jsonValue="",""
    local nameInput=opts.Tab:Input({Title="Macro Name",Desc="Enter Any Names You Want",Placeholder="Imported Macro",Value="",Callback=function(value)nameValue=tostring(value or "")end})
    local jsonInput=opts.Tab:Input({Title="Discord Link",Desc="Paste Discord Link From Kero Server",Type="Textarea",ClearTextOnFocus=false,Placeholder="[Kero]https://cdn.discordapp.com/attachments/...",Value="",Callback=function(value)jsonValue=tostring(value or "")end})
    opts.Tab:Button({Title="Import Macro",Icon="download",Callback=function()
        local ok,name,count=I.Import(jsonValue,nameValue)
        if not ok then opts.Notify(name);return end
        nameValue=name;jsonValue="";nameInput:Set(name);jsonInput:Set("")
        local refreshed,err=pcall(opts.Refresh,name)
        opts.Notify("Imported "..name.." ("..tostring(count).." actions)"..(not refreshed and "; reopen Select Macro to refresh"or ""))
    end})
end
-- END KERO MACRO IMPORT

 macro:Button({Title="Export Selected Macro",Callback=function()
  if H.Recording then H.SaveMacro() end
  if type(setclipboard)=="function" then setclipboard(HTTP:JSONEncode(H.MacroData()));H.Notify("Macro JSON copied") else H.Notify("Macro file: "..tostring(H.ProfilePath(S.Profile))) end
 end})
 section(traits,"Auto Reroll")
 traits:Paragraph({Title="Trait Reroll",Desc="Choose an owned unit and target traits. Available in lobby."})
 H.Widgets.TraitUnit=dropdown(traits,"Unit","TraitUnit",{})
 traits:Button({Title="Refresh Units",Callback=H.RefreshTraits})
 local traitNames={};for name in pairs(H.TraitData.ByName or {}) do traitNames[#traitNames+1]=name end;table.sort(traitNames)
 dropdown(traits,"Stop At Traits","TraitTargets",traitNames,nil,true)
 toggle(traits,"Protect Locked Units","ProtectLocked")
 delay(traits,"Reroll Delay","TraitDelay")
 H.Widgets.AutoTrait=toggle(traits,"Auto Reroll","AutoTrait")
 section(webhook,"Discord Webhook")
 input(webhook,"Webhook URL","WebhookURL","https://discord.com/api/webhooks/…")
 toggle(webhook,"Send Match Results","WebhookEnabled")
 toggle(webhook,"Hide Account in Reports","WebhookHideUser")
 webhook:Button({Title="Test Webhook",Callback=function() H.Job("WebhookTest",function() local ok,why=H.SendWebhook(true);H.Notify(ok and "Test sent" or why) end) end})
 section(misc,"Session")
 toggle(misc,"Auto Execute","AutoExecute",H.QueueTeleport)
 toggle(misc,"Anti-AFK","AntiAFK")
 H.PlainPersistence={Get=function()return S.BlackScreen end,Set=function(value)
S.BlackScreen=value;if value and H.AFKDashboard then H.AFKDashboard.Set(false)end;H.QueueSave()end}
-- BEGIN KERO BLACK SCREEN
do
    local env = type(getgenv) == "function" and getgenv() or _G
    local control
    local preference = H.PlainPersistence
    local restoreEnabled = preference and preference.Get() == true or false
    local function remember(enabled)
        if preference and not control.Cleaning and preference.Get() ~= enabled then preference.Set(enabled) end
    end
    local previous = env.__KeroAetherPlainBlackScreen
    if previous and type(previous.Destroy) == "function" and previous.Destroy() == false then return end
    control = { Alive = true, Enabled = false, Connections = {} }
    env.__KeroAetherPlainBlackScreen = control
    H.PlainBlackScreen = control
    local toggle, syncing
    local runService
    local function notify(message)
        pcall(function() ui:Notify({Title="Black Screen",Content=message,Duration=5}) end)
    end
    local function syncToggle(value)
        if not toggle or syncing then return end
        syncing = true
        pcall(function() toggle:Set(value) end)
        syncing = false
    end
    local function clearOverlay()
        for _, connection in ipairs(control.Connections) do pcall(connection.Disconnect, connection) end
        control.Connections = {}
        local gui = control.Gui
        control.Gui = nil
        if gui then pcall(gui.Destroy, gui) end
    end
    function control.Set(enabled)
        enabled = enabled == true
        if enabled and not control.Alive then return false end
        if not enabled then
            if control.RenderDisabled then
                local ok = pcall(runService.Set3dRenderingEnabled, runService, true)
                if not ok then
                    notify("Could not restore 3D rendering. Press Disable Black Screen to retry.")
                    return false
                end
                control.RenderDisabled = nil
            end
            control.Enabled = false
            remember(false)
            clearOverlay()
            syncToggle(false)
            return true
        end
        if control.Enabled and control.Gui and control.Gui.Parent then return true end
        local screen
        local ok, problem = pcall(function()
            screen = Instance.new("ScreenGui")
            screen.Name = "KeroBlackScreen_AetherTD"
            screen.Enabled = false
            screen.IgnoreGuiInset = true
            screen.ResetOnSpawn = false
            screen.DisplayOrder = 2147483647
            screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            local background = Instance.new("Frame")
            background.Name = "Background"
            background.Size = UDim2.fromScale(1, 1)
            background.BackgroundColor3 = Color3.new(0, 0, 0)
            background.BorderSizePixel = 0
            background.Active = true
            background.ZIndex = 1
            background.Parent = screen
            local button = Instance.new("TextButton")
            button.Name = "DisableBlackScreen"
            button.AnchorPoint = Vector2.new(.5, .5)
            button.Position = UDim2.fromScale(.5, .5)
            button.Size = UDim2.fromOffset(230, 52)
            button.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
            button.BorderSizePixel = 0
            button.Text = "Disable Black Screen"
            button.TextColor3 = Color3.fromRGB(245, 245, 245)
            button.TextSize = 17
            button.Font = Enum.Font.GothamSemibold
            button.ZIndex = 2
            button.Parent = background
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 10)
            corner.Parent = button
            local parents = {}
            if type(gethui) == "function" then
                local hiddenOK, hidden = pcall(gethui)
                if hiddenOK and hidden then parents[#parents+1] = hidden end
            end
            local coreOK, core = pcall(game.GetService, game, "CoreGui")
            if coreOK and core then parents[#parents+1] = core end
            local player = game:GetService("Players").LocalPlayer
            local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
            if playerGui then parents[#parents+1] = playerGui end
            local parented = false
            for _, parent in ipairs(parents) do
                if pcall(function() screen.Parent = parent end) and screen.Parent == parent then
                    parented = true
                    break
                end
            end
            assert(parented, "Overlay unavailable on this executor")
            control.Gui = screen
            control.Connections[#control.Connections+1] = button.Activated:Connect(function() control.Set(false) end)
            if screen.Destroying then
                control.Connections[#control.Connections+1] = screen.Destroying:Connect(function()
                    control.Gui = nil
                    control.Set(false)
                end)
            end

            screen.Enabled = true
        end)
        if not ok then
            if screen then pcall(screen.Destroy, screen) end
            clearOverlay()
            control.Enabled = false
            syncToggle(false)
            notify(tostring(problem))
            return false
        end
        local renderOK = pcall(function()
            runService = game:GetService("RunService")
            runService:Set3dRenderingEnabled(false)
        end)
        control.RenderDisabled = renderOK or nil
        control.Enabled = true
        remember(true)
        if not renderOK then notify("Black overlay enabled; this executor cannot disable 3D rendering.") end
        return true
    end
    function control.Destroy()
        control.Cleaning = true
        if not control.Set(false) then control.Cleaning = false;return false end
        control.Alive = false
        if env.__KeroAetherPlainBlackScreen == control then env.__KeroAetherPlainBlackScreen = nil end
        return true
    end
    misc:Section({Title="Display"})
    toggle = misc:Toggle({Title="Black Screen",Desc="Black overlay with a visible Disable button. Turns off 3D rendering when supported.",
        Value=restoreEnabled,Callback=function(value)
            if not syncing then control.Set(value) end
        end})
    if restoreEnabled then control.Set(true) end
end
-- END KERO BLACK SCREEN

 H.AFKDashboard=createDashboard({Key="AetherTD",Name="Aether Tower Defense",Owner=H,Library=ui,Tab=misc,Player=P,Privacy=S,
  DefaultRewards={"Coins","EXP","Aether","Materials Gained"},AlwaysShowDefaults=true,Read=H.Snapshot,IsRunning=function() return H.Running end,
  Preference={Get=function() return S.Dashboard end,Set=function(value)
   S.Dashboard=value;if value and H.PlainBlackScreen then H.PlainBlackScreen.Set(false) end;H.QueueSave()
  end}},createLedger,createView,createDispatcher)
 section(misc,"Privacy")
 toggle(misc,"Hide Name","HideName",H.SetHide)
 
do
    local owner, settings, player = H, S, P
    local environment = type(getgenv)=="function" and getgenv() or _G
    local runtimeKey = "__KeroHideUser_AetherTD"
    local previous = environment[runtimeKey]
    if previous and type(previous.Destroy)=="function" then pcall(previous.Destroy) end
    local control = {Alive=true, Enabled=false, Saved={}, Generation=0}
    owner.HideUserController = control
    environment[runtimeKey] = control


    control.ImageSaved={};control.ImageWatches={};control.ImageConnections={}
    local function disconnectImages()
        for _,connection in ipairs(control.ImageConnections)do pcall(connection.Disconnect,connection)end
        for _,connections in pairs(control.ImageWatches)do for _,connection in ipairs(connections)do pcall(connection.Disconnect,connection)end end
        control.ImageConnections={};control.ImageWatches={}
        for object,value in pairs(control.ImageSaved)do pcall(function()object.ImageTransparency=value end)end
        control.ImageSaved={}
    end
    local function imageIdentity(object)
        local names=control.PlayerNames or {}
        local node=object.Parent
        for _=1,2 do
            if not node then break end
            if names[node.Name]then return true end
            for _,label in ipairs(node:GetChildren())do
                if label:IsA("TextLabel")or label:IsA("TextButton")then
                    local key=label.Name:lower():gsub("[^%a]","")
                    if key=="username"or key=="displayname"or key=="playername"or key=="name"or key=="namelabel"then
                        local text=tostring(label.Text):gsub("<[^>]+>",""):match("^%s*(.-)%s*$")
                        if names[text]or settings.HideName and text=="Player"then return true end
                    end
                end
            end
            node=node.Parent
        end
        return false
    end
    local function isAvatar(object)
        local uri="";pcall(function()uri=tostring(object.Image):lower()end)
        if uri:find("rbxthumb://",1,true)and (uri:find("type=avatar",1,true)or uri:find("type=headshot",1,true))then return true end
        if uri:find("headshot%-thumbnail")or uri:find("avatar%-thumbnail")or uri:find("avatar%.ashx")or uri:find("headshot%.ashx")
            or uri:find("thumbnails.roblox.com/v1/users/",1,true)then return true end
        local name=object.Name:lower():gsub("[^%a]","")
        if name:find("avatar",1,true)or name:find("headshot",1,true)or name:find("portrait",1,true)
            or name=="playericon"or name=="playerimage"or name=="profilepicture"then return true end
        return imageIdentity(object)
    end
    local function bindImages()
        disconnectImages()
        if not control.Alive or not control.Enabled then return end
        control.PlayerNames={}
        local function addPlayer(p)
            if p.Name then control.PlayerNames[p.Name]=true end
            if p.DisplayName then control.PlayerNames[p.DisplayName]=true end
            if p.UserId then control.PlayerNames[tostring(p.UserId)]=true end
        end
        addPlayer(player)
        local players
        pcall(function()players=game:GetService("Players");for _,p in ipairs(players:GetPlayers())do addPlayer(p)end end)
        local applying=setmetatable({},{__mode="k"})
        local function apply(object)
            if not control.Alive or not control.Enabled or applying[object]then return end
            if not (object:IsA("ImageLabel")or object:IsA("ImageButton")or object:IsA("ViewportFrame"))then return end
            local hidden=isAvatar(object)
            if hidden then
                if control.ImageSaved[object]==nil then control.ImageSaved[object]=object.ImageTransparency end
                applying[object]=true;object.ImageTransparency=1;applying[object]=nil
            elseif control.ImageSaved[object]~=nil then
                local value=control.ImageSaved[object];control.ImageSaved[object]=nil
                applying[object]=true;object.ImageTransparency=value;applying[object]=nil
            end
        end
        local function updateNearby(label)
            local parent=label.Parent;if not parent then return end
            for object in pairs(control.ImageWatches)do
                if object.Parent==parent or object.Parent and object.Parent.Parent==parent then pcall(apply,object)end
            end
        end
        local function watch(object)
            if control.ImageWatches[object]then pcall(apply,object);return end
            local image=object:IsA("ImageLabel")or object:IsA("ImageButton")or object:IsA("ViewportFrame")
            local key=object.Name:lower():gsub("[^%a]","")
            local text=(object:IsA("TextLabel")or object:IsA("TextButton"))and
                (key=="username"or key=="displayname"or key=="playername"or key=="name"or key=="namelabel")
            if not image and not text then return end
            local connections={};control.ImageWatches[object]=connections
            local function property(name,fn)
                local ok,connection=pcall(function()return object:GetPropertyChangedSignal(name):Connect(fn)end)
                if ok then connections[#connections+1]=connection end
            end
            if image then
                property("Image",function()pcall(apply,object)end)
                property("Name",function()pcall(apply,object)end)
                if object.AncestryChanged then connections[#connections+1]=object.AncestryChanged:Connect(function()pcall(apply,object)end)end
                property("ImageTransparency",function()
                    if applying[object]or not control.Enabled then return end
                    if control.ImageSaved[object]~=nil then control.ImageSaved[object]=object.ImageTransparency end
                    pcall(apply,object)
                end)
                pcall(apply,object)
            else property("Text",function()updateNearby(object)end);updateNearby(object)end
            if object.Destroying then connections[#connections+1]=object.Destroying:Connect(function()
                for _,c in ipairs(connections)do pcall(c.Disconnect,c)end
                control.ImageWatches[object]=nil;control.ImageSaved[object]=nil
            end)end
        end
        local roots={}
        pcall(function()local gui=player:FindFirstChildOfClass("PlayerGui");if gui then roots[#roots+1]=gui end end)
        for _,name in ipairs({"CoreGui","Workspace"})do pcall(function()roots[#roots+1]=game:GetService(name)end)end
        local function watchRoot(root)
            if root.DescendantAdded then control.ImageConnections[#control.ImageConnections+1]=root.DescendantAdded:Connect(function(object)
                task.defer(function()if control.Alive and control.Enabled then pcall(watch,object)end end)
            end)end
            local ok,objects=pcall(root.GetDescendants,root)
            if ok then for _,object in ipairs(objects)do pcall(watch,object)end end
        end
        for _,root in ipairs(roots)do watchRoot(root)end
        if player.ChildAdded then control.ImageConnections[#control.ImageConnections+1]=player.ChildAdded:Connect(function(object)
            if control.Alive and control.Enabled and object:IsA("PlayerGui")then watchRoot(object)end
        end)end
        if players and players.PlayerAdded then control.ImageConnections[#control.ImageConnections+1]=players.PlayerAdded:Connect(function(p)
            addPlayer(p);for object in pairs(control.ImageWatches)do pcall(apply,object)end
        end)end
    end
    local function restore()
        for object, values in pairs(control.Saved) do
            for key, value in pairs(values) do pcall(function() object[key]=value end) end
        end
        control.Saved = {}
    end
    local function bind(character)
        control.Generation = control.Generation+1
        local generation = control.Generation
        if control.Descendants then control.Descendants:Disconnect();control.Descendants=nil end
        restore()
        control.Character = character
        if not control.Alive or not control.Enabled or not character then return end
        local red = Color3.fromRGB(255,0,0)
        local function apply(object)
            if control.Saved[object] or not object:IsDescendantOf(character) then return end
            local values
            if object:IsA("Accessory") or object:IsA("Shirt") or object:IsA("Pants")
                or object:IsA("ShirtGraphic") or object:IsA("CharacterMesh") then
                values={Parent=false}
            elseif object:IsA("BasePart") and object.Parent==character and object.Name~="HumanoidRootPart" then
                values={Color=red}
                if object:IsA("MeshPart") then values.TextureID="" end
            elseif object:IsA("BodyColors") then
                values={}
                for _,key in ipairs({"HeadColor3","TorsoColor3","LeftArmColor3","RightArmColor3","LeftLegColor3","RightLegColor3"}) do values[key]=red end
            elseif object:IsA("SpecialMesh") and object.Parent and object.Parent.Parent==character then
                values={TextureId=""}
            elseif object:IsA("SurfaceAppearance") and object.Parent and object.Parent.Parent==character then
                values={Parent=false}
            end
            if values then
                local saved={};control.Saved[object]=saved
                for key,value in pairs(values) do pcall(function()
                    saved[key]=object[key]
                    if key=="Parent" then object.Parent=nil else object[key]=value end
                end) end
            end
        end
        control.Descendants=character.DescendantAdded:Connect(function(object)
            task.defer(function()
                if control.Alive and control.Enabled and generation==control.Generation then pcall(apply,object) end
            end)
        end)
        for _,object in ipairs(character:GetDescendants()) do pcall(apply,object) end
    end
    function control.Set(enabled)
        if not control.Alive then return end
        enabled=enabled==true;settings.HideUser=enabled
        if control.Enabled==enabled and (not enabled or control.Character==player.Character) then return end
        control.Enabled=enabled
        bind(enabled and player.Character or nil)
        bindImages()
    end
    function control.Destroy()
        if not control.Alive then return end
        control.Alive=false;control.Enabled=false
        bind(nil)
        disconnectImages()
        if control.Respawn then control.Respawn:Disconnect();control.Respawn=nil end
        if environment[runtimeKey]==control then environment[runtimeKey]=nil end
    end
    control.Respawn=player.CharacterAdded:Connect(function(character)
        if control.Alive and control.Enabled then bind(character) end
    end)
    function owner.SetHideUser(enabled) control.Set(enabled) end


    if window and type(window.OnDestroy)=="function" then
        pcall(function() window:OnDestroy(control.Destroy) end)
    end
    control.Set(settings.HideUser)
end

 toggle(misc,"Hide User","HideUser",H.SetHideUser)
 section(misc,"Performance")
 toggle(misc,"FPS Boost","FPSBoost",H.SetFPS)
 -- BEGIN KERO MOVE AROUND
do
    local function NewMoveAround(options)
        local c = { Alive = true, Enabled = false, Phase = 1, Turns = 0 }
        function c.Stop()
            local h = c.Humanoid
            c.Humanoid, c.Root, c.Center, c.Direction = nil, nil, nil, nil
            if h and h.Parent then h:Move(Vector3.new(0, 0, 0), false) end
        end
        local patterns
        function c.Step(dt)
            if not c.Alive or not options.Alive() then c.Destroy(); return end
            if not c.Enabled or not options.Allowed() then c.Stop(); return end
            local char = options.Player.Character
            local h = char and char:FindFirstChildOfClass("Humanoid")
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not h or not root or h.Health <= 0 or h.Sit then c.Stop(); return end
            if c.Root ~= root then
                c.Stop(); c.Root, c.Humanoid, c.Center = root, h, root.Position
                c.Phase, c.Turns, c.Point = 1, 0, 1
            end
            patterns = patterns or {
                {{5,0},{3.54,3.54},{0,5},{-3.54,3.54},{-5,0},{-3.54,-3.54},{0,-5},{3.54,-3.54}},
                {{-4,-4},{4,-2},{-4,0},{4,2},{-4,4},{4,2},{-4,0},{4,-2}},
                {{0,0},{3.54,3},{5,0},{3.54,-3},{0,0},{-3.54,3},{-5,0},{-3.54,-3}},
                {{4,4},{-4,4},{-4,-4},{4,-4}},
            }
            local points = patterns[c.Phase]
            local function destination()
                local p = points[c.Point]
                return c.Center + Vector3.new(p[1], 0, p[2])
            end
            local target = destination()
            local delta = target - root.Position
            delta = Vector3.new(delta.X, 0, delta.Z)
            if delta.Magnitude < 1.6 then
                c.Point = c.Point + 1
                if c.Point > #points then
                    c.Point, c.Turns = 1, c.Turns + 1
                    if c.Turns >= 2 then c.Phase, c.Turns = c.Phase % 4 + 1, 0 end
                    points = patterns[c.Phase]
                end
                target = destination(); delta = target - root.Position
                delta = Vector3.new(delta.X, 0, delta.Z)
            end
            local desired = delta.Magnitude > .1 and delta.Unit or Vector3.new(0, 0, 0)
            local alpha = math.min(1, dt * 12)
            local direction = c.Direction and c.Direction:Lerp(desired, alpha) or desired
            c.Direction = direction
            if direction.Magnitude > .1 then direction = direction.Unit end
            h:Move(direction, false)
            if not c.LastPosition or (root.Position - c.LastPosition).Magnitude > .5 then
                c.LastPosition, c.StuckAt = root.Position, os.clock()
            elseif os.clock() - c.StuckAt > 3 then
                c.Point = c.Point % #points + 1; c.StuckAt = os.clock()
            end
        end
        function c.Set(value)
            c.Enabled = value == true
            options.Save(c.Enabled)
            if not c.Enabled then
                c.Stop()
                if c.Bound then game:GetService("RunService"):UnbindFromRenderStep(options.Key); c.Bound = nil end
            elseif not c.Bound then
                c.Bound = true
                game:GetService("RunService"):BindToRenderStep(options.Key, 201, c.Step)
            end
        end
        function c.Destroy()
            if not c.Alive then return end
            c.Alive = false; c.Stop()
            if c.Bound then game:GetService("RunService"):UnbindFromRenderStep(options.Key); c.Bound = nil end
        end
        return c
    end
    local options = {Key="KeroMoveAround_aether",Owner=H,Player=P,Tab=misc,Window=window,Enabled=S.MoveAround,
 Alive=function()return H.Running end,Allowed=function()return game.PlaceId~=H.LobbyId and not H.Ended and not H.Recording and not H.Teleporting end,
 Save=function(enabled) S.MoveAround=enabled;H.QueueSave() end}
    local previous = options.Owner.MoveAroundController
    if previous then previous.Destroy() end
    local control = NewMoveAround(options)
    options.Owner.MoveAroundController = control
    local destroy = options.Owner.Destroy
    if type(destroy) == "function" then
        options.Owner.Destroy = function(...) control.Destroy(); return destroy(...) end
    end
    if options.AddToggle then
        options.AddToggle(control.Set, options.Enabled == true)
    else
        options.Tab:Toggle({ Title = "Move Around", Value = options.Enabled == true,
            Callback = function(value) control.Set(value) end })
    end
    if options.Enabled == true then control.Set(true) end
end

 local info=window:Tab({Title="Info",Icon="info"})
 section(info,"Information")
 info:Paragraph({Title="Everything Are Made By Kero",Desc="Feel Free To Join Discord For Suggestion and Report Bugs"})
 info:Button({Title="Discord",Desc="discord.gg/rTXtujuWm6",Callback=function()
  if type(setclipboard)=="function" then setclipboard("https://discord.gg/rTXtujuWm6");H.Notify("Discord invite copied") end
 end})
 section(info,"Support")
 info:Button({Title="Export Debug",Callback=H.ExportDebug})
 H.Syncing=false;H.RefreshMaps();H.RefreshTraits()
 if window.OnDestroy then window:OnDestroy(H.Destroy) end
end
local dispatchOwner={Alive=true};H.DispatchOwner=dispatchOwner
createDispatcher(dispatchOwner,function(stage,reason) H.Error(stage,reason) end)
H.UICall=dispatchOwner.UI
H.Restorers[#H.Restorers+1]=function() dispatchOwner.Alive=false end
local built,buildError=H.UICall(H.BuildUI)
if not built then H.Destroy();error("Aether TD UI: "..tostring(buildError),0) end
if S.Profile~="" then local ok,why=H.LoadMacro(S.Profile);if not ok then H.Notify(why) end end
H.SetHide(S.HideName);H.SetFPS(S.FPSBoost)
H.Connect(P.CharacterAdded,function() if S.HideName then task.defer(function() H.SetHide(true) end) end end)
H.Connect(P.Idled,function() if S.AntiAFK then pcall(function() local v=game:GetService("VirtualUser");v:CaptureController();v:ClickButton2(Vector2.new()) end) end end)
H.Connect(P.OnTeleport,function(state) if state==Enum.TeleportState.Started then H.QueueTeleport() end end)
H.Connect(TP.TeleportInitFailed,function(player) if player==P then H.Queued=false;H.Next.Join=os.clock()+10;H.Next.Rejoin=os.clock()+10 end end)
pcall(function() H.Connect(game:GetService("GuiService").ErrorMessageChanged,function(message)
 message=tostring(message):lower();if message:find("disconnect",1,true) or message:find("connection",1,true) or message:find("kicked",1,true) then H.Disconnected=true end
end) end)
function H.RejoinStep()
 if not H.Disconnected or not H.Due("Rejoin",15) then return end
 H.Job("Rejoin",function() H.QueueTeleport();TP:Teleport(H.LobbyId,P) end)
end
local function worker(name,delay,fn)
 task.spawn(function() while H.Running do local ok,why=pcall(fn);if not ok then H.Error(name,why) end;task.wait(delay) end end)
end
worker("Record",.05,function()
 H.PollRecord()
 if H.RecordDirty and os.clock()>=(H.RecordSaveAt or 0) then H.RecordSaveAt=os.clock()+3;H.SaveMacro() end
 if H.ConfigDirty and os.clock()>=(H.ConfigAt or 0) then H.ConfigDirty=false;H.SaveConfig() end
end)
worker("Match",.15,function() H.MatchStep();H.EndStep() end)
worker("Lobby",.25,H.JoinStep)
worker("Summon",.25,H.SummonStep)
worker("Traits",.25,H.TraitStep)
worker("Rejoin",1,H.RejoinStep)
worker("UI",.5,function() H.UICall(H.UIUpdate) end)
H.QueueTeleport();H.Notify("Hub loaded | Kero | RightShift to toggle")

]=============================]
pcall(function()
 if type(makefolder)=="function" and type(isfolder)=="function" and type(writefile)=="function" then
  if not isfolder("AetherTD_Macros") then makefolder("AetherTD_Macros") end
  writefile("AetherTD_Macros/Hub.lua",source)
 end
end)
return assert(loadstring(source,"AetherTDHub"))()
