-- here we are,vibecoded but better than firing virtualInputUser




--[[
    MOBILE KEYBOARD v3
    Teclado virtual para celular. Sem VirtualInputManager / VirtualInput / VirtualUser.

    v3 = aparência do rbxm (Place_12109643_ScreenGui_Inputs, convertido para Lua)
       + animações do ALL_IN_ONE (ripple Material_Button_LUA e arrasto suave do VirtualInput)
       + funções do v2 por firesignal (inalteradas).

    Eventos locais (via firesignal):
      UserInputService.InputBegan / InputEnded / InputChanged
      Mouse.KeyDown / KeyUp / WheelForward / WheelBackward / Button1Down / Button1Up / Button2Down / Button2Up

    Falsificação do InputObject:
      - typeof(input) == "Instance", type(input) == "userdata"
      - input:IsA("InputObject"), ClassName, Name, tostring(input)
      - propriedades somente leitura (escrever dá erro igual ao real)
      - um objeto por tecla, reaproveitado (UserInputState muda, como no real)

    Outros meios de detecção cobertos:
      - UIS:IsKeyDown / IsMouseButtonPressed / GetKeysPressed / GetLastInputType
      - ContextActionService:BindAction / BindActionAtPriority
        (callbacks capturados e chamados com Begin/End/Change e prioridade)

    IMPORTANTE: rode ANTES do jogo registrar as ações (autoexec) para o
    ContextActionService capturar tudo. Ações já registradas não são capturadas.

    API: getgenv().MobileKeyboard = Down / Up / Tap / Scroll / MouseDown / MouseUp / Binds / Show / Hide / Destroy
]]

local UIS = game:GetService("UserInputService")
local CAS = game:GetService("ContextActionService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local LocalPlayer = Players.LocalPlayer
local mouse = LocalPlayer and LocalPlayer:GetMouse()

------------------------------------------------------------
-- firesignal (com fallback via getconnections)
------------------------------------------------------------
local function fire(signal, ...)
    if firesignal then
        return pcall(firesignal, signal, ...)
    end
    if getconnections then
        for _, c in ipairs(getconnections(signal)) do
            pcall(function(...) c:Fire(...) end, ...)
        end
        return true
    end
    warn("[MobileKeyboard] firesignal/getconnections indisponível")
end

------------------------------------------------------------
-- Estado
------------------------------------------------------------
local held = {}          -- [KeyCode] = true
local heldMouse = {}     -- [UserInputType.MouseButtonN] = true
local lastInput = 0      -- os.clock() da última tecla
local fakes = setmetatable({}, { __mode = "k" }) -- InputObjects falsos

------------------------------------------------------------
-- InputObject falso (userdata com metatable travada)
------------------------------------------------------------
local function modifierDown(mod)
    local map = {
        [Enum.ModifierKey.Shift] = { Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift },
        [Enum.ModifierKey.Ctrl] = { Enum.KeyCode.LeftControl, Enum.KeyCode.RightControl },
        [Enum.ModifierKey.Alt] = { Enum.KeyCode.LeftAlt, Enum.KeyCode.RightAlt },
        [Enum.ModifierKey.Meta] = { Enum.KeyCode.LeftMeta, Enum.KeyCode.RightMeta },
    }
    for _, k in ipairs(map[mod] or {}) do
        if held[k] then return true end
    end
    return false
end

local ISA = { InputObject = true, Instance = true, Object = true }

local function newInput(inputType, keyCode)
    local data = {
        UserInputType = inputType,
        KeyCode = keyCode or Enum.KeyCode.Unknown,
        UserInputState = Enum.UserInputState.End,
        Position = Vector3.zero,
        Delta = Vector3.zero,
        ClassName = "InputObject",
        Name = "InputObject",
    }
    local methods = {
        IsModifierKeyDown = function(_, mod) return modifierDown(mod) end,
        IsA = function(_, cn) return ISA[cn] == true end,
    }
    methods.isA = methods.IsA

    local p = newproxy(true)
    local mt = getmetatable(p)
    mt.__index = function(_, k)
        local v = data[k]
        if v ~= nil then return v end
        if methods[k] then return methods[k] end
        error(tostring(k) .. " is not a valid member of InputObject \"InputObject\"", 2)
    end
    mt.__newindex = function(_, k)
        error("Unable to assign property " .. tostring(k) .. ". Property is read only", 2)
    end
    mt.__tostring = function() return "InputObject" end
    mt.__metatable = "The metatable is locked"

    fakes[p] = true
    return p, data
end

-- um objeto por tecla (como o engine faz)
local keyObjs = {}
local function keyObj(key)
    local e = keyObjs[key]
    if not e then
        local p, d = newInput(Enum.UserInputType.Keyboard, key)
        e = { p, d }
        keyObjs[key] = e
    end
    return e[1], e[2]
end

local wheelObj, wheelData = newInput(Enum.UserInputType.MouseWheel, Enum.KeyCode.Unknown)

-- um objeto por botão do mouse
local mouseObjs = {}
local function mouseObj(btn)
    local e = mouseObjs[btn]
    if not e then
        local p, d = newInput(btn, Enum.KeyCode.Unknown)
        e = { p, d }
        mouseObjs[btn] = e
    end
    return e[1], e[2]
end

------------------------------------------------------------
-- ContextActionService: ações capturadas
------------------------------------------------------------
local binds = {} -- [nome] = {fn, priority, types}

local function casDispatch(obj, inputType, key, state)
    local list = {}
    for name, b in pairs(binds) do
        for _, t in ipairs(b.types) do
            local hit = (t == inputType) or (inputType == Enum.UserInputType.Keyboard and t == key)
            if hit then
                table.insert(list, { name = name, b = b })
                break
            end
        end
    end
    table.sort(list, function(a, b) return a.b.priority > b.b.priority end)
    for _, e in ipairs(list) do
        local ok, res = pcall(e.b.fn, e.name, state, obj)
        if ok and res == Enum.ContextActionResult.Sink then break end
    end
end

------------------------------------------------------------
-- Hooks (namecall + typeof)
------------------------------------------------------------
pcall(function()
    if not (hookmetamethod and getnamecallmethod and newcclosure) then
        warn("[MobileKeyboard] hookmetamethod indisponível: IsKeyDown/ContextActionService não serão falsificados")
        return
    end
    local old
    old = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
        local m = getnamecallmethod()
        if checkcaller and checkcaller() then
            return old(self, ...)
        end

        if self == UIS then
            if m == "IsKeyDown" then
                local k = ...
                if held[k] then return true end
            elseif m == "GetKeysPressed" then
                local list = old(self, ...)
                for k in pairs(held) do
                    table.insert(list, (keyObj(k)))
                end
                return list
            elseif m == "IsMouseButtonPressed" then
                local b = ...
                if heldMouse[b] then return true end
            elseif m == "GetLastInputType" then
                if next(held) or os.clock() - lastInput < 0.3 then
                    return Enum.UserInputType.Keyboard
                end
            end
        elseif self == CAS then
            if m == "BindAction" or m == "BindActionAtPriority" then
                local a = table.pack(...)
                local name, fn = a[1], a[2]
                local priority, first = 2000, 4
                if m == "BindActionAtPriority" then
                    priority, first = a[4], 5
                end
                if type(name) == "string" and type(fn) == "function" then
                    binds[name] = {
                        fn = fn,
                        priority = tonumber(priority) or 2000,
                        types = { table.unpack(a, first, a.n) },
                    }
                end
            elseif m == "UnbindAction" then
                local name = ...
                binds[name] = nil
            elseif m == "UnbindAllActions" then
                table.clear(binds)
            end
        end
        return old(self, ...)
    end))
end)

pcall(function()
    if not hookfunction then return end
    local oldTypeof
    oldTypeof = hookfunction(typeof, newcclosure(function(v)
        if fakes[v] then return "Instance" end
        return oldTypeof(v)
    end))
end)

------------------------------------------------------------
-- Mouse legado (Mouse.KeyDown / KeyUp)
------------------------------------------------------------
local digits = { One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",Nine="9",Zero="0",Space=" " }
local function legacyChar(key)
    local n = key.Name
    if #n == 1 then return n:lower() end
    return digits[n]
end

------------------------------------------------------------
-- API
------------------------------------------------------------
local API = {}

function API.Down(key)
    if held[key] then return end
    held[key] = true
    lastInput = os.clock()
    local obj, data = keyObj(key)
    data.UserInputState = Enum.UserInputState.Begin
    fire(UIS.InputBegan, obj, false)
    local ch = legacyChar(key)
    if mouse and ch then fire(mouse.KeyDown, ch) end
    task.spawn(casDispatch, obj, Enum.UserInputType.Keyboard, key, Enum.UserInputState.Begin)
end

function API.Up(key)
    if not held[key] then return end
    held[key] = nil
    lastInput = os.clock()
    local obj, data = keyObj(key)
    data.UserInputState = Enum.UserInputState.End
    fire(UIS.InputEnded, obj, false)
    local ch = legacyChar(key)
    if mouse and ch then fire(mouse.KeyUp, ch) end
    task.spawn(casDispatch, obj, Enum.UserInputType.Keyboard, key, Enum.UserInputState.End)
end

function API.Tap(key, t)
    API.Down(key)
    task.wait(t or 0.05)
    API.Up(key)
end

-- Botões do mouse (btn = Enum.UserInputType.MouseButton1 / 2 / 3)
function API.MouseDown(btn)
    if heldMouse[btn] then return end
    heldMouse[btn] = true
    lastInput = os.clock()
    local obj, data = mouseObj(btn)
    local m = UIS:GetMouseLocation()
    data.Position = Vector3.new(m.X, m.Y, 0)
    data.UserInputState = Enum.UserInputState.Begin
    fire(UIS.InputBegan, obj, false)
    if mouse then
        if btn == Enum.UserInputType.MouseButton1 then
            fire(mouse.Button1Down)
        elseif btn == Enum.UserInputType.MouseButton2 then
            fire(mouse.Button2Down)
        end
    end
    task.spawn(casDispatch, obj, btn, Enum.KeyCode.Unknown, Enum.UserInputState.Begin)
end

function API.MouseUp(btn)
    if not heldMouse[btn] then return end
    heldMouse[btn] = nil
    lastInput = os.clock()
    local obj, data = mouseObj(btn)
    local m = UIS:GetMouseLocation()
    data.Position = Vector3.new(m.X, m.Y, 0)
    data.UserInputState = Enum.UserInputState.End
    fire(UIS.InputEnded, obj, false)
    if mouse then
        if btn == Enum.UserInputType.MouseButton1 then
            fire(mouse.Button1Up)
        elseif btn == Enum.UserInputType.MouseButton2 then
            fire(mouse.Button2Up)
        end
    end
    task.spawn(casDispatch, obj, btn, Enum.KeyCode.Unknown, Enum.UserInputState.End)
end

-- InputChanged: scroll do mouse (dir = 1 ou -1)
function API.Scroll(dir)
    local m = UIS:GetMouseLocation()
    wheelData.Position = Vector3.new(m.X, m.Y, dir)
    wheelData.UserInputState = Enum.UserInputState.Change
    lastInput = os.clock()
    fire(UIS.InputChanged, wheelObj, false)
    if mouse then fire(dir > 0 and mouse.WheelForward or mouse.WheelBackward) end
    task.spawn(casDispatch, wheelObj, Enum.UserInputType.MouseWheel, Enum.KeyCode.Unknown, Enum.UserInputState.Change)
end

function API.Binds() -- lista as ações do CAS capturadas
    local t = {}
    for name, b in pairs(binds) do t[#t + 1] = name .. " (prio " .. b.priority .. ")" end
    return t
end

------------------------------------------------------------
-- UI (aparência do rbxm "Inputs" convertida para Lua)
------------------------------------------------------------
local KC = Enum.KeyCode
local UIT = Enum.UserInputType

local RGB = Color3.fromRGB
local WHITE = RGB(255, 255, 255)
local KEY_IDLE = RGB(50, 50, 50)
local KEY_ACTIVE = RGB(40, 120, 200)
local PANEL_BG = RGB(30, 30, 30)
local FONT = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

local function make(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do
        o[k] = v
    end
    o.Parent = parent
    return o
end

local function corner(parent)
    return make("UICorner", { CornerRadius = UDim.new(0, 2) }, parent)
end

local function shadow(parent, z)
    return make("ImageLabel", {
        Name = "Shadow",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 28, 1, 28),
        BackgroundColor3 = RGB(22, 22, 22),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = "rbxassetid://5554236805",
        ImageColor3 = RGB(10, 0, 0),
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(23, 23, 277, 277),
        ZIndex = z,
    }, parent)
end

------------------------------------------------------------
-- Animações do ALL_IN_ONE
------------------------------------------------------------

-- Ripple / hover (Material_Button_LUA)
local function rippleOrigin(btn, x, y)
    local pos, size = btn.AbsolutePosition, btn.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local raw = Vector2.new(x, y)
    for _, c in ipairs({ raw, raw + inset, raw - inset }) do
        local rel = c - pos
        if rel.X >= 0 and rel.Y >= 0 and rel.X <= size.X and rel.Y <= size.Y then
            return rel
        end
    end
    return size / 2
end

local function material(btn)
    local z = btn.ZIndex + 1
    local container = make("Frame", {
        Name = "RippleContainer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = z,
    }, btn)
    corner(container)

    local hover = make("Frame", {
        Name = "TransIn",
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = z,
    }, container)
    corner(hover)

    local active = {}

    btn.MouseEnter:Connect(function()
        TweenService:Create(hover, TweenInfo.new(1 / 6, Enum.EasingStyle.Linear), { BackgroundTransparency = 0.8 }):Play()
    end)

    local function release()
        TweenService:Create(hover, TweenInfo.new(1 / 6, Enum.EasingStyle.Linear), { BackgroundTransparency = 1 }):Play()
        for _, c in ipairs(active) do
            local fade = TweenService:Create(c, TweenInfo.new(1.2, Enum.EasingStyle.Linear), { BackgroundTransparency = 1 })
            fade.Completed:Connect(function()
                c:Destroy()
            end)
            fade:Play()
        end
        active = {}
    end

    btn.MouseButton1Down:Connect(function(x, y)
        local size = btn.AbsoluteSize
        local rel = rippleOrigin(btn, x, y)
        local d = math.max(size.X, size.Y) * 1.5
        local c = make("Frame", {
            Name = "Ripple",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromOffset(rel.X, rel.Y),
            Size = UDim2.fromOffset(0, 0),
            BackgroundColor3 = WHITE,
            BackgroundTransparency = 0.75,
            BorderSizePixel = 0,
            ZIndex = z + 1,
        }, container)
        make("UICorner", { CornerRadius = UDim.new(1, 0) }, c)
        TweenService:Create(c, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(d, d),
            Position = UDim2.fromOffset(size.X / 2, size.Y / 2),
        }):Play()
        table.insert(active, c)
    end)
    btn.MouseButton1Up:Connect(release)
    btn.MouseLeave:Connect(release)
end

-- Arrasto suave (VirtualInput.dragify, UIDragDetector + Lerp no Heartbeat)
local function dragify(frame, gui, handle)
    local ok = pcall(function()
        local det = Instance.new("UIDragDetector")
        det.BoundingUI = gui
        det.ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset
        det.Enabled = true
        det.Parent = frame

        local start = frame.Position
        det.DragStart:Connect(function()
            start = frame.Position
        end)

        local conn
        conn = RunService.Heartbeat:Connect(function(dt)
            if not frame.Parent then
                conn:Disconnect()
                return
            end
            if UIS:GetFocusedTextBox() then return end
            local target = start + det.DragUDim2
            local a = TweenService:GetValue(math.pi * dt * 1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)
            frame.Position = frame.Position:Lerp(target, a)
        end)
    end)
    if ok then return end

    -- fallback (sem UIDragDetector): arrasta pela barra de título
    local dragging, startPos, startInput
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == UIT.Touch or i.UserInputType == UIT.MouseButton1 then
            dragging, startPos, startInput = true, frame.Position, i.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == UIT.Touch or i.UserInputType == UIT.MouseMovement) then
            local d = i.Position - startInput
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

------------------------------------------------------------
-- ScreenGui
------------------------------------------------------------
local parent = (gethui and gethui()) or game:GetService("CoreGui")
pcall(function()
    local oldGui = parent:FindFirstChild("MobileKeyboard")
    if oldGui then oldGui:Destroy() end
end)

local gui = make("ScreenGui", {
    Name = "MobileKeyboard",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Global,
}, nil)

-- Painel (Frame + Topbar + Holder/Background) como no rbxm
local function buildPanel(name, title, xScale, width, height)
    local frame = make("Frame", {
        Name = name,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(xScale, 0, 1, -10),
        Size = UDim2.new(0, width, 0, height),
        BackgroundColor3 = PANEL_BG,
        BorderSizePixel = 0,
        ZIndex = 1,
    }, gui)
    corner(frame)

    local holder = make("Frame", {
        Name = "Holder",
        Position = UDim2.new(0, 0, 0, 30),
        Size = UDim2.new(1, 0, 1, -30),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        ZIndex = 2,
    }, frame)
    corner(holder)

    local background = make("Frame", {
        Name = "Background",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, -10, 1, -10),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 0.95,
        BorderSizePixel = 0,
        ZIndex = 3,
    }, holder)
    corner(background)

    local topbar = make("Frame", {
        Name = "Topbar",
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = WHITE,
        BackgroundTransparency = 0.9,
        BorderSizePixel = 0,
        ZIndex = 2,
    }, frame)

    make("TextLabel", {
        Name = "TextLabel",
        Position = UDim2.new(0, 31, 0, 0),
        Size = UDim2.new(0, 126, 0, 30),
        BackgroundTransparency = 1,
        BorderSi
