--[[ You are free to modify this script, but keep the credits for the original animations. ]] --[[ Animated with Lerp Animator. ]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Remote = ReplicatedStorage:WaitForChild("01_server")
Remote:FireServer("cmd", "-gh 14255528083  88182401232891 120703065106664 17634311419 4504231783 16294349118 133585275926467 75534832042825 85784284165441 135993929294410 119442118474672 90820347305730 90820347305730")
task.wait(4.5)
Remote:FireServer("cmd", "-gh 90820347305730 90820347305730 90820347305730 90820347305730 90820347305730")
task.wait(3.2)
pcall(function()
	local G = game:GetService("GuiService")
	G:SendNotification({Title = "Credits",Text = "Made by Fauchlevent (It took 6 months),I recommend using a completely black torso and not a clothed torso, as the method used to create collision with the accessories requires erasing the actual torso. ",})
end)

do
	local player = game:GetService("Players").LocalPlayer
	local env = (getgenv and getgenv()) or _G
	for _, c in ipairs(env.__HLMeshConnections or {}) do c:Disconnect() end
	local connections = {}
	env.__HLMeshConnections = connections

	local function remove(item)
		if item:IsA("CharacterMesh") then
			task.defer(item.Destroy, item)
		end
	end

	local childConnection
	local function watch(character)
		if childConnection then childConnection:Disconnect() end
		childConnection = character.DescendantAdded:Connect(remove)
		table.insert(connections, childConnection)
		for _, item in ipairs(character:GetDescendants()) do remove(item) end
	end

	table.insert(connections, player.CharacterAdded:Connect(watch))
	if player.Character then watch(player.Character) end
end

game:GetService("NetworkClient"):SetOutgoingKBPSLimit(1e+35)

local JabNetless = true

local HatCollide = false

local ReanimMethod = "Difuse"

local PermaDeathEnabled = true
local UseFlingPart = false

local NETLESS_VELOCITY = Vector3.new(0, 35, 0)
local IMPULSE = Vector3.one
local NETLESS_NAME = "NetlessBodyVelocity"
local NETLESS_ANGULAR_NAME = "NetlessBodyAngularVelocity"
local LOOP_NAME = "render"
local FLING_DURATION = 0.87
local DIFUSE_PARTS = { "Right Arm", "Left Arm", "Right Leg", "Left Leg", "Head" }

local LIMB_TRANSPARENCY = { Arm = 0, Torso = 0, Leg = 0 }

local AccessoryMapping = {
    { MeshId = "rbxassetid://17374767929", TargetPart = "Right Arm", Offset = CFrame.Angles(0, 0, math.rad(-90)) },
    { MeshId = "rbxassetid://17374767929", TargetPart = "Left Arm",  Offset = CFrame.Angles(0, 0, math.rad(-90)) },
    { MeshId = "rbxassetid://17387586286", TargetPart = "Right Leg", Offset = CFrame.Angles(0, 0, math.rad(-90)) },
    { MeshId = "rbxassetid://14241018198", TargetPart = "Torso",     Offset = CFrame.identity },
    { MeshId = "rbxassetid://17387586286", TargetPart = "Left Leg",  Offset = CFrame.Angles(0, 0, math.rad(-90)) },
    { MeshId = "rbxassetid://11601535857", TargetPart = "Head", Offset = CFrame.Angles(0,3.141592653589793,0) },
    { MeshId = "rbxassetid://13831073174", TargetPart = "Left Arm", Offset = CFrame.new(0.017,0,-0.23) * CFrame.Angles(-1.4835298641951802,-0.15707963267948966,2.199114857512855) },
    { MeshId = "rbxassetid://13839903766", TargetPart = "Right Arm", Offset = CFrame.new(0,-0.62,-0.01) * CFrame.Angles(1.6580627893946132,0.15707963267948966,-2.199114857512855) },
    { MeshId = "rbxassetid://11159370334", TextureId = "rbxassetid://11159285454", TargetPart = "Left Leg", Offset = CFrame.Angles(1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://12652772399", TextureId = "rbxassetid://12652775021", TargetPart = "Right Leg", Offset = CFrame.new(0,-0.125,0) },
    { MeshId = "rbxassetid://14768666349", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://13421774668", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://14255522247", TargetPart = "Left Leg", Offset = CFrame.Angles(1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://14255522247", TargetPart = "Right Leg", Offset = CFrame.Angles(-1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://14768684979", TargetPart = "Left Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://14768684979", TargetPart = "Right Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://13953154391", TargetPart = "Head", Offset = CFrame.identity },
    { MeshId = "rbxassetid://13778226115", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://11159370334", TextureId = "rbxassetid://11159284657", TargetPart = "Left Leg", Offset = CFrame.Angles(1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://11263221350", TextureId = "rbxassetid://11263219250", TargetPart = "Right Leg", Offset = CFrame.Angles(-1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://12344207333", TargetPart = "Left Arm", Offset = CFrame.Angles(2,0,0) },
    { MeshId = "rbxassetid://12344206657", TargetPart = "Right Arm", Offset = CFrame.Angles(2,0,0) },
    { MeshId = "rbxassetid://110684113028749", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://13058343355", TargetPart = "Head", Offset = CFrame.Angles(0,3.141592653589793,0) },
    { MeshId = "rbxassetid://139733645770094", TargetPart = "Left Leg", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://99608462237958", TargetPart = "Right Leg", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://90736849096372", TargetPart = "Left Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://105141400603933", TargetPart = "Right Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://13953153289", TargetPart = "Head", Offset = CFrame.identity },
    { MeshId = "rbxassetid://125405780718494", TargetPart = "Left Leg", Offset = CFrame.Angles(1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://125405780718494", TargetPart = "Right Leg", Offset = CFrame.Angles(-1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://125405780718494", TargetPart = "Left Arm", Offset = CFrame.Angles(1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://125405780718494", TargetPart = "Right Arm", Offset = CFrame.Angles(-1.5707963267948966,0,1.5707963267948966) },
    { MeshId = "rbxassetid://13953094351", TargetPart = "Head", Offset = CFrame.identity },
    { MeshId = "rbxassetid://127552124837034", TargetPart = "Torso", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://121304376791439", TargetPart = "Left Leg", Offset = CFrame.identity },
    { MeshId = "rbxassetid://121304376791439", TargetPart = "Right Leg", Offset = CFrame.identity },
    { MeshId = "rbxassetid://117287001096396", TargetPart = "Left Arm", Offset = CFrame.identity },
    { MeshId = "rbxassetid://117287001096396", TargetPart = "Right Arm", Offset = CFrame.identity },
    { MeshId = "rbxassetid://13058309233", TargetPart = "Head", Offset = CFrame.Angles(0,3.141592653589793,0) },
    { MeshId = "rbxassetid://18640899369", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://18640901641", TargetPart = "Left Leg", Offset = CFrame.identity },
    { MeshId = "rbxassetid://18640901641", TargetPart = "Right Leg", Offset = CFrame.identity },
    { MeshId = "rbxassetid://18640914129", TargetPart = "Left Arm", Offset = CFrame.identity },
    { MeshId = "rbxassetid://18640914129", TargetPart = "Right Arm", Offset = CFrame.identity },
    { MeshId = "rbxassetid://126825022897778", TargetPart = "Torso", Offset = CFrame.identity },
    { TextureId = "rbxassetid://73798034827573", TargetPart = "Left Leg", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { TextureId = "rbxassetid://73798034827573", TargetPart = "Right Leg", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { TextureId = "rbxassetid://135650240593878", TargetPart = "Left Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { TextureId = "rbxassetid://135650240593878", TargetPart = "Right Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://126825022897778", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://139792224823925", TargetPart = "Torso", Offset = CFrame.identity },
    { MeshId = "rbxassetid://83395427313429", TargetPart = "Left Leg", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://83395427313429", TargetPart = "Right Leg", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://105263225400272", TargetPart = "Left Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { MeshId = "rbxassetid://105263225400272", TargetPart = "Right Arm", Offset = CFrame.Angles(0,0,1.5707963267948966) },
    { AccessoryName = "Accessory (autorig_Head)", TargetPart = "Head", Offset = CFrame.identity },
    { AccessoryName = "Accessory (autorig_Torso)", TargetPart = "Torso", Offset = CFrame.identity },
    { AccessoryName = "Accessory (autorig_LeftLeg)", TargetPart = "Left Leg", Offset = CFrame.identity },
    { AccessoryName = "Accessory (autorig_RightLeg)", TargetPart = "Right Leg", Offset = CFrame.identity },
    { AccessoryName = "Accessory (autorig_LeftArm)", TargetPart = "Left Arm", Offset = CFrame.identity },
    { AccessoryName = "Accessory (autorig_RightArm)", TargetPart = "Right Arm", Offset = CFrame.identity },
    { MeshId = "rbxassetid://4324138105", TextureId = "rbxassetid://4324138210", TargetPart = "Left Arm", Offset = CFrame.Angles(-1.6144295580947547,1.5707963267948966,0)*CFrame.new(-0.125,0.3,0) },
    { MeshId = "rbxassetid://4154474745", TextureId = "rbxassetid://4154474807", TargetPart = "Left Arm", Offset = CFrame.Angles(1.5271630954950384,-1.5707963267948966,0)*CFrame.new(-0.125,-0.3,0) },
    { MeshId = "rbxassetid://3030546036", TextureId = "rbxassetid://3650191503", TargetPart = "Right Arm", Offset = CFrame.Angles(1.5271630954950384,1.5707963267948966,0)*CFrame.new(0.125,-0.3,0) },
    { MeshId = "rbxassetid://3030546036", TextureId = "rbxassetid://3443321249", TargetPart = "Right Arm", Offset = CFrame.Angles(-1.6144295580947547,-1.5707963267948966,0)*CFrame.new(0.125,0.3,0) },
    { MeshId = "rbxassetid://3030546036", TextureId = "rbxassetid://3360974849", TargetPart = "Left Leg", Offset = CFrame.Angles(1.5271630954950384,1.5707963267948966,0)*CFrame.new(-0.125,-0.35,0) },
    { MeshId = "rbxassetid://3030546036", TextureId = "rbxassetid://3360978739", TargetPart = "Left Leg", Offset = CFrame.Angles(-1.6144295580947547,-1.5707963267948966,0)*CFrame.new(-0.125,0.3,0) },
    { MeshId = "rbxassetid://3030546036", TextureId = "rbxassetid://3033898741", TargetPart = "Right Leg", Offset = CFrame.Angles(1.5271630954950384,-1.5707963267948966,0)*CFrame.new(0.125,-0.35,0) },
    { MeshId = "rbxassetid://3030546036", TextureId = "rbxassetid://3409604993", TargetPart = "Right Leg", Offset = CFrame.Angles(-1.6144295580947547,1.5707963267948966,0)*CFrame.new(0.125,0.3,0) },
    { MeshId = "rbxassetid://4819720316", TextureId = "rbxassetid://4819722776", TargetPart = "Torso", Offset = CFrame.Angles(0,0,0.2617993877991494) },
}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

local non, nonHumanoid
local FlingPartInstance
local flingActive = false
local jabNetlessActive = false
local currentFlingConnection, characterAddedConnection, gripTask
local accessoryWatchConnection, antiSleepConnection
local nonCleanConnection
local RestoreInvisible

local PartsToSync = {}
local nonMeshQueues = {}
local mappingCounters = {}

local SetHidden = type(sethiddenproperty) == "function" and sethiddenproperty or function() end

local GlobalEnv = getgenv()
local References = GlobalEnv.__RequireAccessoryReferences or {}
GlobalEnv.__RequireAccessoryReferences = References
GlobalEnv.__HLMoved = {}
References.Character = Character

if type(GlobalEnv.RequireAccessory) ~= "function" then
    GlobalEnv.RequireAccessory = function(accessory)
        if typeof(accessory) ~= "Instance" then
            warn("RequireAccessory: a entrada precisa ser uma Instance.")
            return nil
        end

        if not accessory:IsA("Accessory") then
            warn("RequireAccessory: a Instance fornecida não é um Accessory.")
            return nil
        end

        local current = GlobalEnv.__RequireAccessoryReferences.Character
        if not current or accessory:IsDescendantOf(current) then
            return accessory
        end

        local original = current:FindFirstChild(accessory.Name)
        if original and original:IsA("Accessory") then
            return original
        end

        return accessory
    end
end

local function getCleanID(assetString)
    if type(assetString) ~= "string" then
        return ""
    end

    return assetString:match("%d+$") or assetString:match("id=(%d+)") or assetString:match("%d+") or assetString
end

local function getMeshId(handle)
    if not handle then
        return ""
    end

    if handle:IsA("MeshPart") then
        return handle.MeshId
    end

    local specialMesh = handle:FindFirstChildOfClass("SpecialMesh")
    return specialMesh and specialMesh.MeshId or ""
end

local MappedMeshIds = {}
for _, mapping in ipairs(AccessoryMapping) do
    if mapping.MeshId then
        mapping.CleanId = getCleanID(mapping.MeshId)
        MappedMeshIds[mapping.CleanId] = true
    end

    if mapping.TextureId then
        mapping.CleanTexture = getCleanID(mapping.TextureId)
    end
end

local function getTextureId(handle)
    if handle:IsA("MeshPart") then
        return getCleanID(handle.TextureID)
    end

    local specialMesh = handle:FindFirstChildOfClass("SpecialMesh")
    return specialMesh and getCleanID(specialMesh.TextureId) or ""
end

local function FindMapping(item, handle)
    local meshId = getCleanID(getMeshId(handle))
    local textureId = getTextureId(handle)

    for _, candidate in ipairs(AccessoryMapping) do
        if not mappingCounters[candidate]
            and (not candidate.CleanId or candidate.CleanId == meshId)
            and (not candidate.CleanTexture or candidate.CleanTexture == textureId)
            and (not candidate.AccessoryName or candidate.AccessoryName == item.Name) then
            mappingCounters[candidate] = true
            return candidate
        end
    end

    return nil
end

local function IsUsable(char)
    return char ~= nil
        and char ~= non
        and char.Parent ~= nil
        and char:FindFirstChildOfClass("Humanoid") ~= nil
end

local NON_JUNK_CLASSES = {
    "Trail", "Beam", "ParticleEmitter", "Fire", "Smoke", "Sparkles",
    "Light", "Sound", "Highlight",
}

local function IsOriginalInstance(instance)
    local ref = References.Character
    return (Character and instance:IsDescendantOf(Character))
        or (ref and instance:IsDescendantOf(ref))
end

local function IsNonJunk(instance)
    for _, className in ipairs(NON_JUNK_CLASSES) do
        if instance:IsA(className) then
            return true
        end
    end

    return false
end

local function CleanNonInstance(instance)
    if IsNonJunk(instance) and not IsOriginalInstance(instance) then
        pcall(function()
            if instance:IsA("Sound") then
                instance:Stop()
            end

            instance:Destroy()
        end)
    end
end

local function CleanNon(clone)
    for _, descendant in ipairs(clone:GetDescendants()) do
        CleanNonInstance(descendant)
    end

    if nonCleanConnection then
        nonCleanConnection:Disconnect()
    end

    nonCleanConnection = clone.DescendantAdded:Connect(CleanNonInstance)
end

local cameraTarget

local function FocusCamera()
    if cameraTarget then
        workspace.CurrentCamera.CameraSubject = cameraTarget
    end
end

local function DisableDeath(humanoid, reparentFirst)
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    humanoid.BreakJointsOnDeath = false

    for _, name in ipairs({ "DeathSignal", "mFolder" }) do
        local object = humanoid:FindFirstChild(name)

        if object then
            if reparentFirst then
                object.Parent = workspace
                task.wait()
            end

            object:Destroy()
        end
    end
end

local function PermaDeath(char)
    local humanoid = (char or Character):FindFirstChildOfClass("Humanoid")

    if humanoid then
        DisableDeath(humanoid, true)
    end
end

local function HideClone(clone)
    for _, object in ipairs(clone:GetDescendants()) do
        if object:IsA("BasePart") or object:IsA("Decal") then
            object.Transparency = 1
        end
    end
end

local function IndexNonAccessories(clone)
    table.clear(nonMeshQueues)

    for _, child in ipairs(clone:GetChildren()) do
        if child:IsA("Accessory") then
            local meshId = getCleanID(getMeshId(child:FindFirstChild("Handle") or GlobalEnv.__HLMoved[child]))

            if meshId ~= "" then
                local queue = nonMeshQueues[meshId]

                if not queue then
                    queue = {}
                    nonMeshQueues[meshId] = queue
                end

                table.insert(queue, child)
            end
        end
    end
end

local function createAccessorySync(item)
    local handle = item:FindFirstChild("Handle")
    if not handle then
        return
    end

    local meshId = getCleanID(getMeshId(handle))
    local mapping = FindMapping(item, handle)

    if meshId == "" and not mapping then
        return
    end

    local fallback, fallbackHandle
    local queue = nonMeshQueues[meshId]

    if queue and #queue > 0 then
        fallback = table.remove(queue, 1)

        fallbackHandle = fallback:FindFirstChild("Handle") or GlobalEnv.__HLMoved[fallback]
        if fallbackHandle then
            fallbackHandle.Transparency = 1
        end
    end

    if HatCollide then
        SetHidden(item, "BackendAccoutrementState", 0)
    end

    table.insert(PartsToSync, {
        Handle = handle,
        Mapping = mapping,
        Offset = mapping and mapping.Offset,
        FallbackHandle = fallbackHandle,
    })
end

local function AddAccessories(char, className)
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA(className) and child:FindFirstChild("Handle") ~= FlingPartInstance then
            createAccessorySync(child)
        end
    end
end

local function AddPart(part)
    if part:IsA("BasePart") and part ~= FlingPartInstance then
        table.insert(PartsToSync, {
            Handle = part,
            TargetPartDirect = non:FindFirstChild(part.Name),
        })
    end
end

local function RebuildPartsToSync(char)
    table.clear(PartsToSync)
    table.clear(mappingCounters)
    IndexNonAccessories(non)

    if ReanimMethod == "BodyParts" then
        for _, part in ipairs(char:GetChildren()) do
            AddPart(part)
        end

        AddAccessories(char, "Accessory")

    elseif ReanimMethod == "Difuse" then
        AddAccessories(char, "Accessory")

        for _, name in ipairs(DIFUSE_PARTS) do
            local part = char:FindFirstChild(name)

            if part then
                AddPart(part)
            end
        end

    elseif ReanimMethod == "Tools" then
        AddAccessories(char, "Tool")

    else
        AddAccessories(char, "Accessory")
    end
end

local function FindFlingPart(char)
    if ReanimMethod == "Hats" then
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Accessory") then
                local handle = child:FindFirstChild("Handle")

                if handle and not MappedMeshIds[getCleanID(getMeshId(handle))] then
                    return handle
                end
            end
        end

        return nil
    end

    if ReanimMethod == "Difuse" then
        return char:FindFirstChild("Right Arm") or char:FindFirstChild("RightArm")
    end

    return char:FindFirstChild("HumanoidRootPart")
end

local RIG_PARTS = {
    { "HumanoidRootPart", Vector3.new(2, 2, 1) },
    { "Torso", Vector3.new(2, 2, 1) },
    { "Head", Vector3.new(2, 1, 1) },
    { "Right Arm", Vector3.new(1, 2, 1) },
    { "Left Arm", Vector3.new(1, 2, 1) },
    { "Right Leg", Vector3.new(1, 2, 1) },
    { "Left Leg", Vector3.new(1, 2, 1) },
}

local right = CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0)
local left = CFrame.new(0, 0, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0)
local up = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0)

local RIG_JOINTS = {
    { "RootJoint", "HumanoidRootPart", "HumanoidRootPart", "Torso", up, up },
    { "Neck", "Torso", "Torso", "Head", up + Vector3.new(0, 1, 0), up + Vector3.new(0, -0.5, 0) },
    { "Right Shoulder", "Torso", "Torso", "Right Arm", right + Vector3.new(1, 0.5, 0), right + Vector3.new(-0.5, 0.5, 0) },
    { "Left Shoulder", "Torso", "Torso", "Left Arm", left + Vector3.new(-1, 0.5, 0), left + Vector3.new(0.5, 0.5, 0) },
    { "Right Hip", "Torso", "Torso", "Right Leg", right + Vector3.new(1, -1, 0), right + Vector3.new(0.5, 1, 0) },
    { "Left Hip", "Torso", "Torso", "Left Leg", left + Vector3.new(-1, -1, 0), left + Vector3.new(-0.5, 1, 0) },
}

local RIG_ATTACHMENTS = {
    Head = { HairAttachment = { 0, 0.6, 0 }, HatAttachment = { 0, 0.6, 0 }, FaceFrontAttachment = { 0, 0, -0.6 }, FaceCenterAttachment = { 0, 0, 0 } },
    Torso = { NeckAttachment = { 0, 1, 0 }, BodyFrontAttachment = { 0, 0, -0.5 }, BodyBackAttachment = { 0, 0, 0.5 },
        LeftCollarAttachment = { -1, 1, 0 }, RightCollarAttachment = { 1, 1, 0 }, WaistFrontAttachment = { 0, -1, -0.5 },
        WaistCenterAttachment = { 0, -1, 0 }, WaistBackAttachment = { 0, -1, 0.5 } },
    ["Right Arm"] = { RightShoulderAttachment = { 0, 1, 0 }, RightGripAttachment = { 0, -1, 0 } },
    ["Left Arm"] = { LeftShoulderAttachment = { 0, 1, 0 }, LeftGripAttachment = { 0, -1, 0 } },
    ["Right Leg"] = { RightFootAttachment = { 0, -1, 0 } },
    ["Left Leg"] = { LeftFootAttachment = { 0, -1, 0 } },
    HumanoidRootPart = { RootAttachment = { 0, 0, 0 } },
}

local function BuildRig(cframe)
    local model = Instance.new("Model")
    model.Name = "non"

    local parts = {}

    for _, info in ipairs(RIG_PARTS) do
        local part = Instance.new("Part")
        part.Name = info[1]
        part.Size = info[2]
        part.Transparency = 1
        part.CFrame = cframe
        part.Parent = model
        parts[info[1]] = part

        for name, position in pairs(RIG_ATTACHMENTS[info[1]] or {}) do
            local attachment = Instance.new("Attachment")
            attachment.Name = name
            attachment.Position = Vector3.new(position[1], position[2], position[3])
            attachment.Parent = part
        end
    end

    for _, info in ipairs(RIG_JOINTS) do
        local motor = Instance.new("Motor6D")
        motor.Name = info[1]
        motor.C0 = info[5]
        motor.C1 = info[6]
        motor.Part0 = parts[info[3]]
        motor.Part1 = parts[info[4]]
        motor.Parent = parts[info[2]]
    end

    local humanoid = Instance.new("Humanoid")
    humanoid.RigType = Enum.HumanoidRigType.R6
    humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    humanoid.BreakJointsOnDeath = false
    humanoid.Parent = model
    Instance.new("Animator").Parent = humanoid

    model.PrimaryPart = parts.HumanoidRootPart

    humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)

    return model, humanoid
end

local function FindAttachmentPart(rig, name)
    for _, part in ipairs(rig:GetChildren()) do
        if part:IsA("BasePart") then
            local attachment = part:FindFirstChild(name)

            if attachment then
                return part, attachment
            end
        end
    end
end

local function AttachAccessoryCopy(accessory)
    local previousArchivable = accessory.Archivable
    accessory.Archivable = true
    local copy = accessory:Clone()
    accessory.Archivable = previousArchivable

    local handle = copy and copy:FindFirstChild("Handle")
    local original = accessory:FindFirstChild("Handle")

    if not handle or not original then
        return nil
    end

    for _, object in ipairs(handle:GetDescendants()) do
        if object:IsA("Weld") or object:IsA("ManualWeld") or object:IsA("BodyMover") then
            object:Destroy()
        elseif object:IsA("BasePart") then
            object:Destroy()
        end
    end

    local bodyPart, c0, c1
    local weld = original:FindFirstChild("AccessoryWeld")

    if weld and weld.Part1 then
        bodyPart, c0, c1 = non:FindFirstChild(weld.Part1.Name), weld.C0, weld.C1
    end

    if not bodyPart then
        for _, attachment in ipairs(handle:GetChildren()) do
            if attachment:IsA("Attachment") then
                local part, bodyAttachment = FindAttachmentPart(non, attachment.Name)

                if part then
                    bodyPart, c0, c1 = part, attachment.CFrame, bodyAttachment.CFrame
                    break
                end
            end
        end
    end

    if not bodyPart then
        bodyPart, c0, c1 = non.Head, CFrame.identity, CFrame.identity
    end

    handle.Anchored = false
    handle.CanCollide = false
    handle.Massless = true
    handle.Transparency = 1
    handle.CFrame = bodyPart.CFrame * c1 * c0:Inverse()
    copy.Parent = non

    local newWeld = Instance.new("Weld")
    newWeld.Name = "AccessoryWeld"
    newWeld.C0 = c0
    newWeld.C1 = c1
    newWeld.Part0 = handle
    newWeld.Part1 = bodyPart
    newWeld.Parent = handle

    HideClone(copy)
    CleanNon(non)

    return copy
end

local function CopyAccessories(char)
    local available = {}

    for _, child in ipairs(non:GetChildren()) do
        if child:IsA("Accessory") then
            local meshId = getCleanID(getMeshId(child:FindFirstChild("Handle") or GlobalEnv.__HLMoved[child]))
            available[meshId] = (available[meshId] or 0) + 1
        end
    end

    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") then
            local meshId = getCleanID(getMeshId(child:FindFirstChild("Handle") or GlobalEnv.__HLMoved[child]))

            if (available[meshId] or 0) > 0 then
                available[meshId] -= 1
            else
                AttachAccessoryCopy(child)
            end
        end
    end
end

local function SpawnClone(cframe)
    non, nonHumanoid = BuildRig(cframe)
    References.non = non

    table.clear(PartsToSync)
    table.clear(mappingCounters)
    FocusCamera()

    return non
end

local function IsAlreadySynced(handle)
    for _, item in ipairs(PartsToSync) do
        if item.Handle == handle then
            return true
        end
    end

    return false
end

local function OnAccessoryAdded(accessory)
    if not accessory:IsA("Accessory") then
        return
    end

    if not (non and nonHumanoid) then
        return
    end

    local handle = accessory:WaitForChild("Handle", 5)

    if not handle or not handle.Parent or handle == FlingPartInstance or IsAlreadySynced(handle) then
        return
    end

    local meshId = getCleanID(getMeshId(handle))
    if meshId == "" then
        return
    end

    if ReanimMethod == "Difuse" then
        SetHidden(accessory, "BackendAccoutrementState", 2)
    end

    local copy = AttachAccessoryCopy(accessory)

    if not copy then
        return
    end

    local queue = nonMeshQueues[meshId]

    if not queue then
        queue = {}
        nonMeshQueues[meshId] = queue
    end

    table.insert(queue, copy)

    createAccessorySync(accessory)
end

local function WatchCharacterAccessories(char)
    if accessoryWatchConnection then
        accessoryWatchConnection:Disconnect()
        accessoryWatchConnection = nil
    end

    if not char then
        return
    end

    accessoryWatchConnection = char.ChildAdded:Connect(function(child)
        task.spawn(OnAccessoryAdded, child)
    end)
end

local function Sync(char)
    Character = char
    References.Character = char

    if UseFlingPart then
        FlingPartInstance = FindFlingPart(char)
    end

    RebuildPartsToSync(char)
    WatchCharacterAccessories(char)
end

local function Attach(char)
    Sync(char)
    FocusCamera()
end

local function GetOriginalCharacter()
    local ref = References.Character

    if IsUsable(ref) then
        return ref
    end

    return IsUsable(Character) and Character or nil
end

local function RemoveGrips()
    if gripTask then
        return
    end

    gripTask = task.spawn(function()
        while true do
            for _, item in ipairs(Character:GetDescendants()) do
                if item:IsA("Weld") and (item.Name == "RightGrip" or item.Name == "LeftGrip") then
                    item:Destroy()
                end
            end

            task.wait()
        end
    end)
end

local Methods = {}

Methods.Hats = function(char, humanoid)
    local head = char:FindFirstChild("Head")
    local root = char:FindFirstChild("HumanoidRootPart")
    local torso = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")

    if root then
        root:Destroy()
    end

    if torso then
        torso:Destroy()
    end

    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("BasePart") and child ~= head then
            child:Destroy()
        end
    end

    task.wait()

    if head then
        head:Destroy()
    end

    if humanoid and humanoid.Health > 0 then
        humanoid.HealthChanged:Wait()
    end
end

Methods.BreakHats = function(char)
    for _, accessory in ipairs(char:GetChildren()) do
        local handle = accessory:IsA("Accessory") and accessory:FindFirstChild("Handle")

        if handle then
            for _, object in ipairs(handle:GetDescendants()) do
                if object:IsA("Weld") and object.Name == "AccessoryWeld" then
                    object:Destroy()
                end
            end
        end
    end
end

Methods.BodyParts = function(_, humanoid)
    if not humanoid or humanoid.Health <= 0 then
        return
    end

    if pcall(function() replicatesignal(LocalPlayer.kill) end) then
        humanoid.HealthChanged:Wait()
    else
        warn("BodyParts: replicatesignal indisponível.")
    end
end

Methods.Difuse = function(char, humanoid, isRespawn)
    local root = humanoid and humanoid.RootPart
    local torso = char:FindFirstChild("Torso")

    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Accessory") then
            SetHidden(child, "BackendAccoutrementState", 2)
        end
    end

    if torso then
        torso:Destroy()
    end

    if root then
        root:Destroy()
    end

    RunService.Heartbeat:Wait()
    task.wait(0.03)

    local animate = char:FindFirstChild("Animate")
    if animate then
        animate:Destroy()
    end

    if humanoid then
        SetHidden(humanoid, "NetworkHumanoidState", 15)
    end

    char:BreakJoints()

    if isRespawn then
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("BasePart") then
                child:Destroy()
            end
        end
    end
end

Methods.Tools = function(char)
    local backpack = LocalPlayer:WaitForChild("Backpack")
    local previous = LocalPlayer.Character
    LocalPlayer.Character = non

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") then
            tool.Parent = workspace
        end
    end

    task.wait()

    for _, tool in ipairs(workspace:GetChildren()) do
        if tool:IsA("Tool") then
            tool.Parent = char
        end
    end

    LocalPlayer.Character = previous
    RemoveGrips()
end

assert(Methods[ReanimMethod], "ReanimMethod inválido: " .. tostring(ReanimMethod))

local function Reanimate(char, isRespawn)
    Methods[ReanimMethod](char, char:FindFirstChildOfClass("Humanoid"), isRespawn)
end

local function ActivateJabNetless()
    if not JabNetless then
        return
    end

    local remote = ReplicatedStorage:WaitForChild("01_server", 10)

    if not remote then
        warn("JabNetless: remote 01_server não encontrado, usando o netless normal.")
        return
    end

    remote:FireServer("cmd", "-net")
    jabNetlessActive = true
end

local function StopFling()
    if not flingActive then
        return
    end

    flingActive = false

    if currentFlingConnection then
        currentFlingConnection:Disconnect()
        currentFlingConnection = nil
    end

    if FlingPartInstance then
        SetHidden(FlingPartInstance, "PhysicsRepRootPart", nil)
        FlingPartInstance.Velocity = Vector3.zero
        FlingPartInstance.RotVelocity = Vector3.zero
    end
end

local function Fling(target)
    if not UseFlingPart or not FlingPartInstance then
        warn("Fling desativado ou FlingPart não encontrado!")
        return
    end

    if flingActive then
        StopFling()
        task.wait(0.1)
    end

    local targetCharacter = typeof(target) == "Instance"
        and (target:IsA("Player") and target.Character or target)
    local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")

    if not targetRoot then
        warn("Alvo inválido ou HumanoidRootPart não encontrado!")
        return
    end

    flingActive = true
    local startTime = os.clock()

    currentFlingConnection = RunService.RenderStepped:Connect(function()
        if os.clock() - startTime < FLING_DURATION
            and targetRoot.Parent
            and FlingPartInstance
            and FlingPartInstance.Parent then

            SetHidden(FlingPartInstance, "PhysicsRepRootPart", targetRoot)
            FlingPartInstance.CFrame = targetRoot.CFrame
            FlingPartInstance.Velocity = Vector3.one * 9999
            FlingPartInstance.RotVelocity = Vector3.one * 9999
        else
            StopFling()
        end
    end)
end

local function ConnectC()
    local char = LocalPlayer.Character

    if not char or char == non then
        char = GetOriginalCharacter()
    end

    if not char or not char.Parent or not non then
        warn("ConnectC: nenhum character válido encontrado para conectar.")
        return
    end

    char.Archivable = true
    References.Character = char

    if PermaDeathEnabled then
        PermaDeath(char)
    end

    CopyAccessories(char)
    Reanimate(char, false)
    Attach(char)
end

local function resetClone()
    local root = non and non:FindFirstChild("HumanoidRootPart")

    if root then
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.CFrame += Vector3.new(0, 4, 0)
    end
end

local function UpdateC()
    local char = GetOriginalCharacter()

    if char then
        CopyAccessories(char)
        Sync(char)
    end
end

local NewC = ConnectC

local StopFDless

local function DestroyC()
    StopFling()

    pcall(RunService.UnbindFromRenderStep, RunService, LOOP_NAME)

    if characterAddedConnection then
        characterAddedConnection:Disconnect()
        characterAddedConnection = nil
    end

    if accessoryWatchConnection then
        accessoryWatchConnection:Disconnect()
        accessoryWatchConnection = nil
    end

    if antiSleepConnection then
        antiSleepConnection:Disconnect()
        antiSleepConnection = nil
    end

    if nonCleanConnection then
        nonCleanConnection:Disconnect()
        nonCleanConnection = nil
    end

    RestoreInvisible()

    if gripTask then
        task.cancel(gripTask)
        gripTask = nil
    end

    for _, item in ipairs(PartsToSync) do
        local handle = item.Handle
        local velocity = handle and handle.Parent and handle:FindFirstChild(NETLESS_NAME)
        local angular = handle and handle.Parent and handle:FindFirstChild(NETLESS_ANGULAR_NAME)

        if velocity then
            velocity:Destroy()
        end

        if angular then
            angular:Destroy()
        end
    end

    local original = GetOriginalCharacter()

    StopFDless()

    local humanoid = original and original:FindFirstChildOfClass("Humanoid")

    if humanoid then
        workspace.CurrentCamera.CameraSubject = humanoid
    end

    if original then
        LocalPlayer.Character = original
    end

    if non then
        non:Destroy()
        non, nonHumanoid = nil, nil
    end

    local gui = GlobalEnv.__GarryGui

    if gui then
        gui:Destroy()
        GlobalEnv.__GarryGui = nil
    end

    table.clear(PartsToSync)
    table.clear(mappingCounters)
    table.clear(nonMeshQueues)

    FlingPartInstance = nil
    References.non = nil

    print("DestroyC: clone, backup e loops destruídos/desconectados.")
end

if PermaDeathEnabled then
    PermaDeath(Character)
end

Character.Archivable = true

local startCFrame = Character:WaitForChild("HumanoidRootPart").CFrame
SpawnClone(startCFrame)
CopyAccessories(Character)

LocalPlayer.SimulationRadius = 9e9

Reanimate(Character, false)

ActivateJabNetless()

characterAddedConnection = LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    if newCharacter == non then
        return
    end

    newCharacter:WaitForChild("HumanoidRootPart", 10)
    task.wait(0.3)

    if not newCharacter.Parent then
        return
    end

    References.Character = newCharacter
    ConnectC()
end)

Sync(Character)

local FD_STEP = "FDlessVirtual"
local cameraOverride
local fdConnections = {}

local function SolveJoints()
    local root = non:FindFirstChild("HumanoidRootPart")
    local joints = {}

    for _, object in ipairs(non:GetDescendants()) do
        if (object:IsA("Motor6D") or object:IsA("Weld")) and object.Part0 and object.Part1 then
            table.insert(joints, object)
        end
    end

    local solved = { [root] = true }
    local changed = true

    while changed do
        changed = false

        for _, joint in ipairs(joints) do
            local part0, part1 = joint.Part0, joint.Part1

            if solved[part0] and not solved[part1] then
                part1.CFrame = part0.CFrame * joint.C0 * joint.C1:Inverse()
                solved[part1] = true
                changed = true
            elseif solved[part1] and not solved[part0] then
                part0.CFrame = part1.CFrame * joint.C1 * joint.C0:Inverse()
                solved[part0] = true
                changed = true
            end
        end
    end
end

local function StartFDless()
    local UserInputService = game:GetService("UserInputService")
    local controls = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
    local velocityY, jumpRequested = 0, false

    cameraTarget = Instance.new("Part")
    cameraTarget.Name = "FDlessCamera"
    cameraTarget.Size = Vector3.one
    cameraTarget.Transparency = 1
    cameraTarget.Anchored = true
    cameraTarget.CanCollide = false
    cameraTarget.CanQuery = false
    cameraTarget.CanTouch = false
    cameraTarget.CFrame = non.HumanoidRootPart.CFrame
    cameraTarget.Parent = workspace

    GlobalEnv.__HLSubject = function(subject)
        cameraOverride = (subject and subject:IsA("BasePart")) and subject or nil
        FocusCamera()
    end

    table.insert(fdConnections, UserInputService.JumpRequest:Connect(function()
        jumpRequested = true
    end))

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true

    RunService:BindToRenderStep(FD_STEP, Enum.RenderPriority.Camera.Value - 1, function(dt)
        dt = math.min(dt, 1 / 20)

        local root = non.HumanoidRootPart
        local camera = workspace.CurrentCamera
        local position = root.Position
        local move = controls:GetMoveVector()
        local look = camera.CFrame.LookVector * Vector3.new(1, 0, 1)
        local forward = look.Magnitude > 0.01 and look.Unit or root.CFrame.LookVector
        local direction = forward * -move.Z + forward:Cross(Vector3.yAxis) * move.X

        if direction.Magnitude > 1 then
            direction = direction.Unit
        end

        local walk = direction * nonHumanoid.WalkSpeed

        params.FilterDescendantsInstances = { References.Character, cameraTarget }
        GlobalEnv.__HLMoveDir = direction
        GlobalEnv.__HLIgnore = params.FilterDescendantsInstances

        if GlobalEnv.__HLRagdoll then
            if jumpRequested then GlobalEnv.__HLJumpReq = true end
            jumpRequested, velocityY = false, 0
            GlobalEnv.__HLAir = false
            SolveJoints()
            cameraTarget.CFrame = cameraOverride and cameraOverride.CFrame or CFrame.new(root.Position + Vector3.new(0, 1.5, 0))
            return
        end

        for _ = 1, 2 do
            if walk.Magnitude < 0.01 then break end
            local wall = workspace:Blockcast(CFrame.new(position + Vector3.new(0, 0.25, 0)), Vector3.new(1.6, 3.5, 1.6),
                walk * dt + walk.Unit * 0.25, params)
            if not wall then break end
            local normal = wall.Normal * Vector3.new(1, 0, 1)
            if normal.Magnitude < 0.01 then break end
            normal = normal.Unit
            walk -= normal * math.min(walk:Dot(normal), 0)
        end
        for i = 0, 7 do
            local a = i * math.pi / 4
            local d = Vector3.new(math.cos(a), 0, math.sin(a))
            for _, y in ipairs({-1, 1}) do
                local hit = workspace:Raycast(position + Vector3.new(0, y, 0), d * 0.95, params)
                if hit and math.abs(hit.Normal.Y) < 0.4 then
                    position -= d * (0.95 - hit.Distance)
                end
            end
        end
        if velocityY > 0 and workspace:Raycast(position, Vector3.new(0, 2 + velocityY * dt, 0), params) then
            velocityY = 0
        end

        position += walk * dt

        local ground
        for _, o in ipairs({Vector3.zero, Vector3.new(0.7, 0, 0.4), Vector3.new(-0.7, 0, 0.4), Vector3.new(0.7, 0, -0.4), Vector3.new(-0.7, 0, -0.4)}) do
            local hit = workspace:Raycast(position + o, Vector3.new(0, -(3 + math.max(-velocityY * dt, 0) + 0.5), 0), params)
            if hit and (not ground or hit.Position.Y > ground.Position.Y) then ground = hit end
        end

        if ground and velocityY <= 0 then
            velocityY = 0
            position = Vector3.new(position.X, position.Y + (ground.Position.Y + 3 - position.Y) * math.min(dt * 20, 1), position.Z)

            local jumpPower = nonHumanoid.UseJumpPower and nonHumanoid.JumpPower
                or math.sqrt(2 * workspace.Gravity * nonHumanoid.JumpHeight)

            if (jumpRequested or UserInputService:IsKeyDown(Enum.KeyCode.Space)) and jumpPower > 0 then
                velocityY = jumpPower
                position += Vector3.new(0, velocityY * dt, 0)
            end
        else
            velocityY -= workspace.Gravity * dt
            position += Vector3.new(0, velocityY * dt, 0)
        end

        jumpRequested = false
        GlobalEnv.__HLAir = not (ground and velocityY <= 0)
        GlobalEnv.__HLVelY = velocityY

        if position.Y < workspace.FallenPartsDestroyHeight + 20 then
            position, velocityY = startCFrame.Position + Vector3.new(0, 5, 0), 0
        end

        local rotation = root.CFrame.Rotation

        if not GlobalEnv.__HLShiftLock and nonHumanoid.AutoRotate and direction.Magnitude > 0.05 then
            rotation = rotation:Lerp(CFrame.lookAt(Vector3.zero, direction), math.min(dt * 12, 1))
        end

        root.CFrame = CFrame.new(position) * rotation
        root.AssemblyLinearVelocity = walk + Vector3.new(0, velocityY, 0)

        SolveJoints()

        for _, joint in ipairs(GlobalEnv.__HLEmoteJoints or {}) do
            if joint.Part0 and joint.Part1 then
                joint.Part1.CFrame = joint.Part0.CFrame * joint.C0 * joint.C1:Inverse()
            end
        end

        cameraTarget.CFrame = cameraOverride and cameraOverride.CFrame or CFrame.new(position + Vector3.new(0, 1.5, 0)) * rotation

        if camera.CameraSubject ~= cameraTarget then
            camera.CameraSubject = cameraTarget
        end
    end)
end

function StopFDless()
    pcall(RunService.UnbindFromRenderStep, RunService, FD_STEP)

    for _, connection in ipairs(fdConnections) do
        connection:Disconnect()
    end

    if cameraTarget then
        cameraTarget:Destroy()
        cameraTarget = nil
    end

    for _, handle in pairs(GlobalEnv.__HLMoved) do
        handle:Destroy()
    end

    table.clear(GlobalEnv.__HLMoved)
    GlobalEnv.__HLSubject = nil
end

local API = {
    Fling = Fling,
    StopFling = StopFling,
    ConnectC = ConnectC,
    resetClone = resetClone,
    DestroyC = DestroyC,
    UpdateC = UpdateC,
    NewC = NewC,
}

for name, callback in pairs(API) do
    GlobalEnv[name] = callback
    _G[name] = callback
    shared[name] = callback
end

local invisibleRequested = false
local invisibleValue = 0
local invisibleExcluded = {}
local invisibleSaved = {}

local function GetLimbKind(item)
    local name = item.TargetPartDirect and item.Handle.Name or (item.Mapping and item.Mapping.TargetPart)

    if type(name) ~= "string" then
        return nil
    end

    if name:find("Arm") then
        return "Arm"
    elseif name:find("Torso") then
        return "Torso"
    elseif name:find("Leg") then
        return "Leg"
    end

    return nil
end

local invisibleLimbs = nil

local function ApplyLimbTransparency()
    for _, item in ipairs(PartsToSync) do
        local handle = item.Handle
        local kind = handle and handle.Parent and GetLimbKind(item)

        if kind then
            local value = invisibleLimbs and invisibleLimbs[kind]
            handle.Transparency = value ~= nil and value or LIMB_TRANSPARENCY[kind]
        end
    end
end

local function IsExcludedFromInvisible(item)
    local handle = item.Handle
    local meshId = getCleanID(getMeshId(handle))
    local accessory = handle.Parent

    return invisibleExcluded[meshId] == true
        or invisibleExcluded[handle.Name] == true
        or (accessory and invisibleExcluded[accessory.Name] == true)
end

local function ApplyInvisible()
    if not invisibleRequested then
        return
    end

    for _, item in ipairs(PartsToSync) do
        local handle = item.Handle

        if handle and handle.Parent and not GetLimbKind(item) and not IsExcludedFromInvisible(item) then
            if invisibleSaved[handle] == nil then
                invisibleSaved[handle] = handle.Transparency
            end

            handle.Transparency = invisibleValue
        end
    end
end

RestoreInvisible = function()
    invisibleRequested = false
    invisibleLimbs = nil
    table.clear(invisibleExcluded)

    for handle, original in pairs(invisibleSaved) do
        if handle.Parent then
            handle.Transparency = original
        end
    end

    table.clear(invisibleSaved)
end

local function RequestInvisible(value, excluded, limbs)
    if value == nil or value == false or value == 0 then
        RestoreInvisible()
        return true
    end

    if value == true then
        value = 1
    end

    if type(value) ~= "number" then
        warn("RequestInvisible: valor inválido (use número de 0 a 1, true ou false).")
        return false
    end

    for handle, original in pairs(invisibleSaved) do
        if handle.Parent then
            handle.Transparency = original
        end
    end

    table.clear(invisibleSaved)
    table.clear(invisibleExcluded)
    invisibleValue = math.clamp(value, 0, 1)

    invisibleLimbs = nil

    if type(limbs) == "table" then
        invisibleLimbs = {}

        for _, kind in ipairs({ "Arm", "Torso", "Leg" }) do
            if type(limbs[kind]) == "number" then
                invisibleLimbs[kind] = math.clamp(limbs[kind], 0, 1)
            end
        end
    end

    if type(excluded) == "table" then
        for key, entry in pairs(excluded) do
            local name = type(key) == "string" and key or tostring(entry)
            invisibleExcluded[name] = true
            invisibleExcluded[getCleanID(name)] = true
        end
    end

    invisibleRequested = true
    ApplyInvisible()

    return true
end

GlobalEnv.RequestInvisible = RequestInvisible
_G.RequestInvisible = RequestInvisible
shared.RequestInvisible = RequestInvisible

local function ResolveTarget(item)
    if item.TargetPartDirect then
        return item.TargetPartDirect
    end

    if item.Mapping then
        return non:FindFirstChild(item.Mapping.TargetPart)
    end

    return item.FallbackHandle
end

local function RequestOriginal(part)
    if typeof(part) ~= "Instance" then
        return nil
    end

    for _, item in ipairs(PartsToSync) do
        local handle = item.Handle

        if handle and handle.Parent and (handle == part or ResolveTarget(item) == part) then
            return handle
        end
    end

    return part
end

GlobalEnv.RequestOriginal = RequestOriginal
_G.RequestOriginal = RequestOriginal
shared.RequestOriginal = RequestOriginal

local function GetAntiSleepRotVelocity()
    if jabNetlessActive then
        return Vector3.zero
    end

    return Vector3.new(0, math.sin(os.clock()), 0)
end

local function ApplyNetless(handle)
    local velocity = handle:FindFirstChild(NETLESS_NAME)

    if not velocity then
        velocity = Instance.new("BodyVelocity")
        velocity.Name = NETLESS_NAME
    end

    velocity.MaxForce = Vector3.one * math.huge
    velocity.P = math.huge
    velocity.Parent = handle
    velocity.Velocity = jabNetlessActive and Vector3.zero or NETLESS_VELOCITY

    if not jabNetlessActive then
        handle:ApplyImpulse(IMPULSE)
    end

    local angular = handle:FindFirstChild(NETLESS_ANGULAR_NAME)

    if not angular then
        angular = Instance.new("BodyAngularVelocity")
        angular.Name = NETLESS_ANGULAR_NAME
    end

    angular.MaxTorque = Vector3.one * math.huge
    angular.P = math.huge
    angular.Parent = handle
    angular.AngularVelocity = GetAntiSleepRotVelocity()
end

antiSleepConnection = RunService.Heartbeat:Connect(function()
    local rotVelocity = GetAntiSleepRotVelocity()

    for _, item in ipairs(PartsToSync) do
        local handle = item.Handle

        if handle and handle.Parent and not (flingActive and handle == FlingPartInstance) then
            handle.RotVelocity = rotVelocity

            local angular = handle:FindFirstChild(NETLESS_ANGULAR_NAME)

            if angular then
                angular.AngularVelocity = rotVelocity
            end
        end
    end
end)

RunService:BindToRenderStep(LOOP_NAME, 1, function()
    LocalPlayer.SimulationRadius = 9e9

    local rigRoot = non and non:FindFirstChild("HumanoidRootPart")

    if rigRoot then
        if rigRoot.Position.Y < workspace.FallenPartsDestroyHeight + 20 then
            rigRoot.AssemblyLinearVelocity = Vector3.zero
            rigRoot.CFrame = CFrame.new(startCFrame.Position + Vector3.new(0, 5, 0))
        end
    end

    RunService.Heartbeat:Wait()

    ApplyInvisible()
    ApplyLimbTransparency()

    local amount = math.sin(os.clock() * 30) * 0.00005
    local jitter = CFrame.new(amount, amount, amount)

    for _, item in ipairs(PartsToSync) do
        local handle = item.Handle

        if handle and handle.Parent and not (flingActive and handle == FlingPartInstance) then
            local target = ResolveTarget(item)

            if target then
                local cframe = target.CFrame

                if item.Offset then
                    cframe *= item.Offset
                end

                handle.CFrame = cframe * jitter
            end

            ApplyNetless(handle)

            SetHidden(handle, "NetworkIsSleeping", false)

            handle.CanCollide = false
            handle.CanTouch = false
            handle.CanQuery = false
            handle.RootPriority = 127
        end
    end

    if FlingPartInstance and not flingActive then
        FlingPartInstance.Velocity = Vector3.one * 1e10
        FlingPartInstance.RotVelocity = Vector3.one * 999

        local root = non and non:FindFirstChild("HumanoidRootPart")

        if root then
            FlingPartInstance.CFrame = root.CFrame + Vector3.new(0, -3, 0)
        end
    end
end)

local function StartRealisticCamera(char, humanoid, hrp, isCrouching)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local env = (getgenv and getgenv()) or _G
if env.__HLCamStop then env.__HLCamStop() end
env.__HLShiftLock = false
local SHIFT_SIDE = 1.75
local sideNow, wasLocked = 0.8, false

local DISTANCE = 10
local HEIGHT = 4.2
local LOOK_HEIGHT = 2.1
local SIDE_OFFSET = 0.8
local POSITION_SPRING = 9
local ROTATION_SMOOTHNESS = 14
local ZOOM_SMOOTHNESS = 10

local NORMAL_FOV = 70
local MOVING_FOV = 74
local FOV_SMOOTHNESS = 5

local HANDHELD_ROLL = 0.35
local HANDHELD_PITCH = 0.25
local HANDHELD_SPEED = 0.5
local STRAFE_ROLL = 2.2
local VELOCITY_PITCH = 1.2

local FIRST_PERSON_THRESHOLD = 0.6
local FP_FOV = 82
local FP_MOVING_FOV = 86
local FP_EYE_UP = 0.1
local FP_EYE_FORWARD = 0.18
local FP_EYE_SIDE = 0
local BODY_FOLLOWS_CAMERA = true
local BODY_TURN_SPEED = 16

local BREATH_AMOUNT = 0.012
local BREATH_SPEED = 1.7
local BOB_X, BOB_Y, BOB_Z = 0.02, 0.03, 0.012
local BOB_SPEED = 8.5
local RUN_BOB_MULT = 1.35
local FP_STRAFE_ROLL = 1.1
local FP_ACCEL_PITCH = 0.7
local MICRO_SHAKE = 0.003
local MICRO_SHAKE_SPEED = 13

local LAND_IMPULSE = 9
local LAND_K, LAND_C = 150, 13
local LAND_THIRD_SCALE = 0.5

local TOUCH_SENSITIVITY = 0.012
local MOUSE_SENSITIVITY = 0.005
local MIN_PITCH = math.rad(-80)
local MAX_PITCH = math.rad(75)
local TOUCH_ZOOM_SENSITIVITY = 0.025
local MOUSE_ZOOM_SENSITIVITY = 1

local ALLOW_WALL_CLIP = false
local COLLISION_RADIUS = 0.45
local WALL_PADDING = 0.15

local Character, Humanoid, Root, Head = char, humanoid, hrp, char:FindFirstChild("Head")
local yaw, pitch = 0, math.rad(-8)
local targetYaw, targetPitch = 0, math.rad(-8)

local currentDistance, targetDistance = DISTANCE, DISTANCE
local collisionLength = DISTANCE

local focusPos, focusVel = Vector3.zero, Vector3.zero
local landOffset, landVel = 0, 0
local lastYVel = 0

local time_ = 0
local bobTime = 0
local lastVelocity = Vector3.zero
local smoothAccel = Vector3.zero

local firstPerson = false

local draggingTouch = nil
local activeTouches = {}
local pinchDistance = nil

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true

local function alphaFor(speed, dt)
	return 1 - math.exp(-speed * dt)
end

local function angleLerp(a, b, speed, dt)
	local d = math.atan2(math.sin(b - a), math.cos(b - a))
	return a + d * alphaFor(speed, dt)
end

local function getZoomLimits()
	local mn = Player.CameraMinZoomDistance
	local mx = math.max(Player.CameraMaxZoomDistance, mn)
	return mn, mx
end

local function clampZoom()
	local mn, mx = getZoomLimits()
	targetDistance = math.clamp(targetDistance, mn, mx)
end

local function setMode(fp)
	if fp == firstPerson then return end
	firstPerson = fp
	if not UserInputService.TouchEnabled then
		UserInputService.MouseBehavior = fp and Enum.MouseBehavior.LockCenter or Enum.MouseBehavior.Default
	end
	if not fp then collisionLength = currentDistance end
end

local conns = {}
do
	local look = Root.CFrame.LookVector
	yaw = math.atan2(-look.X, -look.Z)
	targetYaw = yaw
	local mn, mx = getZoomLimits()
	targetDistance = math.clamp(DISTANCE, mn, mx)
	currentDistance, collisionLength = targetDistance, targetDistance
	focusPos = Root.Position + Vector3.new(0, LOOK_HEIGHT, 0)
end

local touchInfo = {}

local function overGui(position)
	local ok, objects = pcall(function()
		return Player.PlayerGui:GetGuiObjectsAtPosition(position.X, position.Y)
	end)
	if not (ok and objects) then return false end
	for _, gui in ipairs(objects) do
		local big = gui.AbsoluteSize.X > Camera.ViewportSize.X * 0.5 and gui.AbsoluteSize.Y > Camera.ViewportSize.Y * 0.5
		if gui.Visible and not big and (gui:IsA("GuiButton") or gui:IsA("ScrollingFrame") or gui:IsA("TextBox")) then
			return true
		end
	end
	return false
end

local function dropTouch(input)
	activeTouches[input] = nil
	touchInfo[input] = nil
	if input == draggingTouch then
		draggingTouch = nil
		for other in pairs(activeTouches) do draggingTouch = other break end
	end
	local count = 0
	for _ in pairs(activeTouches) do count += 1 end
	if count < 2 then pinchDistance = nil end
end

table.insert(conns, UserInputService.TouchStarted:Connect(function(input, processed)
	if processed or overGui(input.Position) then
		touchInfo[input] = {ui = true}
		return
	end
	activeTouches[input] = input.Position
	touchInfo[input] = {delta = Vector2.zero, time = 0}
	if not draggingTouch then draggingTouch = input end
end))

table.insert(conns, UserInputService.TouchMoved:Connect(function(input, processed)
	local info = touchInfo[input]
	if info and info.ui then return end
	if not activeTouches[input] then return end
	if processed then
		touchInfo[input] = {ui = true}
		dropTouch(input)
		return
	end
	activeTouches[input] = input.Position
	info.delta, info.time = Vector2.new(input.Delta.X, input.Delta.Y), os.clock()

	local list = {}
	for touch, pos in pairs(activeTouches) do
		if touch.UserInputState ~= Enum.UserInputState.End then table.insert(list, touch) end
	end
	local isPinch = false
	if #list >= 2 then
		local t1, t2 = list[1], list[2]
		local d = (activeTouches[t1] - activeTouches[t2])
		local i1, i2 = touchInfo[t1], touchInfo[t2]
		if d.Magnitude > 1 and i1 and i2 then
			local parallel = os.clock() - i1.time < 0.25 and os.clock() - i2.time < 0.25
				and i1.delta:Dot(i2.delta) > 0.5 * i1.delta.Magnitude * i2.delta.Magnitude
				and i1.delta.Magnitude > 0.5 and i2.delta.Magnitude > 0.5
			local radial = math.abs(input.Delta.X * d.Unit.X + input.Delta.Y * d.Unit.Y)
			isPinch = not parallel and (radial > 0.35 * Vector2.new(input.Delta.X, input.Delta.Y).Magnitude or pinchDistance ~= nil)
		end
		if isPinch then
			if pinchDistance then
				targetDistance -= (d.Magnitude - pinchDistance) * TOUCH_ZOOM_SENSITIVITY
				clampZoom()
			end
			pinchDistance = d.Magnitude
			return
		end
		pinchDistance = nil
	end

	if input == draggingTouch then
		targetYaw -= input.Delta.X * TOUCH_SENSITIVITY
		targetPitch = math.clamp(
			targetPitch - input.Delta.Y * TOUCH_SENSITIVITY,
			MIN_PITCH, MAX_PITCH
		)
	end
end))

table.insert(conns, UserInputService.TouchEnded:Connect(function(input)
	dropTouch(input)
	touchInfo[input] = nil
end))

table.insert(conns, UserInputService.InputChanged:Connect(function(input, processed)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		local rotate = firstPerson or env.__HLShiftLock
			or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
		if rotate and not processed then
			targetYaw -= input.Delta.X * MOUSE_SENSITIVITY
			targetPitch = math.clamp(
				targetPitch - input.Delta.Y * MOUSE_SENSITIVITY,
				MIN_PITCH, MAX_PITCH
			)
		end
	elseif input.UserInputType == Enum.UserInputType.MouseWheel and not processed then
		targetDistance -= input.Position.Z * MOUSE_ZOOM_SENSITIVITY
		clampZoom()
	end
end))

local function springVec(pos, vel, target, freq, dt)
	local accel = -freq * freq * (pos - target) - 2 * freq * vel
	vel += accel * dt
	pos += vel * dt
	return pos, vel
end

local function safeLength(origin, direction, length)
	if ALLOW_WALL_CLIP or not Character then
		return length
	end
	raycastParams.FilterDescendantsInstances = { Character, Player.Character }
	local result = workspace:Spherecast(
		origin, COLLISION_RADIUS, direction.Unit * length, raycastParams
	)
	if result then
		return math.max(result.Distance - WALL_PADDING, 0.5)
	end
	return length
end

local function firstPersonCFrame(dt, velocity, speed)
	local maxSpeed = math.max(Humanoid.WalkSpeed, 1)
	local moveAlpha = math.clamp(speed / maxSpeed, 0, 1.5)
	local grounded
	grounded = not env.__HLAir
	local running = speed > maxSpeed * 0.9
	local bobMult = running and RUN_BOB_MULT or 1

	smoothAccel = smoothAccel:Lerp(velocity - lastVelocity, math.clamp(dt * 12, 0, 1))
	lastVelocity = velocity

	if speed > 0.5 and grounded then
		bobTime += dt * BOB_SPEED * math.clamp(speed / 8, 0.65, 1.8)
	end
	local groundFactor = grounded and 1 or 0

	local bobX = math.sin(bobTime) * BOB_X * moveAlpha * bobMult * groundFactor
	local bobY = math.sin(bobTime * 2) * BOB_Y * moveAlpha * bobMult * groundFactor
	local bobZ = math.cos(bobTime) * BOB_Z * moveAlpha * groundFactor
	local breath = math.sin(time_ * BREATH_SPEED) * BREATH_AMOUNT

	local micro = Vector3.new(
		math.noise(time_ * MICRO_SHAKE_SPEED, 0.1) * MICRO_SHAKE,
		math.noise(time_ * MICRO_SHAKE_SPEED, 7.3) * MICRO_SHAKE,
		math.noise(time_ * MICRO_SHAKE_SPEED, 13.7) * MICRO_SHAKE
	)

	local yawCF = CFrame.Angles(0, yaw, 0)
	local localAccel = yawCF:VectorToObjectSpace(smoothAccel)
	local localVel = yawCF:VectorToObjectSpace(velocity)

	local headPos = Head and Head.Position or (Root.Position + Vector3.new(0, 1.5, 0))
	local eye = headPos + yawCF:VectorToWorldSpace(
		Vector3.new(FP_EYE_SIDE, FP_EYE_UP, -FP_EYE_FORWARD)
	)

	local offset = Vector3.new(
		bobX + micro.X - localAccel.X * 0.015,
		bobY + breath + micro.Y + landOffset * 0.1 - localAccel.Y * 0.01,
		bobZ + micro.Z - localAccel.Z * 0.015
	)

	local strafe = math.clamp(localVel.X / 16, -1, 1)
	local forward = math.clamp(-localVel.Z / 16, -1, 1)
	local accelPitch = math.rad(math.clamp(-localAccel.Z / 12, -1, 1) * FP_ACCEL_PITCH)
	local roll = math.rad(-strafe * FP_STRAFE_ROLL) + math.rad(forward * 0.45)

	return CFrame.new(eye + yawCF:VectorToWorldSpace(offset))
		* CFrame.fromOrientation(pitch, yaw, 0)
		* CFrame.Angles(accelPitch + math.rad(landOffset * 0.6), 0, roll)
end

local function thirdPersonCFrame(dt, velocity, speed)
	local target = Root.Position + Vector3.new(0, LOOK_HEIGHT - (isCrouching() and 1.2 or 0), 0)
	focusPos, focusVel = springVec(focusPos, focusVel, target, POSITION_SPRING, dt)

	local rot = CFrame.fromOrientation(pitch, yaw, 0)

	local t = time_ * HANDHELD_SPEED
	local swayRoll = math.rad(math.noise(t, 1.3) * HANDHELD_ROLL * 2)
	local swayPitch = math.rad(math.noise(t, 4.7) * HANDHELD_PITCH * 2)
	local swayYaw = math.rad(math.noise(t, 9.1) * HANDHELD_PITCH * 2)

	local rightVel = velocity:Dot(rot.RightVector) / 16
	local fwdVel = velocity:Dot(Vector3.new(rot.LookVector.X, 0, rot.LookVector.Z).Unit) / 16
	local moveRoll = math.rad(-math.clamp(rightVel, -1, 1) * STRAFE_ROLL)
	local movePitch = math.rad(-math.clamp(fwdVel, -1, 1) * VELOCITY_PITCH)

	sideNow += ((env.__HLShiftLock and SHIFT_SIDE or SIDE_OFFSET) - sideNow) * alphaFor(12, dt)
	local desired = Vector3.new(sideNow, HEIGHT - LOOK_HEIGHT, currentDistance)
	local desiredWorld = rot:VectorToWorldSpace(desired)
	local length = desiredWorld.Magnitude

	local hitLength = safeLength(focusPos, desiredWorld, length)
	if hitLength < collisionLength then
		collisionLength = hitLength
	else
		collisionLength += (hitLength - collisionLength) * alphaFor(6, dt)
	end

	local position = focusPos + desiredWorld.Unit * collisionLength
	position += Vector3.new(0, landOffset * LAND_THIRD_SCALE * 0.1, 0)

	return CFrame.new(position)
		* CFrame.fromOrientation(pitch, yaw, 0)
		* CFrame.Angles(movePitch + swayPitch, swayYaw, moveRoll + swayRoll)
end

local function update(dt)
	dt = math.min(dt, 1 / 20)
	time_ += dt

	Camera = workspace.CurrentCamera or Camera
	if Camera.CameraType ~= Enum.CameraType.Scriptable then
		Camera.CameraType = Enum.CameraType.Scriptable
	end

	if not Character or not Humanoid or not Root or not Root.Parent then
		return
	end

	local mn = getZoomLimits()
	clampZoom()
	currentDistance += (targetDistance - currentDistance) * alphaFor(ZOOM_SMOOTHNESS, dt)
	setMode(targetDistance <= FIRST_PERSON_THRESHOLD and mn <= FIRST_PERSON_THRESHOLD)

	local locked = env.__HLShiftLock
	if not UserInputService.TouchEnabled then
		if locked then
			UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		elseif wasLocked and not firstPerson then
			UserInputService.MouseBehavior = Enum.MouseBehavior.Default
		end
	end
	if locked then
		Humanoid.AutoRotate = false
	elseif wasLocked then
		Humanoid.AutoRotate = true
	end
	wasLocked = locked
	if locked and not env.__HLRagdoll then
		local goal = CFrame.new(Root.Position) * CFrame.Angles(0, targetYaw, 0)
		Root.CFrame = Root.CFrame:Lerp(goal, alphaFor(BODY_TURN_SPEED, dt))
	end

	if firstPerson then
		yaw = targetYaw
		pitch = targetPitch
	else
		yaw = angleLerp(yaw, targetYaw, ROTATION_SMOOTHNESS, dt)
		pitch += (targetPitch - pitch) * alphaFor(ROTATION_SMOOTHNESS, dt)
	end

	local yVel = Root.AssemblyLinearVelocity.Y
	if lastYVel < -20 and yVel > -3 then landVel -= math.clamp(-lastYVel / 60, 0, 1) * LAND_IMPULSE end
	lastYVel = yVel
	local landAccel = -LAND_K * landOffset - LAND_C * landVel
	landVel += landAccel * dt
	landOffset += landVel * dt

	local velocity = Root.AssemblyLinearVelocity
	local speed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
	local maxSpeed = math.max(Humanoid.WalkSpeed, 1)

	local cf
	if firstPerson then
		cf = firstPersonCFrame(dt, velocity, speed)
	else
		cf = thirdPersonCFrame(dt, velocity, speed)
	end

	local moveAlpha = math.clamp(speed / maxSpeed, 0, 1)
	local baseFov = firstPerson and FP_FOV or NORMAL_FOV
	local moveFov = firstPerson and FP_MOVING_FOV or MOVING_FOV
	local targetFov = baseFov + (moveFov - baseFov) * moveAlpha
	Camera.FieldOfView += (targetFov - Camera.FieldOfView) * alphaFor(FOV_SMOOTHNESS, dt)

	Camera.CFrame = cf
	Camera.Focus = CFrame.new(cf.Position + cf.LookVector * (firstPerson and 0.5 or math.max(currentDistance, 2)))
end

RunService:BindToRenderStep("HL_RealisticCamera", Enum.RenderPriority.Camera.Value, update)
env.__HLCamStop = function()
	pcall(function() RunService:UnbindFromRenderStep("HL_RealisticCamera") end)
	for _, c in ipairs(conns) do c:Disconnect() end
	Camera.CameraType = Enum.CameraType.Custom
	UserInputService.MouseBehavior = Enum.MouseBehavior.Default
end
return function(power) landVel -= power * 0.35 end
end

local function StartGarrysMod()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")

local player = Players.LocalPlayer
local HL_ENV = (getgenv and getgenv()) or _G
local char = HL_ENV.__HLChar
HL_ENV.__HLRagdoll = false
HL_ENV.__HLEmoteJoints = nil
local cf, angles = CFrame.new, CFrame.fromEulerAnglesXYZ
local sin, rad, clamp = math.sin, math.rad, math.clamp
local clock = os.clock

local CFG, POSES = {}, {}

local humanoid = char:FindFirstChildOfClass("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")

CFG.DANCE_LEG = "LowerLeg"
CFG.WALK_SPEED = 11.2
CFG.RUN_SPEED = 22.4
CFG.CROUCH_SPEED = 5.6
CFG.FOOT = {
	ENABLED = true,
	DYNAMIC_WALK = true,
	PLANT_BLEND = 0.6,
	PLANT_MAX = 14,
	LOCK_BREAK = 1.6,
	SIDE_STRIDE = 0.7,
	TURN_SMOOTH = 10,
	STEP_DISTANCE = 0.6,
	STEP_TIME = 0.22,
	STEP_HEIGHT = 0.3,
	MAX_DROP = 0.8,
}
local crouching = false
local running = false

local function currentWalkSpeed()
	if crouching then return CFG.CROUCH_SPEED end
	return running and CFG.RUN_SPEED or CFG.WALK_SPEED
end
CFG.EQUIP_FRAME_TIME = 0.3
CFG.ATTACK_F1 = 0.2
CFG.ATTACK_F2 = 0.25
CFG.ATTACK_ROOT_DELTA = {
	{0, 0, 0, -8.3988, 3.54591, -45.351},
	{0, 0, 0, 29.0299, 18.3173, 26.928},
}

CFG.TORSO_MAX_YAW, CFG.TORSO_MAX_PITCH = rad(70), rad(60)
CFG.ARM_TOTAL_YAW, CFG.ARM_TOTAL_PITCH = rad(150), rad(80)
CFG.HEAD_MAX_YAW, CFG.HEAD_MAX_PITCH = rad(100), rad(70)

CFG.BULLET_MESH_ID = "4307568890"
CFG.WALL_MESH_ID = "17395069675"
CFG.BLOCK_MESH_ID = "113235236162306"
CFG.SNIPER_MESH_ID = "98480337650701"
CFG.THOMPSON_MESH_ID = "107735790725877"
CFG.DEAGLE_MESH_ID = "75216281017313"
CFG.AK47_MESH_ID = "76062552940040"
CFG.POPCORN_MESH_ID = "94085590187444"
CFG.UI_GREEN = Color3.fromRGB(124, 207, 0)
CFG.UI_DARK = Color3.fromRGB(14, 18, 10)
CFG.UI_ICONS = {fire = "", aim = "", run = "", crouch = "", ragdoll = ""}
CFG.TOOLS = {"none", "firsts", "crowbar", "gravity", "toolgun", "sniper", "thompson", "deagle", "ak47", "popcorn"}
CFG.TOOL_NAMES = {firsts = "Punhos", none = "Mãos", crowbar = "Crowbar", gravity = "Gravity Gun", toolgun = "Toolgun", sniper = "Sniper",
	thompson = "Thompson", deagle = "Desert Eagle", ak47 = "AK-47", popcorn = "Popcorn"}
CFG.AVATAR_ACC = {Acc_537427153_1829135167 = true}
CFG.POPCORN_KEY = "Acc_" .. CFG.POPCORN_MESH_ID
CFG.GRAVITY_MESH_ID = "79663688023839"
CFG.GRAVITY_COLOR = Color3.fromRGB(70, 160, 255)
CFG.EAT_FRAME_TIME = 0.15

CFG.INVISIBLE_VALUE = 1
local function callRequestInvisible(value, excludedMeshIds, limbTransparency)
	task.spawn(function()
		local env = (getgenv and getgenv()) or _G
		local request = env.RequestInvisible or _G.RequestInvisible or shared.RequestInvisible
		if type(request) == "function" then
			pcall(request, value, excludedMeshIds, limbTransparency)
		end
	end)
end

if humanoid then
	humanoid.RequiresNeck = false
	humanoid.WalkSpeed = CFG.WALK_SPEED
	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, t in ipairs(animator:GetPlayingAnimationTracks()) do t:Stop(0) end
		animator:Destroy()
	end
	for _, t in ipairs(humanoid:GetPlayingAnimationTracks()) do t:Stop(0) end
end
local animate = char:FindFirstChild("Animate")
if animate then animate:Destroy() end

CFG.PHYS = {
	{ Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
}

POSES.idleNormal = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.999662, 0.182772, -0.0263728, -64.8063, -86.4582, -71.7203}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 0.5, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.999662, 0.182772, -0.0263728, -64.8063, 86.4582, 71.7203}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 0.5, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -86.3811, 0.631739, -179.888}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 0.5, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -98.3455, 0.771922, 175.48}, Amp={0, 0.1, 0, 5, 0, 0}, Speed={1, 0.5, 1, 0.5, 1, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Acc_537427153_1829135167"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={8.65839e-09, 0, 0.209728, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}},
}

POSES.runNormal = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.999662, 0.182772, -0.0263728, 0, -90, 0}, Amp={0, 0, 1, -120, 10, 0}, Speed={1, 1, 11.2, 11.2, 11.2, 11.2}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.999662, 0.182772, -0.0263728, 0, 90, 0}, Amp={0, 0, -1, 120, 10, 0}, Speed={1, 1, 11.2, 11.2, 11.2, 11.2}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -72.8408, 1.43009, 179.946}, Amp={0, 0, 0, -20, 0, -30}, Speed={1, 1, 1, 22.4, 1, 11.2}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-0.959547, -1.0186, 0.166634, -24.0301, -90, 0}, Amp={0, 0.7, -1.5, 100, 0, 0}, Speed={1, 11.2, 11.2, 11.2, 11.2, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 0, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={0.959547, -1.0186, 0.166634, -28.8193, 90, 0}, Amp={0, -0.7, 1.5, -100, 0, 0}, Speed={1, 11.2, 11.2, 11.2, 11.2, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 0, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -114.345, 0.771922, 175.48}, Amp={0, 0.4, 0.2, 20, 0, 30}, Speed={1, 22.4, 22.4, 22.4, 11.2, 11.2}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 4, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["Acc_537427153_1829135167"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={8.65839e-09, 0, 0.209728, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}},
}

POSES.walkNormal = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.999662, 0.182772, -0.0263728, 0, -90, 0}, Amp={0, 0, 0.5, -30, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 0}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.999662, 0.182772, -0.0263728, 0, 90, 0}, Amp={0, 0, -0.5, 30, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 0}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -72.8408, 1.43009, 179.946}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 11.2, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-0.959547, -1.0186, 0.166634, -24.0301, -90, 0}, Amp={0, 0.5, -1, 38, 0, 0}, Speed={1, 5.6, 5.6, 5.6, 5.6, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 0, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={0.959547, -1.0186, 0.166634, -28.8193, 90, 0}, Amp={0, -0.5, 1, -38, 0, 0}, Speed={1, 5.6, 5.6, 5.6, 5.6, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 0, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -114.345, 0.771922, 175.48}, Amp={0, 0.2, 0.1, 8, 0, 0}, Speed={1, 11.2, 11.2, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 4, 0, 1, 0, 0}, Phys=CFG.PHYS[1]},
	["Acc_537427153_1829135167"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={8.65839e-09, 0, 0.209728, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}},
}

POSES.crowbarIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.00012, 0.272226, -0.0572843, 122.643, -55.5575, 24.02}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.999897, -0.24146, -0.0478636, 73.6618, 70.2568, 3.71104}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -96.1932, 1.48827, 177.654}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={0.618874, -0.374983, 0.265646, 64.1323, 15.8922, -88.6464}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.crowbarWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.00012, 0.272226, -0.0572843, 122.643, -55.5575, 24.02}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.999897, -0.24146, -0.0478636, 73.6618, 70.2568, 3.71104}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -13.6587, -79.7817, -1.13918}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -2.55709, 80.5308, -10.1973}, Amp={0, -0.5, 0.5, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={0.618874, -0.374983, 0.265646, 64.1323, 15.8922, -88.6464}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.crowbarAttack1 = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.26041, 0.0510869, -0.092846, 140.351, -19.1129, 68.2525}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.26828, 0.042338, 0.192537, -5.91005, 42.8135, 116.782}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -96.1932, 1.48827, 177.654}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -81.5073, -3.54591, 134.649}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={0.491929, -0.459005, -1.81235, 113.27, -39.7135, 156.922}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.crowbarAttack2 = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.26041, 0.0510869, -0.092846, 140.351, -19.1129, 68.2525}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.985216, 0.344493, -0.24573, 148.479, 73.9958, -94.3383}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -96.1932, 1.48827, 177.654}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -118.936, -18.3173, -153.072}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={1.29558, 0.127785, -1.40433, 130.125, 6.51538, 165.018}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.getCrowbar1 = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, 0.363318, 0.000224039, -90.0939, -86.896, -90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.00142, 0.0373992, 0.678649, -64.3842, 65.2961, -112.056}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -72.9298, -1.75497, 152.595}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.getCrowbar2 = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, 0.363318, 0.000224039, -90.0939, -86.896, -90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.00142, 0.0373992, 0.678649, -64.3842, 65.2961, -112.056}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -72.9298, -1.75497, 152.595}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={-0.833294, 0.121376, -1.43609, -69.079, -67.7859, -35.0362}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.gravityHold = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.30445, -0.310801, 0.513839, 50.3353, -12.7599, 17.2933}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.580107, 0.278771, -0.119423, 90.7684, 80.8139, -7.74637}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={-2.52526, -0.624056, -0.925444, -174.957, -11.8235, 40.1103}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.toolgunIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, 0.363318, 0.000224039, -90.0939, -84.8643, -90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -96.3434, -4.20195, -178.51}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.15597, -0.249702, -0.94722, 158.199, -7.08398, 179.988}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.toolgunAim = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, 0.362615, -0.428564, -0.289475, -69.7508, -89.524}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.4502, -6.14307, -157.743}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9085, -0.0211303, 166.994}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.31009, -0.483716, -0.150348, 109.242, -7.44781, 172.716}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.toolgunWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.974998, 0.259291, -0.0536887, 0.0580007, -67.6086, -0.686883}, Amp={0, 0, 0.5, -38, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.974998, 0.259291, -0.0536887, 0.0580007, 67.6086, 0.686883}, Amp={0, 0, -0.5, 38, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -13.6587, -79.7817, -1.13918}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -2.55709, 80.5308, -10.1973}, Amp={0, -0.5, 0.5, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58083, -0.389886, -1.11035, 118.003, -2.94786, -164.835}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.toolgunAimWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.974944, 0.399011, -0.477774, -64.747, -86.4628, -170.199}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.974998, 0.259291, -0.0536887, 0.0580007, 67.6086, 0.686883}, Amp={0, 0, -0.5, 38, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -13.6587, -79.7817, -1.13918}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -2.55709, 80.5308, -10.1973}, Amp={0, -0.5, 0.5, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.37983, -0.219398, -0.548807, 107.307, -3.61089, -177.734}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.getToolgun1 = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, 0.363318, 0.000224039, 89.9061, -78.3438, 89.9061}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -122.27, -1.25038, -163.1}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.15597, -0.249702, -0.94722, 158.199, -7.08398, 179.988}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.sniperIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-0.910398, -2.297, 0.637159, -7.34732, 52.2582, 111.391}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.57604, 0.153964, 0.177094, 137.122, 25.1119, -79.1055}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 0, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_98480337650701"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={1.98825, 1.08014, 1.63104, 41.9836, 3.39424, -65.6124}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.sniperAim = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.2955, -1.4979, 0.711167, 19.4114, 32.5765, 29.7374}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.884763, 0.154517, 0.440531, 100.687, 62.2978, -3.168}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 0, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_98480337650701"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={2.19078, 0.428093, 1.63591, 62.2097, 10.2696, -72.5894}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.sniperWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-0.910398, -2.297, 0.637159, -7.34732, 52.2582, 111.391}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.57604, 0.153964, 0.177094, 137.122, 25.1119, -79.1055}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -75.0142, 0.0383534, 179.994}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_98480337650701"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={2.19078, 0.428093, 1.63591, 62.2097, 10.2696, -72.5894}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.sniperAimWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.2955, -1.4979, 0.711167, 19.4114, 32.5765, 29.7374}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.884763, 0.154517, 0.440531, 100.687, 62.2978, -3.168}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -75.0142, 0.0383534, 179.994}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_98480337650701"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={2.19078, 0.428093, 1.63591, 62.2097, 10.2696, -72.5894}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.thompsonIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.61877, -1.67059, 0.483231, 50.0523, 40.6512, 50.9091}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, 145.058, 35.9276, -94.5942}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 0, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_107735790725877"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={0.450405, 0.226282, 1.5445, 45.2078, 19.7899, -71.041}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.thompsonAim = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.2955, -1.4979, 0.711167, 19.4114, 32.5765, 29.7374}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.884763, 0.154517, 0.440531, 100.687, 62.2978, -3.168}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 0, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_107735790725877"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={1.45882, 0.652041, 1.59883, 48.6447, 9.03991, -77.8187}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.thompsonWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.61877, -1.67059, 0.483231, 50.0523, 40.6512, 50.9091}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, 145.058, 35.9276, -94.5942}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_107735790725877"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={0.450405, 0.226282, 1.5445, 45.2078, 19.7899, -71.041}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.thompsonAimWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-1.40407, -0.453443, 0.526866, 48.0932, 15.1583, 20.4872}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.764447, 0.363622, 0.185484, 94.0409, 66.1301, -11.0333}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_107735790725877"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={0.450405, 0.226282, 1.5445, 45.2078, 19.7899, -71.041}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.deagleIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, 0.363318, 0.000224039, -90.0939, -86.896, -90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_75216281017313"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.38925, -0.825551, -0.865571, 105.897, -1.17951, -179.428}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.deagleAim = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.373024, 0.272623, -0.742687, 121.277, -59.2275, 18.4284}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Left Arm", Part1="", Base={1, 0.363318, 0.000224039, 28.6283, 26.8942, -34.5867}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_75216281017313"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.34322, -0.193175, -0.552416, 78.9836, -29.8851, -167.314}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.deagleWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.974998, 0.259291, -0.0536887, 0.0580007, -67.6086, -0.686883}, Amp={0, 0, 0.5, -38, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.974998, 0.259291, -0.0536887, 0.0580007, 67.6086, 0.686883}, Amp={0, 0, -0.5, 38, 30, 0}, Speed={1, 1, 5.6, 5.6, 5.6, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_75216281017313"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.38925, -0.825551, -0.865571, 105.897, -1.17951, -179.428}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.deagleAimWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.373024, 0.272623, -0.742687, 121.277, -59.2275, 18.4284}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Left Arm", Part1="", Base={1, 0.363318, 0.000224039, 28.6283, 26.8942, -34.5867}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_75216281017313"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.34322, -0.193175, -0.552416, 78.9836, -29.8851, -167.314}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.ak47Idle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.273353, 0.365259, 143.298, -61.1482, 53.0822}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.41003, 0.126209, 0.000612726, 144.158, 15.6219, -82.3042}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_76062552940040"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={-1.32435, 0.640255, 0.778414, 87.6126, -41.147, 0.627104}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.ak47Aim = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-0.806336, -0.867939, 0.61356, 59.6942, -3.98467, 39.9561}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.06211, -0.00682137, 0.0167418, 135.517, 46.7441, -46.9447}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -94.3878, 6.50119e-07, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_76062552940040"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={-1.19265, 0.482977, 0.906648, 73.1255, -33.1921, -20.4729}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.ak47Walk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.273353, 0.365259, 143.298, -61.1482, 53.0822}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.41003, 0.126209, 0.000612726, 144.158, 15.6219, -82.3042}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_76062552940040"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={-1.32435, 0.640255, 0.778414, 87.6126, -41.147, 0.627104}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.ak47AimWalk = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="Right Arm", Part1="", Base={-0.806336, -0.867939, 0.61356, 59.6942, -3.98467, 39.9561}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.06211, -0.00682137, 0.0167418, 135.517, 46.7441, -46.9447}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -82.7548, 0.03851, -179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1.00038, -0.93514, -0.290616, -31.1011, -79.7706, -1.28867}, Amp={0, 0.5, -0.3, 38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.00038, -0.93514, -0.290616, -31.1011, 79.7706, 1.28867}, Amp={0, -0.5, 0.3, -38, 0, 0}, Speed={5.6, 5.6, 5.6, 5.6, 5.6, 5.6}, Offset={0, 1, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -105.754, -0.0459673, 179.992}, Amp={0, 0.1, 0, -3, 0, 0}, Speed={1, 11.2, 1, 11.2, 1, 1}, Offset={0, 1, 0, 0, 0, 0}},
	["Acc_76062552940040"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Right Arm", Base={-1.19265, 0.482977, 0.906648, 73.1255, -33.1921, -20.4729}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

POSES.crouchIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1.43754, 0.315847, -0.456739, 127.014, -10.7772, 86.909}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 0.5, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.98803, -0.108632, -0.134149, -74.118, 78.7573, 82.6719}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 0.5, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -85.8744, -2.72555, -166.21}, Amp={0, 0, 0, -5, 0, 0}, Speed={1, 1, 1, 0.5, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, -0.351578, -21.313, -75.196, -10.6979}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1.193, -1, 0.17322, -5.17727, 59.079, -2.50098}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, -0.697266, 0, -105.398, 5.69528, 158.289}, Amp={0, 0.1, 0, 5, 0, 0}, Speed={1, 0.5, 1, 0.5, 1, 1}, Offset={0, 1, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}, Phys=CFG.PHYS[1]},
	["Acc_537427153_1829135167"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={8.65839e-09, 0, 0.209728, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}, Wave={0, 0, 0, 0, 0, 0}},
}

POSES.crouchWalk = {
	["Left Shoulder"] = {
		Property = "C0", FrameStep = 0.0166667,
		Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "",
		Base = {-1.5346, 0.494759, -0.469166, 152.005, -28.4625, 57.4681},
		Amp = {-0, 0, 0, -5, -0, -0},
		Speed = {1, 1, 1, 0.5, 1, 1},
		Offset = {0, 0, 0, 0, 0, 0},
		Wave = {0, 0, 0, 0, 0, 0},
		Phys = { Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
	},
	["Right Shoulder"] = {
		Property = "C0", FrameStep = 0.0166667,
		Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "",
		Base = {0.999662, 0.182772, -0.0263728, -45.759, 87.3118, 64.4023},
		Amp = {0, 0, 0, -5, 0, 0},
		Speed = {1, 1, 1, 0.5, 1, 1},
		Offset = {0, 0, 0, 0, 0, 0},
		Wave = {0, 0, 0, 0, 0, 0},
		Phys = { Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
	},
	["Neck"] = {
		Property = "C0", FrameStep = 0.0166667,
		Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "",
		Base = {0, 1, 0, -90, 0, -180},
		Amp = {0, 0, 0, 0, 0, 0},
		Speed = {1, 1, 1, 1, 1, 1},
		Offset = {0, 0, 0, 0, 0, 0},
		Wave = {0, 0, 0, 0, 0, 0},
		Phys = { Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
	},
	["Left Hip"] = {
		Property = "C0", FrameStep = 0.0166667,
		Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "",
		Base = {-0.799244, -1.19813, -0.702307, -161.799, -84.9323, -147.991},
		Amp = {0, 0.3, -0.7, 20, 0, 0},
		Speed = {1, 2.8, 2.8, 2.8, 1, 1},
		Offset = {0, 1, 0, 0, 0, 0},
		Wave = {0, 0, 0, 0, 0, 0},
		Phys = { Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
	},
	["Right Hip"] = {
		Property = "C0", FrameStep = 0.0166667,
		Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "",
		Base = {1.10068, -1.33679, -0.274698, -15.0318, 73.377, -20.9459},
		Amp = {0, -0.3, 0.5, -25, 0, 0},
		Speed = {1, 2.8, 2.8, 2.8, 1, 1},
		Offset = {0, 1, 0, 0, 0, 0},
		Wave = {0, 0, 0, 0, 0, 0},
		Phys = { Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
	},
	["RootJoint"] = {
		Property = "C0", FrameStep = 0.0166667,
		Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "",
		Base = {0, -0.957031, 0.0234203, -113.158, 13.5957, 148.226},
		Amp = {0, 0.1, 0, 5, 0, 0},
		Speed = {1, 5.6, 1, 5.6, 1, 1},
		Offset = {0, 1, 0, 0, 0, 0},
		Wave = {0, 0, 0, 0, 0, 0},
		Phys = { Spring = true, K = 90, D = 9, Limit = 70, Sec = false, Amount = 1, Freq = 5, Damp = 0.22, Gravity = 0, SecLimit = 40, Dyn = false, Mass = 1, Stiff = 60, DDamp = 6, DGravity = 0.3, Inertia = 1, Drag = 0, Wind = 0, LimX = 60, LimY = 60, LimZ = 60, Bounce = 0.2 },
	},
}
for key, data in pairs(POSES.crouchIdle) do
	if POSES.crouchWalk[key] == nil then POSES.crouchWalk[key] = data end
end

POSES.popcornIdle = {
	["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -169.987, -53.3288, 73.1622}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Neck"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 1, 0, -101.209, -0.771427, -169.67}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Left Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={-1, -1, 0, -44.4915, -83.507, -40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Right Hip"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=true, Part0="", Part1="", Base={1, -1, 0, -44.4915, 83.507, 40.792}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["RootJoint"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0, 0, 0, -89.9061, 2.53205e-10, -180}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}

local popcornEatFrames = {
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -169.987, -53.3288, 73.1622}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -143.639, -56.784, 93.0431}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -176.033, -40.1106, 75.6267}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -156.634, -40.1878, 84.6597}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -90.0939, 86.896, 90.0939}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, 174.358, 58.6041, -160.055}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -173.181, 48.779, -139.688}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -167.529, 40.8263, -123.198}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -166.873, 44.9829, -85.2592}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, -170.736, 22.2507, -84.8506}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
	{
		["Left Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-1, -0.292362, -0.247473, -135.381, -41.7855, 102.34}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Right Shoulder"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1, 0.363318, 0.000224039, 145.186, -25.1222, -48.323}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
		["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	},
}

POSES.HOLSTERED = {
	["Acc_16294329182"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.241787, -0.0223312, -0.0417404, 0, -90, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_79663688023839"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.0496674, -0.170001, -0.49982, 0, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_99285878614236"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.31212, 0.278554, 0.37977, -21.6128, 0, 0}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_98480337650701"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={0.725469, 0.271245, -0.113769, 1.00391, -2.37878, 38.8559}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_107735790725877"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.151945, -0.0609904, 0.174084, 179.806, -0.306414, 179.999}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_94085590187444"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="Left Arm", Base={-1.58513, 1.35713, 2.54163, -114.456, 4.14403, 176.659}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_75216281017313"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={1.00117, 0.209221, 0.242737, -36.2146, -0.141045, -1.4147}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
	["Acc_76062552940040"] = {Property="C0", FrameStep=0.0166667, Remap=false, Disconnect=false, Unparent=false, Part0="", Part1="", Base={-0.657025, -0.747445, 0.0695888, 11.4275, 84.4265, 6.07549}, Amp={0, 0, 0, 0, 0, 0}, Speed={1, 1, 1, 1, 1, 1}, Offset={0, 0, 0, 0, 0, 0}},
}
for key, data in pairs(POSES.HOLSTERED) do
	if not POSES.idleNormal[key] then POSES.idleNormal[key] = data end
end

for _, pose in ipairs({
	POSES.walkNormal, POSES.runNormal, POSES.crowbarIdle, POSES.crowbarWalk, POSES.crowbarAttack1, POSES.crowbarAttack2, POSES.getCrowbar1, POSES.getCrowbar2, POSES.toolgunIdle, POSES.toolgunAim, POSES.toolgunWalk, POSES.toolgunAimWalk, POSES.getToolgun1, POSES.sniperIdle, POSES.sniperAim, POSES.sniperWalk, POSES.sniperAimWalk, POSES.thompsonIdle, POSES.thompsonAim, POSES.thompsonWalk, POSES.thompsonAimWalk,
	POSES.deagleIdle, POSES.deagleAim, POSES.deagleWalk, POSES.deagleAimWalk, POSES.ak47Idle, POSES.ak47Aim, POSES.ak47Walk, POSES.ak47AimWalk,
	POSES.crouchIdle, POSES.crouchWalk, POSES.popcornIdle,
}) do
	for key, data in pairs(POSES.idleNormal) do
		if pose[key] == nil then pose[key] = data end
	end
end

POSES.firstsIdle = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 0, 0, -98.3455, 0.771922, 175.48}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.10122, -0.182074, -0.680881, 164.679, 27.9227, -46.8878}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.11356, -0.239258, -0.512379, 164.679, -27.9227, 46.8878}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.punch1 = {
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.11356, -0.239258, -0.512379, 164.679, -27.9227, 46.8878}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.49846, -0.908344, -0.0245634, 164.679, 27.9227, -46.8878}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 0, 0, -110.521, 2.129, 150.986}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.punch2 = {
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.11356, -0.239258, -0.512379, 164.679, -27.9227, 46.8878}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.907825, 0.541191, -1.01695, 108.848, 48.8567, 1.23037}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 0, 0, -101.228, -15.5489, -159.641}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.punch3 = {
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.49846, -0.908344, -0.0245634, 164.679, -27.9227, 46.8878}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.11356, -0.239258, -0.512379, 164.679, 27.9227, -46.8878}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0, 0, 0, -110.521, -2.129, -150.986}, Amp = {-0, 0, 0, 0, -0, -0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.punch4 = {
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0.907825, 0.541191, -1.01695, 108.848, -48.8567, -1.23037}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.11356, -0.239258, -0.512379, 164.679, 27.9227, -46.8878}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0, 0, 0, -101.228, 15.5489, 159.641}, Amp = {-0, 0, 0, 0, -0, -0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.defend = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 0, 0, -111.454, 0.095912, 174.79}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1.07745, 0.375624, -41.1074, 79.8039, 14.5085}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -11.3452, -74.5359, -13.0535}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.372122, 0.552477, -1.40936, -31.5031, 47.8253, -149.092}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0.372122, 0.552477, -1.40936, -31.5031, -47.8253, 149.092}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.swing1 = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, -0.308105, 0.517344, -78.6309, 1.86607, -156.061}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0, 1, 0, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.22128, -0.0703279, -0.505517, 97.5678, 25.2804, -28.3964}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.36153, 1.28429, 0.190589, 27.3284, 26.8871, -135.013}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -90, 0, -180}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
	["Acc_16294329182"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "Left Arm", Base = {0.246379, -2.31013, -1.57427, -177.753, -4.86784, 50.6169}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
}
POSES.swing2 = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, -0.308105, 0.517344, -78.6309, 1.86607, -156.061}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0, 1, 0, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.22128, -0.0703279, -0.505517, 97.5678, 25.2804, -28.3964}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.36153, 1.28429, 0.190589, 5.36093, 12.7445, -107.253}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -90, 0, -180}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
	["Acc_16294329182"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "Left Arm", Base = {0.246379, -2.31013, -1.57427, -177.753, -4.86784, 50.6169}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
}
POSES.swing3 = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, -0.308105, 0.0185471, -112.586, -9.27951, 166.43}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0, 1, 0, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1.1115, -1, 0.136364, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.910116, 0.0016858, -0.0318678, -7.31577, 65.7546, 16.0054}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.32959, 0.213688, -0.25837, 160.029, -47.4728, 98.2502}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -90, 0, -180}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
	["Acc_16294329182"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "Left Arm", Base = {-1.59786, -0.221567, -1.35475, 88.6947, -21.1404, 178.447}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
}
POSES.heavy1 = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, -0.150879, 0.275888, -75.2619, 0.771922, 175.48}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0, 1, 0, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, 0.044054, -21.313, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.421928, 1.20312, 0.648589, -21.1259, 38.636, -126.676}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0.421928, 1.20312, 0.648589, -21.1259, -38.636, 126.676}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -86.3811, 0.631739, -179.888}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Acc_16294329182"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "Left Arm", Base = {-0.656599, 0.424108, -2.19624, 164.478, 23.9134, -148.123}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
}
POSES.heavy2 = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, -0.437866, -0.465689, -137.34, 5.90457, 164.716}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0, 1, 0, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, -1, -0.0958023, -59.2999, 81.5819, 38.8253}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, -1, -0.468485, -12.6751, -73.9891, -12.5481}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.911601, 0.175062, -1.0445, 128.447, 17.8142, -74.773}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0.543788, 0.183612, -0.729796, -144.426, -73.0946, 140.378}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -90, 0, -180}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
	["Acc_16294329182"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "Left Arm", Base = {-1.0296, -0.979611, -1.57787, 101.231, -3.11578, -168.288}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0},},
}
POSES.jump = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 0.825073, 0.397917, -76.085, 0.771922, 175.48}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.999662, 0.182772, -0.0263728, -49.6874, 28.7418, 58.2776}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -73.4902, 1.66329, -179.894}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, 0.933228, -0.862144, -36.5849, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0.999662, 0.182772, -0.0263728, -49.6874, -28.7418, -58.2776}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, 0.284302, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.fall = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 0.971924, 0, -98.3455, 0.771922, 175.48}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0.999662, 0.182772, -0.0263728, -31.7156, 58.8859, 116.293}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -115.503, -1.52959, 179.298}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-1, 0.933228, -0.862144, -36.5849, -75.196, -10.6979}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-0.999662, 0.182772, -0.0263728, -31.7156, -58.8859, -116.293}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1, 0.284302, -0.0958023, -17.3311, 81.0451, 10.1867}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
POSES.land = {
	["RootJoint"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, -1.12921, 0.16185, -123.225, 0.771922, 175.48}, Amp = {0, 0.1, 0, 5, 0, 0}, Speed = {1, 0.5, 1, 0.5, 1, 1}, Offset = {0, 1, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {1.5907, 0.382979, -0.251394, -179.014, 34.3704, -96.2869}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Neck"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {0, 1, 0, -83.0188, -2.64569, -176.757}, Amp = {0, 0, 0, -5, 0, 0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {-0.916293, -1.18843, -0.0680908, -30.2402, -77.9115, -26.7141}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Left Shoulder"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = false, Part0 = "", Part1 = "", Base = {-1.5907, 0.382979, -0.251394, -179.014, -34.3704, 96.2869}, Amp = {-0, 0, 0, -5, -0, -0}, Speed = {1, 1, 1, 0.5, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
	["Right Hip"] = {Property = "C0", FrameStep = 0.0166667, Remap = false, Disconnect = false, Unparent = true, Part0 = "", Part1 = "", Base = {1.00818, -1.29129, -0.27254, -5.57664, 76.7991, 1.03172}, Amp = {0, 0, 0, 0, 0, 0}, Speed = {1, 1, 1, 1, 1, 1}, Offset = {0, 0, 0, 0, 0, 0}, Wave = {0, 0, 0, 0, 0, 0}, Phys = CFG.PHYS[1],},
}
for _, n in ipairs({"firstsIdle", "punch1", "punch2", "punch3", "punch4", "defend", "swing1", "swing2", "swing3", "heavy1", "heavy2", "jump", "fall", "land"}) do
	for key, data in pairs(POSES.idleNormal) do
		if POSES[n][key] == nil then POSES[n][key] = data end
	end
end

CFG.FRAME_TIME = 0.08
CFG.ATTACKS = {
	crowbar = {frames = {"crowbarAttack1", "crowbarAttack2"}, speed = 1.2, times = {CFG.ATTACK_F1, CFG.ATTACK_F2}},
	punch = {frames = {"punch1", "punch2", "punch3", "punch4"}, speed = 1, frameTime = 0.15},
	heavy = {speed = 1},
}

local function isArmKey(key)
	return key == "Left Shoulder" or key == "Right Shoulder" or key:sub(1, 4) == "Acc_"
end

local function mergeArms(body, arms)
	local merged = {}
	for key, data in pairs(body) do
		if isArmKey(key) then
			merged[key] = arms[key] or data
		else
			merged[key] = data
		end
	end
	for key, data in pairs(arms) do
		if merged[key] == nil then merged[key] = data end
	end
	return merged
end

do
	local function rebody(names, body)
		for _, name in ipairs(names) do
			local pose = POSES[name]
			for key, data in pairs(body) do
				if not isArmKey(key) then pose[key] = data end
			end
		end
	end
	rebody({"crowbarIdle", "crowbarAttack1", "crowbarAttack2", "getCrowbar1", "getCrowbar2", "toolgunIdle", "toolgunAim", "getToolgun1",
		"sniperIdle", "sniperAim", "thompsonIdle", "thompsonAim", "deagleIdle", "deagleAim", "ak47Idle", "ak47Aim", "popcornIdle"}, POSES.idleNormal)
	rebody({"crowbarWalk", "toolgunWalk", "toolgunAimWalk", "sniperWalk", "sniperAimWalk", "thompsonWalk", "thompsonAimWalk",
		"deagleWalk", "deagleAimWalk", "ak47Walk", "ak47AimWalk"}, POSES.walkNormal)

	local aimRoot = {}
	for k, v in pairs(POSES.idleNormal.RootJoint) do aimRoot[k] = v end
	local b = POSES.idleNormal.RootJoint.Base
	local c = cf(b[1], b[2], b[3]) * angles(rad(b[4]), rad(b[5]), rad(b[6])) * angles(0, 0, rad(-13.006))
	local rx, ry, rz = c:ToEulerAnglesXYZ()
	aimRoot.Base = {c.X, c.Y, c.Z, math.deg(rx), math.deg(ry), math.deg(rz)}
	POSES.toolgunAim.RootJoint = aimRoot
end

local popcornWalk = mergeArms(POSES.walkNormal, POSES.popcornIdle)
CFG.GUN_SWAY = 1
CFG.RUN_VARIANT = {}
do
	local function overlay(move, idle, rest)
		local result = mergeArms(move, idle)
		for _, key in ipairs({"Left Shoulder", "Right Shoulder"}) do
			if idle[key] and move[key] then
				local data = {}
				for k, v in pairs(idle[key]) do data[k] = v end
				data.Sway = move[key]
				data.SwayRest = rest and rest[key] or nil
				data.Phys = move[key].Phys or data.Phys
				result[key] = data
			end
		end
		return result
	end
	CFG.overlay = overlay
	for _, name in ipairs({"toolgun", "deagle"}) do
		local idle = POSES[name .. "Idle"]
		POSES[name .. "Walk"] = overlay(POSES.walkNormal, idle)
		CFG.RUN_VARIANT[POSES[name .. "Walk"]] = overlay(POSES.runNormal, idle)
	end
end

POSES.gravityIdle = mergeArms(POSES.idleNormal, POSES.gravityHold)
POSES.gravityWalk = mergeArms(POSES.walkNormal, POSES.gravityHold)

CFG.WALK_POSES = {
	[POSES.walkNormal] = true, [POSES.crowbarWalk] = true, [POSES.gravityWalk] = true, [POSES.toolgunWalk] = true,
	[POSES.sniperWalk] = true, [POSES.thompsonWalk] = true, [POSES.deagleWalk] = true, [POSES.ak47Walk] = true,
	[popcornWalk] = true,
}

CFG.NO_MESH = "NoMesh"

local function getMeshId(part)
	if not part or not part:IsA("BasePart") then return CFG.NO_MESH end
	if part:IsA("MeshPart") and part.MeshId ~= "" then
		return part.MeshId:match("%d+") or CFG.NO_MESH
	end
	for _, child in ipairs(part:GetChildren()) do
		if child:IsA("SpecialMesh") and child.MeshId ~= "" then
			return child.MeshId:match("%d+") or CFG.NO_MESH
		end
	end
	return CFG.NO_MESH
end

local function findAccessory(joint)
	local p0, p1 = joint.Part0, joint.Part1
	local accessory = (p1 and p1:FindFirstAncestorOfClass("Accessory"))
		or (p0 and p0:FindFirstAncestorOfClass("Accessory"))
	if accessory then return accessory end
	local parent = joint.Parent
	if parent then
		return parent:FindFirstAncestorOfClass("Accessory") or (parent:IsA("Accessory") and parent or nil)
	end
	return nil
end

local function getTextureId(part)
	if not part or not part:IsA("BasePart") then return nil end
	local raw = part:IsA("MeshPart") and part.TextureID or ""
	if raw == "" then
		for _, child in ipairs(part:GetChildren()) do
			if child:IsA("SpecialMesh") and child.TextureId ~= "" then
				raw = child.TextureId
				break
			elseif child:IsA("SurfaceAppearance") and child.ColorMap ~= "" then
				raw = child.ColorMap
				break
			end
		end
	end
	if raw == "" then return nil end
	return raw:match("%d+") or raw:gsub("[^%w]", ""):sub(-12)
end

local function accessoryBaseName(accessory)
	local handle = accessory:FindFirstChild("Handle")
	local meshId = getMeshId(handle)
	if meshId == CFG.NO_MESH then return "Acc_" .. accessory.Name end
	local textureId = getTextureId(handle)
	local withTexture = textureId and ("Acc_" .. meshId .. "_" .. textureId)
	if withTexture and POSES.idleNormal[withTexture] then return withTexture end
	return "Acc_" .. meshId
end

local accessoryKeys = {}
do
	local groups = {}
	for _, child in ipairs(char:GetChildren()) do
		if child:IsA("Accessory") then
			local base = accessoryBaseName(child)
			groups[base] = groups[base] or {}
			table.insert(groups[base], child)
		end
	end
	for base, list in pairs(groups) do
		for index, accessory in ipairs(list) do
			accessoryKeys[accessory] = (#list > 1) and (base .. "_" .. index) or base
		end
	end
end

local function resolveKey(joint, counts)
	local accessory = findAccessory(joint)
	local base = accessory and (accessoryKeys[accessory] or accessoryBaseName(accessory)) or joint.Name
	local count = (counts[base] or 0) + 1
	counts[base] = count
	return (count > 1) and (base .. " (" .. count .. ")") or base
end

local function resolvePath(root, path)
	if type(path) ~= "string" or path == "" then return nil end
	local current = root
	for segment in string.gmatch(path, "[^%.]+") do
		current = current:FindFirstChild(segment)
		if not current then return nil end
	end
	return current
end

local function getAccessoryHandle(parts)
	local p0, p1 = parts.Part0, parts.Part1
	if p0 and p0.Name == "Handle" and p0:FindFirstAncestorOfClass("Accessory") then return p0 end
	if p1 and p1.Name == "Handle" and p1:FindFirstAncestorOfClass("Accessory") then return p1 end
	local accessory = (p0 and p0:FindFirstAncestorOfClass("Accessory"))
		or (p1 and p1:FindFirstAncestorOfClass("Accessory"))
	return accessory and accessory:FindFirstChild("Handle") or nil
end

local restPose = {}
do
	local root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
	if root then
		restPose[root] = CFrame.identity
		local list = {}
		for _, d in ipairs(char:GetDescendants()) do
			if (d:IsA("Motor6D") or d:IsA("Weld") or d:IsA("ManualWeld")) and d.Part0 and d.Part1 then
				table.insert(list, { d.Part0, d.Part1, d.C0, d.C1 })
			end
		end
		local changed = true
		while changed do
			changed = false
			for _, j in ipairs(list) do
				local p0, p1, c0, c1 = j[1], j[2], j[3], j[4]
				if restPose[p0] and not restPose[p1] then
					restPose[p1] = restPose[p0] * c0 * c1:Inverse()
					changed = true
				elseif restPose[p1] and not restPose[p0] then
					restPose[p0] = restPose[p1] * c1 * c0:Inverse()
					changed = true
				end
			end
		end
	end
end

local function frameIn(orig, part, restFrame)
	if part == orig.Part0 then return orig.C0 end
	if part == orig.Part1 then return orig.C1 end
	if restPose[part] and restFrame then return restPose[part]:ToObjectSpace(restFrame) end
	return nil
end

local torsoPart = char:FindFirstChild("Torso")
local camera = workspace.CurrentCamera

local function isBodySpace(p)
	return p ~= nil and (p == hrp or p == torsoPart)
end

local function afterStructureChange(item, oldPart0)
	if not (isBodySpace(oldPart0) and isBodySpace(item.Inst.Part0)) then
		item.Smooth = item.Inst.C0
	end
end

local function restoreOriginal(item)
	local o = item.Original
	if not o then return end
	local inst = item.Inst
	if inst.Part0 == o.Part0 and inst.Part1 == o.Part1 then return end
	local oldPart0 = inst.Part0
	inst.Part0, inst.Part1, inst.C0, inst.C1 = o.Part0, o.Part1, o.C0, o.C1
	afterStructureChange(item, oldPart0)
end

local function applyStructure(item, data)
	local inst = item.Inst
	local orig = item.Original
	if not orig then return end

	local needsChange = (data.Part0 ~= "" or data.Part1 ~= "" or data.Unparent or data.Disconnect or data.Remap)
	if not needsChange then
		restoreOriginal(item)
		return
	end

	local root = char:FindFirstChild("HumanoidRootPart")
	local p0, p1, remap = orig.Part0, orig.Part1, data.Remap

	if data.Part0 ~= "" or data.Part1 ~= "" then
		if data.Part0 ~= "" then
			p0 = resolvePath(char, data.Part0)
			if not (p0 and p0:IsA("BasePart")) then return end
		end
		if data.Part1 ~= "" then
			p1 = resolvePath(char, data.Part1)
			if not (p1 and p1:IsA("BasePart")) then return end
		end
		remap = false
	elseif data.Unparent then
		local child = (orig.Part1 ~= root) and orig.Part1 or orig.Part0
		if not root or not child or child == root then return end
		p0, p1 = root, child
	elseif data.Disconnect then
		local handle = getAccessoryHandle(orig)
		if not (root and handle) then return end
		p0, p1 = root, handle
	end

	local restFrame = restPose[orig.Part0] and (restPose[orig.Part0] * orig.C0) or nil
	local c0, c1 = frameIn(orig, p0, restFrame), frameIn(orig, p1, restFrame)
	if not (c0 and c1) then return end
	if remap then p0, p1, c0, c1 = p1, p0, c1, c0 end

	if inst.Part0 == p0 and inst.Part1 == p1 then return end

	local oldPart0 = inst.Part0
	inst.Part0, inst.Part1, inst.C0, inst.C1 = p0, p1, c0, c1
	afterStructureChange(item, oldPart0)
end

local jointsList = {}
local itemsByKey = {}
do
	local counts = {}
	for _, inst in ipairs(char:GetDescendants()) do
		if (inst:IsA("Motor6D") or inst:IsA("Weld") or inst:IsA("ManualWeld")) and inst.Part0 and inst.Part1 then
			local key = resolveKey(inst, counts)
			if POSES.idleNormal[key] then
				local item = {
					Inst = inst,
					StateKey = key,
					LastUpdate = 0,
					Smooth = inst.C0,
					Original = {
						Part0 = inst.Part0,
						Part1 = inst.Part1,
						C0 = inst.C0,
						C1 = inst.C1,
					},
				}
				applyStructure(item, POSES.idleNormal[key])
				table.insert(jointsList, item)
				itemsByKey[key] = item
			end
		end
	end
end

local targetCFrame, applyPhysics
do
	local CUSTOM_WAVES = {}

	local TAU = math.pi * 2
	local function wave(kind, x, seed)
		if kind == nil or kind == 0 then return sin(x) end
		local p = (x / TAU) % 1
		if kind == 1 then
			return math.abs(((p + 0.75) % 1) * 4 - 2) - 1
		elseif kind == 2 then
			return sin(x) >= 0 and 1 or -1
		elseif kind == 3 then
			return ((p + 0.5) % 1) * 2 - 1
		elseif kind == 4 then
			return math.abs(sin(x * 0.5)) * 2 - 1
		elseif kind == 5 then
			return clamp(math.noise(x * 0.5, seed * 7.31, 0.5) * 2, -1, 1)
		elseif kind == 6 then
			local v = sin(x)
			return (v >= 0 and 1 or -1) * math.abs(v) ^ 0.35
		elseif kind == 7 then
			local u = math.abs(((p + 0.75) % 1) * 4 - 2) * 0.5
			return (u * u * (3 - 2 * u)) * 2 - 1
		elseif kind == 8 then
			return math.floor(sin(x) * 4 + 0.5) / 4
		end
		local custom = CUSTOM_WAVES[kind]
		if custom then return custom(x, seed) end
		return sin(x)
	end

	local NO_WAVES = { 0, 0, 0, 0, 0, 0 }

	function targetCFrame(d, t)
		if d.Lag then t = t - d.Lag end
		if d.Sway then
			local m = d.Sway
			local rb = (d.SwayRest or m).Base
			local rest = cf(rb[1], rb[2], rb[3]) * angles(rad(rb[4]), rad(rb[5]), rad(rb[6]))
			local now = targetCFrame(m, t)
			local base = cf(d.Base[1], d.Base[2], d.Base[3]) * angles(rad(d.Base[4]), rad(d.Base[5]), rad(d.Base[6]))
			local delta = CFrame.identity:Lerp(now.Rotation * rest.Rotation:Inverse(), CFG.GUN_SWAY)
			return CFrame.new(base.Position + (now.Position - rest.Position)) * delta * base.Rotation
		end
		local b, a, s, o, w = d.Base, d.Amp, d.Speed, d.Offset, d.Wave or NO_WAVES
		return cf(
			b[1] + wave(w[1], t * s[1] + o[1], 1) * a[1],
			b[2] + wave(w[2], t * s[2] + o[2], 2) * a[2],
			b[3] + wave(w[3], t * s[3] + o[3], 3) * a[3]
		) * angles(
			rad(b[4]) + wave(w[4], t * s[4] + o[4], 4) * rad(a[4]),
			rad(b[5]) + wave(w[5], t * s[5] + o[5], 5) * rad(a[5]),
			rad(b[6]) + wave(w[6], t * s[6] + o[6], 6) * rad(a[6])
		)
	end

	local TAU = math.pi * 2
	local GRAVITY = 196.2
	local WIND_DIR, WIND_GUST = 0, 0.6

	local function windSeed(name)
		local sum = 0
		for i = 1, #name do sum = sum + name:byte(i) * i end
		return (sum % 997) * 0.173
	end

	function applyPhysics(item, d, anim, now)
		local P = d.Phys
		local rot = anim.Rotation
		local st = item.Phys
		if not st or now - st.t > 0.5 then
			st = { t = now, R = rot, w = Vector3.zero, ang = Vector3.zero, vel = Vector3.zero, pv = Vector3.zero,
				dang = Vector3.zero, dvel = Vector3.zero, dpv = Vector3.zero }
			item.Phys = st
		end
		local dt = clamp(now - st.t, 0, 1 / 20)
		st.t = now
		local steps = math.max(1, math.ceil(dt * 120))
		local h = dt / steps
		local result = rot

		if P.Spring then
			if dt > 0 then
				for _ = 1, steps do
					local axis, angle = (st.R:Inverse() * rot):ToAxisAngle()
					st.w = st.w + (axis * angle * P.K - st.w * P.D) * h
					local m = st.w.Magnitude
					if m > 1e-6 then st.R = st.R * CFrame.fromAxisAngle(st.w / m, m * h) end
				end
				local axis, angle = (rot:Inverse() * st.R):ToAxisAngle()
				local limit = rad(math.max(P.Limit, 1))
				if angle > limit then
					st.R = rot * CFrame.fromAxisAngle(axis, limit)
					st.w = st.w * 0.5
				end
			end
			result = st.R
		end

		local final = cf(anim.Position) * result
		local inst = item.Inst
		if P.Sec and inst.Part0 and (inst.Part1 or inst.Part0) then
			local isC0 = d.Property == "C0"
			local p0 = inst.Part0.CFrame
			local frameRot, pivot
			if isC0 then
				frameRot = p0.Rotation * result
				pivot = p0:PointToWorldSpace(anim.Position)
			else
				local frame = p0 * inst.C0
				frameRot, pivot = frame.Rotation, frame.Position
			end
			local accel = Vector3.zero
			if st.pos and dt > 0 then
				local vel = (pivot - st.pos) / dt
				accel = (vel - st.pv) / dt
				st.pv = vel
			else
				st.pv = Vector3.zero
			end
			st.pos = pivot
			local am = accel.Magnitude
			if am > 800 then accel = accel * (800 / am) end

			local part = inst.Part1 or inst.Part0
			local bone = part.Position - pivot
			local len = bone.Magnitude
			bone = len > 0.05 and bone / len or frameRot.UpVector
			local force = -accel * P.Amount + Vector3.new(0, -GRAVITY, 0) * P.Gravity
			local wn = TAU * math.max(P.Freq, 0.1)
			local zeta = clamp(P.Damp, 0, 2)
			local drive = frameRot:VectorToObjectSpace(bone:Cross(force)) * (wn * wn / GRAVITY)
			if dt > 0 then
				for _ = 1, steps do
					st.vel = st.vel + (drive - st.ang * (wn * wn) - st.vel * (2 * zeta * wn)) * h
					st.ang = st.ang + st.vel * h
				end
				local limit = rad(math.max(P.SecLimit, 1))
				local m = st.ang.Magnitude
				if m > limit then
					local unit = st.ang / m
					st.ang = unit * limit
					st.vel = st.vel - unit * math.max(0, st.vel:Dot(unit))
				end
			end
			local m = st.ang.Magnitude
			if m > 1e-5 then
				local secondary = CFrame.fromAxisAngle(st.ang / m, m)
				final = final * (isC0 and secondary or secondary:Inverse())
			end
		end

		if P.Dyn and inst.Part0 and (inst.Part1 or inst.Part0) then
			local isC0 = d.Property == "C0"
			local p0 = inst.Part0.CFrame
			local frameRot, pivot
			if isC0 then
				frameRot = p0.Rotation * result
				pivot = p0:PointToWorldSpace(anim.Position)
			else
				local frame = p0 * inst.C0
				frameRot, pivot = frame.Rotation, frame.Position
			end
			local accel, pvel = Vector3.zero, Vector3.zero
			if st.dpos and dt > 0 then
				pvel = (pivot - st.dpos) / dt
				accel = (pvel - st.dpv) / dt
				st.dpv = pvel
			else
				st.dpv = Vector3.zero
			end
			st.dpos = pivot
			local am = accel.Magnitude
			if am > 800 then accel = accel * (800 / am) end

			local part = inst.Part1 or inst.Part0
			local bone = part.Position - pivot
			local len = bone.Magnitude
			bone = len > 0.05 and bone / len or frameRot.UpVector

			local force = -accel * P.Inertia - pvel * (P.Drag * 6) + Vector3.new(0, -GRAVITY, 0) * P.DGravity
			if P.Wind ~= 0 then
				local dir = rad(WIND_DIR)
				local gust = math.max(0, 0.65 + math.noise(now * WIND_GUST, windSeed(item.StateKey)) * 0.8)
				force = force + Vector3.new(math.sin(dir), 0, math.cos(dir)) * (P.Wind * GRAVITY * 0.5 * gust)
			end
			local eq = frameRot:VectorToObjectSpace(bone:Cross(force)) / GRAVITY

			if dt > 0 then
				local mass = math.max(P.Mass, 0.05)
				local K, D = math.max(P.Stiff, 0), math.max(P.DDamp, 0)
				local limX, limY, limZ = rad(math.max(P.LimX, 1)), rad(math.max(P.LimY, 1)), rad(math.max(P.LimZ, 1))
				local bounce = clamp(P.Bounce, 0, 1)
				local dynSteps = clamp(math.ceil(dt * (math.sqrt(K / mass) + D / mass) / 1.2), steps, 40)
				local dh = dt / dynSteps
				local ang, vel = st.dang, st.dvel
				for _ = 1, dynSteps do
					vel = vel + ((eq - ang) * K - vel * D) / mass * dh
					ang = ang + vel * dh
					local ax, ay, az, vx, vy, vz = ang.X, ang.Y, ang.Z, vel.X, vel.Y, vel.Z
					if ax > limX then ax = limX; if vx > 0 then vx = -vx * bounce end
					elseif ax < -limX then ax = -limX; if vx < 0 then vx = -vx * bounce end end
					if ay > limY then ay = limY; if vy > 0 then vy = -vy * bounce end
					elseif ay < -limY then ay = -limY; if vy < 0 then vy = -vy * bounce end end
					if az > limZ then az = limZ; if vz > 0 then vz = -vz * bounce end
					elseif az < -limZ then az = -limZ; if vz < 0 then vz = -vz * bounce end end
					ang, vel = Vector3.new(ax, ay, az), Vector3.new(vx, vy, vz)
				end
				st.dang, st.dvel = ang, vel
			end
			local m = st.dang.Magnitude
			if m > 1e-5 then
				local dyn = CFrame.fromAxisAngle(st.dang / m, m)
				final = final * (isC0 and dyn or dyn:Inverse())
			end
		end
		return final
	end
end

local function applyStructureForPose(pose)
	for _, item in ipairs(jointsList) do
		local d = pose[item.StateKey]
		if d then
			applyStructure(item, d)
		else
			restoreOriginal(item)
		end
	end
end

local bulletHandle, wallHandle = nil, nil
local walls, wallKind = {wall = {}, block = {}}, "wall"
local allWalls, wallIdx, wallLast = {}, {wall = 0, block = 0}, {}
local popcornHandle = nil

CFG.PARK_OFFSET = Vector3.new(0, -10, 0)
local parkBodies = {}

local function parkHandle(handle)
	if not (handle and handle.Parent and hrp and hrp.Parent) then return end
	if not handle:IsDescendantOf(workspace) then
		handle.CFrame = hrp.CFrame + CFG.PARK_OFFSET
		return
	end
	local bp = parkBodies[handle]
	if not bp or not bp.Parent then
		bp = Instance.new("BodyPosition")
		bp.Name = "HL_ParkBody"
		bp.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		bp.P = 5e4
		bp.D = 2e3
		bp.Parent = handle
		parkBodies[handle] = bp
		handle.CanCollide = false
	end
	bp.Position = hrp.Position + CFG.PARK_OFFSET
end

local function unparkHandle(handle)
	local bp = handle and parkBodies[handle]
	if bp then
		bp:Destroy()
		parkBodies[handle] = nil
	end
end
local gunHandles = {}
local isShooting = false

local selectedPart = nil
local holdDistance = 10
local baseRelative = CFrame.identity
local partRotationOffset = CFrame.identity
local tkMenuOpen = false
local clones = {}
local tk = {closer = false, farther = false, rotX = false, rotY = false, rotZ = false}
local holdConstraints = {}
local heldState = {vel = Vector3.zero, angVel = Vector3.zero, spin = 0, look = nil}
local GFX = {}

CFG.GRAB_RANGE = 120
CFG.HOLD_MIN_START = 6
CFG.HOLD_MAX_START = 30
CFG.HOLD_SPRING = 14
CFG.HOLD_FOLLOW = 0.5
CFG.HOLD_SWING_SPIN = 5
CFG.THROW_BOOST = 1.3
CFG.THROW_MAX_SPEED = 220
CFG.HOLD_MAX_SPEED = 150
CFG.HOLD_ROT_SPRING = 12
CFG.HOLD_MOVE_SPEED = 25
CFG.HOLD_ROT_SPEED = 90

local function getYawCF()
	local look = camera.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	if flat.Magnitude < 0.01 then return CFrame.identity end
	return CFrame.lookAt(Vector3.zero, flat.Unit)
end

local function clearHoldConstraints()
	for _, c in ipairs(holdConstraints) do
		if c then c:Destroy() end
	end
	table.clear(holdConstraints)
end

local function releaseHeld(throwIt)
	local part = selectedPart
	selectedPart = nil
	clearHoldConstraints()
	for k in pairs(tk) do tk[k] = false end
	if part then
		part.Anchored = GFX.wasAnchored == true
		if throwIt and not part.Anchored and heldState.spin >= CFG.HOLD_SWING_SPIN then
			local v = heldState.vel * CFG.THROW_BOOST
			if v.Magnitude > CFG.THROW_MAX_SPEED then v = v.Unit * CFG.THROW_MAX_SPEED end
			part.AssemblyLinearVelocity = v
			part.AssemblyAngularVelocity = heldState.angVel * CFG.THROW_BOOST
			GFX.throw(part.Position + v.Unit * 25)
		end
	end
	heldState.vel, heldState.angVel, heldState.spin = Vector3.zero, Vector3.zero, 0
	GFX.stop()
end

local function grabWall()
	if #allWalls > 1 then
		local p = RaycastParams.new()
		p.FilterType = Enum.RaycastFilterType.Include
		p.FilterDescendantsInstances = allWalls
		local hit = workspace:Raycast(camera.CFrame.Position, camera.CFrame.LookVector * CFG.GRAB_RANGE, p)
		if hit and hit.Instance then
			wallHandle = hit.Instance
			for kind, list in pairs(walls) do
				if table.find(list, wallHandle) then wallKind, wallLast[kind] = kind, wallHandle end
			end
		end
	end
	if not wallHandle then return end
	local dist = (wallHandle.Position - camera.CFrame.Position).Magnitude
	if dist > CFG.GRAB_RANGE then return end
	unparkHandle(wallHandle)
	wallHandle.CanCollide = true
	GFX.wasAnchored = wallHandle.Anchored
	wallHandle.AssemblyLinearVelocity = Vector3.zero
	wallHandle.AssemblyAngularVelocity = Vector3.zero
	wallHandle.Anchored = true
	holdDistance = clamp(dist, CFG.HOLD_MIN_START, CFG.HOLD_MAX_START)
	baseRelative = getYawCF():Inverse() * (wallHandle.CFrame - wallHandle.CFrame.Position)
	partRotationOffset = CFrame.identity
	selectedPart = wallHandle
	heldState.vel, heldState.angVel, heldState.spin, heldState.look = Vector3.zero, Vector3.zero, 0, camera.CFrame.LookVector
	clearHoldConstraints()
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") and part ~= wallHandle then
			local nc = Instance.new("NoCollisionConstraint")
			nc.Part0 = wallHandle
			nc.Part1 = part
			nc.Parent = wallHandle
			table.insert(holdConstraints, nc)
		end
	end
	GFX.start(wallHandle)
end

local function toggleAnchorWall()
	if not wallHandle then return end
	if selectedPart == wallHandle then
		releaseHeld()
		wallHandle.AssemblyLinearVelocity = Vector3.zero
		wallHandle.AssemblyAngularVelocity = Vector3.zero
		wallHandle.CanCollide = true
		wallHandle.Anchored = true
	elseif wallHandle.Anchored then
		wallHandle.Anchored = false
	elseif wallHandle.CanCollide then
		wallHandle.AssemblyLinearVelocity = Vector3.zero
		wallHandle.AssemblyAngularVelocity = Vector3.zero
		wallHandle.Anchored = true
	end
	local anchorBtn = clones["HL_Anchor"]
	local label = anchorBtn and anchorBtn:FindFirstChildOfClass("TextLabel")
	if label then label.Text = wallHandle.Anchored and "Unanchor" or "Anchor" end
end

local function actionWallType()
	if not (walls.wall[1] and walls.block[1]) then return end
	if selectedPart then releaseHeld() end
	wallLast[wallKind] = wallHandle
	wallKind = wallKind == "wall" and "block" or "wall"
	wallHandle = wallLast[wallKind] or walls[wallKind][1]
	local typeBtn = clones["HL_WallType"]
	local typeLabel = typeBtn and typeBtn:FindFirstChildOfClass("TextLabel")
	if typeLabel then typeLabel.Text = wallKind == "wall" and "Wall" or "Block" end
	local anchorBtn = clones["HL_Anchor"]
	local anchorLabel = anchorBtn and anchorBtn:FindFirstChildOfClass("TextLabel")
	if anchorLabel then anchorLabel.Text = wallHandle.Anchored and "Unanchor" or "Anchor" end
end

local function updateHeldObject(dt)
	local part = selectedPart
	if not (part and part:IsDescendantOf(workspace)) then return end

	if tk.closer then holdDistance = clamp(holdDistance - CFG.HOLD_MOVE_SPEED * dt, 3, 200) end
	if tk.farther then holdDistance = clamp(holdDistance + CFG.HOLD_MOVE_SPEED * dt, 3, 200) end
	local step = rad(CFG.HOLD_ROT_SPEED) * dt
	if tk.rotX then partRotationOffset = partRotationOffset * CFrame.Angles(step, 0, 0) end
	if tk.rotY then partRotationOffset = partRotationOffset * CFrame.Angles(0, step, 0) end
	if tk.rotZ then partRotationOffset = partRotationOffset * CFrame.Angles(0, 0, step) end

	dt = math.min(dt, 1 / 20)
	local camCF = camera.CFrame
	local look = camCF.LookVector

	if heldState.look and dt > 0 then
		local ang = math.acos(clamp(look:Dot(heldState.look), -1, 1))
		heldState.spin += (ang / dt - heldState.spin) * (1 - math.exp(-dt * 12))
	end
	heldState.look = look

	local targetPos = camCF.Position + look * holdDistance
	local targetCF = CFrame.new(targetPos) * (getYawCF() * partRotationOffset * baseRelative)

	local zeta, w, wr = CFG.HOLD_FOLLOW, CFG.HOLD_SPRING, CFG.HOLD_ROT_SPRING
	local pos, rot = part.Position, part.CFrame.Rotation
	local vel, angVel = heldState.vel, heldState.angVel
	local steps = math.max(1, math.ceil(dt * 120))
	local h = dt / steps
	for _ = 1, steps do
		vel += ((targetPos - pos) * (w * w) - vel * (2 * zeta * w)) * h
		if vel.Magnitude > CFG.HOLD_MAX_SPEED then vel = vel.Unit * CFG.HOLD_MAX_SPEED end
		pos += vel * h

		local axis, angle = (targetCF.Rotation * rot:Inverse()):ToAxisAngle()
		angVel += (axis * angle * (wr * wr) - angVel * (2 * zeta * wr)) * h
		if angVel.Magnitude > 25 then angVel = angVel.Unit * 25 end
		local m = angVel.Magnitude
		if m > 1e-6 then rot = CFrame.fromAxisAngle(angVel / m, m * h) * rot end
	end
	heldState.vel, heldState.angVel = vel, angVel

	part.Anchored = true
	part.CFrame = CFrame.new(pos) * rot
	part.AssemblyLinearVelocity = Vector3.zero
	part.AssemblyAngularVelocity = Vector3.zero
end

local function ignoreBlockCollisions()
	for i, a in ipairs(allWalls) do
		for j = i + 1, #allWalls do
			local nc = Instance.new("NoCollisionConstraint")
			nc.Part0, nc.Part1, nc.Parent = a, allWalls[j], a
		end
	end
end

local function detachAccessoryHandle(handle)
	if not handle then return end
	for _, child in ipairs(handle:GetChildren()) do
		if child:IsA("JointInstance") or child:IsA("WeldConstraint") then
			child:Destroy()
		end
	end
	handle.Anchored = false
	handle.CanCollide = false
	handle.AssemblyLinearVelocity = Vector3.zero
	handle.AssemblyAngularVelocity = Vector3.zero
end

for _, accessory in ipairs(char:GetChildren()) do
	if accessory:IsA("Accessory") then
		local handle = accessory:FindFirstChild("Handle")
		if handle then
			local m = getMeshId(handle)
			if m == CFG.BULLET_MESH_ID then
				bulletHandle = handle
				detachAccessoryHandle(handle)
			elseif m == CFG.WALL_MESH_ID then
				table.insert(walls.wall, handle)
				table.insert(allWalls, handle)
				wallHandle = wallHandle or handle
				detachAccessoryHandle(handle)
			elseif m == CFG.BLOCK_MESH_ID then
				table.insert(walls.block, handle)
				table.insert(allWalls, handle)
				detachAccessoryHandle(handle)
			elseif m == CFG.SNIPER_MESH_ID then
				gunHandles.sniper = handle
			elseif m == CFG.THOMPSON_MESH_ID then
				gunHandles.thompson = handle
			elseif m == CFG.DEAGLE_MESH_ID then
				gunHandles.deagle = handle
			elseif m == CFG.AK47_MESH_ID then
				gunHandles.ak47 = handle
			elseif m == CFG.POPCORN_MESH_ID then
				popcornHandle = handle
			elseif m == CFG.GRAVITY_MESH_ID then
				gunHandles.gravity = handle
			end
		end
	end
end

ignoreBlockCollisions()
do
	local physical = {bulletHandle}
	for _, handle in ipairs(allWalls) do table.insert(physical, handle) end
	for _, handle in ipairs(physical) do
		HL_ENV.__HLMoved[handle.Parent] = handle
		handle.Parent = workspace
	end
end

if not wallHandle and walls.block[1] then
	wallKind, wallHandle = "block", walls.block[1]
end
wallLast[wallKind] = wallHandle

local mode = "none"
local aiming = false
local sequence = nil
local eating = nil
local attacking = false
local attackPhase = 0
local attackTimer = 0
local ST = {attackName = "crowbar", punchSide = false, defending = false, landUntil = 0}
local lastPose = nil

CFG.GUN_MODES = {sniper = true, thompson = true, deagle = true, ak47 = true}
local firing = false
local nextShotTime = 0
local shotLockUntil = 0
local gunBulletBusy = false
local recoil = {x = 0, v = 0}

local fpActive = false
local fpAutoRotateOriginal = true
local aimActiveNow = false

local totYaw, totPitch = 0, 0
local headYaw, headPitch = 0, 0

local function resetLastUpdates()
	for _, item in ipairs(jointsList) do
		item.LastUpdate = 0
	end
end

local function startSequence(frames, finalMode)
	firing = false
	eating = nil
	recoil.x, recoil.v = 0, 0
	sequence = {frames = frames, idx = 1, t0 = clock(), finalMode = finalMode}
	resetLastUpdates()
	applyStructureForPose(frames[1].pose)
	lastPose = frames[1].pose
end

CFG.EQUIP = {
	firsts = {POSES.firstsIdle},
	crowbar = {POSES.getCrowbar1, POSES.getCrowbar2},
	gravity = {POSES.gravityIdle},
	toolgun = {POSES.getToolgun1},
	sniper = {POSES.sniperIdle},
	thompson = {POSES.thompsonIdle},
	deagle = {POSES.deagleIdle},
	ak47 = {POSES.ak47Idle},
	popcorn = {POSES.popcornIdle},
}

CFG.UNEQUIP = {
	firsts = {POSES.idleNormal},
	sniper = {POSES.idleNormal},
	thompson = {POSES.idleNormal},
	deagle = {POSES.idleNormal},
	ak47 = {POSES.idleNormal},
	popcorn = {POSES.idleNormal},
	gravity = {POSES.idleNormal},
}

local function startEquip(name)
	local frames = {}
	for _, pose in ipairs(CFG.EQUIP[name]) do
		table.insert(frames, {pose = pose, dur = CFG.EQUIP_FRAME_TIME})
	end
	startSequence(frames, name)
end

local function startUnequip()
	local list = CFG.EQUIP[mode]
	if not list then return end
	local frames = {}
	if CFG.UNEQUIP[mode] then
		for _, pose in ipairs(CFG.UNEQUIP[mode]) do
			table.insert(frames, {pose = pose, dur = CFG.EQUIP_FRAME_TIME})
		end
	else
		for i = #list, 1, -1 do
			table.insert(frames, {pose = list[i], dur = CFG.EQUIP_FRAME_TIME})
		end
	end
	aiming = false
	tkMenuOpen = false
	releaseHeld()
	startSequence(frames, "none")
end

local savedMove = nil
local moveLocked = false
local function setMoveLock(lock)
	if not humanoid or lock == moveLocked then return end
	moveLocked = lock
	if lock then
		savedMove = {
			JumpPower = humanoid.JumpPower,
			JumpHeight = humanoid.JumpHeight,
			AutoRotate = fpActive and fpAutoRotateOriginal or humanoid.AutoRotate,
		}
		humanoid.WalkSpeed = 0
		humanoid.JumpPower = 0
		humanoid.JumpHeight = 0
		humanoid.AutoRotate = false
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
	else
		if savedMove then
			humanoid.JumpPower = savedMove.JumpPower
			humanoid.JumpHeight = savedMove.JumpHeight
			humanoid.AutoRotate = (not fpActive) and savedMove.AutoRotate
			savedMove = nil
		end
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		humanoid.WalkSpeed = currentWalkSpeed()
	end
end

CFG.BULLET_SPEED = {toolgun = 500, sniper = 900, thompson = 650, deagle = 700, ak47 = 650}

local function flyBullet(startCF, targetPos, speed, done)
	local handle = bulletHandle
	local origin = startCF.Position
	local dist = (targetPos - origin).Magnitude
	local dir = dist > 0.01 and (targetPos - origin) / dist or startCF.LookVector
	local rot = startCF.Rotation
	unparkHandle(handle)
	handle.Anchored = false
	handle.CFrame = startCF
	handle.AssemblyLinearVelocity = Vector3.zero
	handle.AssemblyAngularVelocity = Vector3.zero
	local travelled, conn = 0, nil
	conn = RunService.Heartbeat:Connect(function(dt)
		if not handle.Parent then
			conn:Disconnect()
			done()
			return
		end
		travelled += speed * dt
		if travelled >= dist then
			conn:Disconnect()
			handle.CFrame = CFrame.new(targetPos) * rot
			handle.AssemblyLinearVelocity = Vector3.zero
			done()
			return
		end
		handle.CFrame = CFrame.new(origin + dir * travelled) * rot
		handle.AssemblyLinearVelocity = dir * speed
		handle.AssemblyAngularVelocity = Vector3.zero
	end)
end

local function nextWall()
	local list = walls[wallKind]
	local n = #list
	for _ = 1, n do
		wallIdx[wallKind] = wallIdx[wallKind] % n + 1
		local h = list[wallIdx[wallKind]]
		if h and h.Parent and h ~= selectedPart then
			wallHandle, wallLast[wallKind] = h, h
			return h
		end
	end
	return wallHandle
end

local function shootToolgun()
	local leftArm = char:FindFirstChild("Left Arm")
	if mode ~= "toolgun" or not aiming or sequence or isShooting or not bulletHandle or not leftArm then return end
	isShooting = true

	local armCFrame = leftArm.CFrame
	local handPosition = (armCFrame * CFrame.new(0, -1, 0)).Position
	local aimParams = RaycastParams.new()
	aimParams.FilterType = Enum.RaycastFilterType.Exclude
	local aimIgnore = {char, player.Character, bulletHandle}
	for _, w in ipairs(allWalls) do table.insert(aimIgnore, w) end
	aimParams.FilterDescendantsInstances = aimIgnore
	local camPos, camLook = camera.CFrame.Position, camera.CFrame.LookVector
	local aimHit = workspace:Raycast(camPos, camLook * 1000, aimParams)
	local aimPoint = aimHit and aimHit.Position or (camPos + camLook * 1000)
	local shootDirection = (aimPoint - handPosition).Unit * 1000

	local raycastParams = RaycastParams.new()
	local ignoreList = {char}
	if bulletHandle then table.insert(ignoreList, bulletHandle) end
	for _, w in ipairs(allWalls) do table.insert(ignoreList, w) end
	raycastParams.FilterDescendantsInstances = ignoreList
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude

	local rayResult = workspace:Raycast(handPosition, shootDirection, raycastParams)
	local targetPosition = handPosition + shootDirection
	local hitNormal = Vector3.yAxis

	if rayResult then
		targetPosition = rayResult.Position
		hitNormal = rayResult.Normal
	end

	flyBullet(CFrame.lookAt(handPosition, targetPosition), targetPosition, CFG.BULLET_SPEED.toolgun, function()
		local target = rayResult and nextWall()
		if target then
			unparkHandle(target)
			target.Anchored = false
			target.CanCollide = true
			local center = targetPosition + hitNormal * (target.Size.Z / 2 + 0.05)
			target.CFrame = CFrame.lookAt(center, center + hitNormal)
			target.AssemblyLinearVelocity = Vector3.zero
			target.AssemblyAngularVelocity = Vector3.zero
		end
		isShooting = false
	end)
end

local function toggleSelectObject()
	if mode ~= "gravity" or sequence then return end
	if selectedPart then
		releaseHeld(true)
	else
		grabWall()
	end
end

CFG.SOUNDS = {
	sniper = "",
	thompson = "",
	deagle = "",
	ak47 = "",
}

CFG.WEAPONS = {
	sniper = {
		Auto = false, Cooldown = 1.5, LockTime = 0.9, Range = 2500, Spread = 0,
		RecoilKick = rad(16), RecoilMax = rad(16), RecoilBack = 0.5, RecoilK = 45, RecoilD = 11,
		FlashSize = 1.8, FlashColor = Color3.fromRGB(255, 225, 150), LightBrightness = 8, LightRange = 22,
		MuzzleSparks = 22, MuzzleSmoke = 14, SmokeSize = 2.2,
		TracerColor = Color3.fromRGB(255, 240, 190), TracerWidth = 0.16, TracerTime = 0.35, TracerStreak = false,
		ImpactSparks = 22, HoleSize = 0.7,
		ShellSize = Vector3.new(0.14, 0.14, 0.8), ShellDelay = 0.75,
	},
	thompson = {
		Auto = true, Heavy = 0.9, Cooldown = 0.085, LockTime = 0, Range = 800, Spread = rad(1.6),
		RecoilKick = rad(2.4), RecoilMax = rad(8), RecoilBack = 0.12, RecoilK = 280, RecoilD = 30,
		FlashSize = 0.95, FlashColor = Color3.fromRGB(255, 200, 110), LightBrightness = 4, LightRange = 14,
		MuzzleSparks = 6, MuzzleSmoke = 2, SmokeSize = 0.9,
		TracerColor = Color3.fromRGB(255, 210, 120), TracerWidth = 0.07, TracerStreak = true, TracerSpeed = 450, TracerLength = 6,
		ImpactSparks = 7, HoleSize = 0.28,
		ShellSize = Vector3.new(0.08, 0.08, 0.2), ShellDelay = 0,
	},
	deagle = {
		Auto = false, Cooldown = 0.32, LockTime = 0, Range = 1200, Spread = rad(0.5),
		RecoilKick = rad(7), RecoilMax = rad(12), RecoilBack = 0.3, RecoilK = 140, RecoilD = 20,
		FlashSize = 1.3, FlashColor = Color3.fromRGB(255, 215, 130), LightBrightness = 5, LightRange = 16,
		MuzzleSparks = 10, MuzzleSmoke = 5, SmokeSize = 1.3,
		TracerColor = Color3.fromRGB(255, 225, 160), TracerWidth = 0.1, TracerTime = 0.25, TracerStreak = false,
		ImpactSparks = 12, HoleSize = 0.4,
		ShellSize = Vector3.new(0.1, 0.1, 0.3), ShellDelay = 0,
	},
	ak47 = {
		Auto = true, Heavy = 1.15, Cooldown = 0.1, LockTime = 0, Range = 900, Spread = rad(1.4),
		RecoilKick = rad(2.8), RecoilMax = rad(9), RecoilBack = 0.14, RecoilK = 260, RecoilD = 28,
		FlashSize = 1.0, FlashColor = Color3.fromRGB(255, 200, 110), LightBrightness = 4, LightRange = 14,
		MuzzleSparks = 6, MuzzleSmoke = 3, SmokeSize = 1.0,
		TracerColor = Color3.fromRGB(255, 210, 120), TracerWidth = 0.07, TracerStreak = true, TracerSpeed = 450, TracerLength = 6,
		ImpactSparks = 8, HoleSize = 0.3,
		ShellSize = Vector3.new(0.08, 0.08, 0.22), ShellDelay = 0,
	},
}

local fxFolder = workspace:FindFirstChild("HL_FX")
if not fxFolder then
	fxFolder = Instance.new("Folder")
	fxFolder.Name = "HL_FX"
	fxFolder.Parent = workspace
end

CFG.NSK = NumberSequenceKeypoint.new
CFG.SMOKE_TEXTURE = "rbxasset://textures/particles/smoke_main.dds"

local function shrink(a, b2)
	return NumberSequence.new({CFG.NSK(0, a), CFG.NSK(1, b2)})
end

local function fade(inst, time, props, style)
	TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

local function newFxPart(cframe, size)
	local p = Instance.new("Part")
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CastShadow = false
	p.Massless = true
	p.Transparency = 1
	p.Size = size
	p.CFrame = cframe
	p.Parent = fxFolder
	return p
end

local function burst(parent, props, count)
	local e = Instance.new("ParticleEmitter")
	e.Rate = 0
	for k, v in pairs(props) do e[k] = v end
	e.Parent = parent
	e:Emit(count)
end

local function sparkProps(color, smin, smax, spread, size)
	return {
		Color = ColorSequence.new(color, Color3.fromRGB(255, 120, 30)),
		LightEmission = 1,
		LightInfluence = 0,
		Size = shrink(size, 0),
		Transparency = shrink(0, 1),
		Lifetime = NumberRange.new(0.08, 0.25),
		Speed = NumberRange.new(smin, smax),
		SpreadAngle = Vector2.new(spread, spread),
		EmissionDirection = Enum.NormalId.Front,
		Drag = 3,
	}
end

local function smokeProps(color, size, life, speedMax)
	return {
		Texture = CFG.SMOKE_TEXTURE,
		Color = ColorSequence.new(color),
		LightEmission = 0,
		LightInfluence = 1,
		Size = shrink(size * 0.4, size),
		Transparency = shrink(0.55, 1),
		Lifetime = NumberRange.new(life * 0.6, life),
		Speed = NumberRange.new(1, speedMax),
		SpreadAngle = Vector2.new(30, 30),
		EmissionDirection = Enum.NormalId.Front,
		Acceleration = Vector3.new(0, 1.5, 0),
		Rotation = NumberRange.new(0, 360),
		RotSpeed = NumberRange.new(-40, 40),
	}
end

local function isCharacterPart(part)
	local model = part:FindFirstAncestorOfClass("Model")
	return model ~= nil and model:FindFirstChildOfClass("Humanoid") ~= nil
end

function CFG.heavyFlash(muzzleCF, k, color)
	local function flame(cf0, width, length, col, transparency)
		local p = newFxPart(cf0 * CFrame.new(0, 0, -length / 2), Vector3.one)
		p.Material = Enum.Material.Neon
		p.Color = col
		p.Transparency = transparency
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Sphere
		mesh.Scale = Vector3.new(width, width, length)
		mesh.Parent = p
		fade(mesh, 0.06, {Scale = Vector3.new(0.02, 0.02, length * 1.35)})
		fade(p, 0.06, {Transparency = 1})
		Debris:AddItem(p, 0.12)
	end
	local len = (1.5 + math.random() * 0.7) * k
	flame(muzzleCF, 0.42 * k, len, color, 0.15)
	flame(muzzleCF, 0.2 * k, len * 0.7, Color3.fromRGB(255, 250, 220), 0)
	local roll = math.random() * math.pi * 2
	for i = 1, 4 do
		local spike = muzzleCF * CFrame.Angles(0, 0, roll + i * math.pi / 2) * CFrame.Angles(rad(55 + math.random() * 15), 0, 0)
		flame(spike, 0.13 * k, (0.6 + math.random() * 0.5) * k, color, 0.2)
	end
	local ring = newFxPart(muzzleCF * CFrame.new(0, 0, -0.35) * CFrame.Angles(0, rad(90), 0), Vector3.new(0.03, 0.3 * k, 0.3 * k))
	ring.Shape = Enum.PartType.Cylinder
	ring.Material = Enum.Material.Neon
	ring.Color = color
	ring.Transparency = 0.7
	fade(ring, 0.09, {Size = Vector3.new(0.03, 1.7 * k, 1.7 * k), Transparency = 1})
	Debris:AddItem(ring, 0.15)
end

local function muzzleEffect(muzzleCF, cfg)
	local anchor = newFxPart(muzzleCF, Vector3.one * 0.2)
	local att = Instance.new("Attachment")
	att.Parent = anchor

	local flash = newFxPart(muzzleCF * CFrame.new(0, 0, -cfg.FlashSize * 0.3), Vector3.one * cfg.FlashSize)
	flash.Shape = Enum.PartType.Ball
	flash.Material = Enum.Material.Neon
	flash.Color = cfg.FlashColor
	flash.Transparency = 0.15
	fade(flash, 0.07, {Size = Vector3.one * 0.05, Transparency = 1})

	local light = Instance.new("PointLight")
	light.Color = cfg.FlashColor
	light.Brightness = cfg.LightBrightness
	light.Range = cfg.LightRange
	light.Shadows = false
	light.Parent = anchor
	fade(light, 0.09, {Brightness = 0})

	if cfg.Heavy then
		CFG.heavyFlash(muzzleCF, cfg.Heavy, cfg.FlashColor)
		light.Brightness = cfg.LightBrightness * (1.3 + math.random() * 0.5)
		light.Range = cfg.LightRange * 1.3
		local wisp = smokeProps(Color3.fromRGB(170, 170, 170), 0.55 * cfg.Heavy, 1.4, 2)
		wisp.Transparency = shrink(0.75, 1)
		burst(att, wisp, 1)
	end

	burst(att, sparkProps(cfg.FlashColor, 30, 70, 18, 0.35), cfg.MuzzleSparks)
	burst(att, smokeProps(Color3.fromRGB(205, 205, 205), cfg.SmokeSize, 1.0, 6), cfg.MuzzleSmoke)

	Debris:AddItem(flash, 0.3)
	Debris:AddItem(anchor, 1.8)
end

local function tracerEffect(origin, target, cfg)
	local delta = target - origin
	local dist = delta.Magnitude
	if dist < 1 then return end
	local dir = delta.Unit
	local w = cfg.TracerWidth

	if cfg.TracerStreak then
		local len = math.min(cfg.TracerLength, dist)
		local c0 = origin + dir * (len / 2)
		local c1 = target - dir * (len / 2)
		local p = newFxPart(CFrame.lookAt(c0, c0 + dir), Vector3.new(w, w, len))
		p.Material = Enum.Material.Neon
		p.Color = cfg.TracerColor
		p.Transparency = 0.05
		local dur = math.max((c1 - c0).Magnitude / cfg.TracerSpeed, 0.02)
		local tw = TweenService:Create(p, TweenInfo.new(dur, Enum.EasingStyle.Linear), {CFrame = CFrame.lookAt(c1, c1 + dir)})
		tw.Completed:Connect(function() p:Destroy() end)
		tw:Play()
		if cfg.Heavy then
			p.Color = Color3.fromRGB(255, 248, 215)
			local glow = newFxPart(p.CFrame, Vector3.new(w * 3, w * 3, len * 1.4))
			glow.Material = Enum.Material.Neon
			glow.Color = cfg.TracerColor
			glow.Transparency = 0.7
			local glowTw = TweenService:Create(glow, TweenInfo.new(dur, Enum.EasingStyle.Linear), {CFrame = CFrame.lookAt(c1, c1 + dir)})
			glowTw.Completed:Connect(function() glow:Destroy() end)
			glowTw:Play()
			Debris:AddItem(glow, dur + 0.5)
			local line = newFxPart(CFrame.lookAt(origin + dir * (dist / 2), target), Vector3.new(w * 0.5, w * 0.5, dist))
			line.Material = Enum.Material.Neon
			line.Color = cfg.TracerColor
			line.Transparency = 0.8
			fade(line, 0.12, {Transparency = 1, Size = Vector3.new(0.01, 0.01, dist)})
			Debris:AddItem(line, 0.2)
		end
		Debris:AddItem(p, dur + 0.5)
	else
		local mid = origin + dir * (dist / 2)
		local midCF = CFrame.lookAt(mid, mid + dir)
		local core = newFxPart(midCF, Vector3.new(w, w, dist))
		core.Material = Enum.Material.Neon
		core.Color = cfg.TracerColor
		core.Transparency = 0.05
		fade(core, cfg.TracerTime, {Transparency = 1, Size = Vector3.new(0.05, 0.05, dist)})

		local glow = newFxPart(midCF, Vector3.new(w * 3.5, w * 3.5, dist))
		glow.Material = Enum.Material.Neon
		glow.Color = cfg.TracerColor
		glow.Transparency = 0.7
		fade(glow, cfg.TracerTime, {Transparency = 1, Size = Vector3.new(0.05, 0.05, dist)})

		Debris:AddItem(core, cfg.TracerTime + 0.3)
		Debris:AddItem(glow, cfg.TracerTime + 0.3)
	end
end

local function impactEffect(pos, normal, hitPart, material, cfg)
	local anchor = newFxPart(CFrame.lookAt(pos + normal * 0.05, pos + normal), Vector3.one * 0.1)
	local att = Instance.new("Attachment")
	att.Parent = anchor

	burst(att, sparkProps(Color3.fromRGB(255, 235, 170), 15, 40, 55, 0.28), cfg.ImpactSparks)

	local color = Color3.fromRGB(150, 150, 150)
	if hitPart then
		if hitPart:IsA("Terrain") then
			color = workspace.Terrain:GetMaterialColor(material)
		else
			color = hitPart.Color
		end
	end
	burst(att, smokeProps(color:Lerp(Color3.new(1, 1, 1), 0.25), 1.2, 0.7, 5), 4)

	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(255, 210, 140)
	light.Brightness = 2
	light.Range = 8
	light.Shadows = false
	light.Parent = anchor
	fade(light, 0.12, {Brightness = 0})
	Debris:AddItem(anchor, 1.5)

	if cfg.Heavy then
		local flash = newFxPart(CFrame.new(pos + normal * 0.1), Vector3.one * 0.6 * cfg.Heavy)
		flash.Shape = Enum.PartType.Ball
		flash.Material = Enum.Material.Neon
		flash.Color = Color3.fromRGB(255, 220, 150)
		flash.Transparency = 0.1
		fade(flash, 0.08, {Size = Vector3.one * 0.05, Transparency = 1})
		Debris:AddItem(flash, 0.15)
		for _ = 1, 4 do
			local jitter = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 1.6
			local d = (normal + jitter).Unit
			local start = pos + d * 0.3
			local streak = newFxPart(CFrame.lookAt(start, start + d), Vector3.new(0.05, 0.05, 0.6))
			streak.Material = Enum.Material.Neon
			streak.Color = Color3.fromRGB(255, 190, 80)
			streak.Transparency = 0
			local finish = start + d * (1 + math.random() * 2) - Vector3.yAxis * 0.5
			fade(streak, 0.18, {CFrame = CFrame.lookAt(finish, finish + d), Size = Vector3.new(0.02, 0.02, 0.1), Transparency = 1})
			Debris:AddItem(streak, 0.3)
		end
	end

	if hitPart and cfg.HoleSize > 0 and not isCharacterPart(hitPart) then
		local hole = Instance.new("Part")
		hole.Shape = Enum.PartType.Cylinder
		hole.Size = Vector3.new(0.03, cfg.HoleSize, cfg.HoleSize)
		hole.Color = Color3.fromRGB(15, 15, 15)
		hole.Material = Enum.Material.SmoothPlastic
		hole.CanCollide = false
		hole.CanQuery = false
		hole.CanTouch = false
		hole.CastShadow = false
		hole.Massless = true
		hole.Anchored = hitPart.Anchored or hitPart:IsA("Terrain")
		hole.CFrame = CFrame.lookAt(pos + normal * 0.02, pos + normal) * CFrame.Angles(0, rad(90), 0)
		hole.Parent = fxFolder
		if not hole.Anchored then
			local weld = Instance.new("WeldConstraint")
			weld.Part0 = hole
			weld.Part1 = hitPart
			weld.Parent = hole
		end
		task.delay(4, function()
			if hole.Parent then
				fade(hole, 1.5, {Transparency = 1})
			end
		end)
		Debris:AddItem(hole, 5.8)
	end
end

local function ejectShell(handle, cfg)
	if not (handle and handle.Parent and camera) then return end
	local camCF = camera.CFrame
	local right, up, look = camCF.RightVector, camCF.UpVector, camCF.LookVector
	local pos = handle.Position + right * 0.35 + up * 0.15

	local shell = Instance.new("Part")
	shell.Size = cfg.ShellSize
	shell.Color = Color3.fromRGB(214, 172, 66)
	shell.Material = Enum.Material.Metal
	shell.CanCollide = false
	shell.CanQuery = false
	shell.CanTouch = false
	shell.CFrame = CFrame.lookAt(pos, pos + look)
	shell.Parent = fxFolder

	local r = math.random
	shell.AssemblyLinearVelocity = right * (7 + r() * 4) + up * (6 + r() * 4) - look * (r() * 3) + hrp.AssemblyLinearVelocity
	shell.AssemblyAngularVelocity = Vector3.new(r() * 30 - 15, r() * 30 - 15, r() * 30 - 15)
	task.delay(0.12, function()
		if shell.Parent then shell.CanCollide = true end
	end)
	Debris:AddItem(shell, 3)
end

local function playGunSound(name, handle)
	local id = CFG.SOUNDS[name]
	if not id or id == "" or not handle then return end
	local s = Instance.new("Sound")
	s.SoundId = id
	s.Volume = 1
	s.RollOffMaxDistance = 300
	s.Parent = handle
	s:Play()
	Debris:AddItem(s, 5)
end

local function getMuzzleCF(handle, cfg, aimDir)
	if cfg.MuzzleOffset then
		return handle.CFrame * cfg.MuzzleOffset
	end
	local size = handle.Size
	local localAxis, length = Vector3.xAxis, size.X
	if size.Y > length then localAxis, length = Vector3.yAxis, size.Y end
	if size.Z > length then localAxis, length = Vector3.zAxis, size.Z end
	local worldAxis = handle.CFrame:VectorToWorldSpace(localAxis)
	if worldAxis:Dot(aimDir) < 0 then worldAxis = -worldAxis end
	local tip = handle.Position + worldAxis * (length / 2)
	return CFrame.lookAt(tip, tip + aimDir)
end

function GFX.original(part)
	local env = (getgenv and getgenv()) or _G
	local request = env.RequestOriginal or _G.RequestOriginal or shared.RequestOriginal
	if type(request) == "function" then
		local ok, original = pcall(request, part)
		if ok and typeof(original) == "Instance" and original.Parent then
			return original
		end
	end
	return part
end

CFG.GG = {
	core = "rbxassetid://140487630288067", blast = "rbxassetid://127691731840883", glow = "rbxassetid://115729444562563",
	endcap = "rbxassetid://126347516890293", beam = "rbxassetid://77722838508311",
	orange = Color3.fromRGB(60, 150, 255), light = Color3.fromRGB(80, 160, 255), white = Color3.fromRGB(170, 215, 255),
	forkRadius = {m = 0.65, t = 0.5}, forkBack = {m = 1.0, t = 0.4},
}

local function ggGet(p, now)
	if p.dur <= 0 or p.t0 + p.dur <= now then return p.to end
	return p.from + (p.to - p.from) * (now - p.t0) / p.dur
end

local function ggSet(p, to, now, dur)
	p.from, p.to, p.t0, p.dur = ggGet(p, now), to, now, dur
end

local function ggBillboard(attachment, image, color, made)
	local bb = Instance.new("BillboardGui")
	bb.LightInfluence = 0
	bb.Adornee = attachment
	bb.Size = UDim2.fromScale(0, 0)
	bb.Enabled = false
	local label = Instance.new("ImageLabel")
	label.BackgroundTransparency = 1
	label.Size = UDim2.fromScale(1, 1)
	label.Image = image
	label.ImageColor3 = color
	label.Parent = bb
	bb.Parent = attachment
	table.insert(made, bb)
	return {bb = bb, l = label, s = -1, a = -1, on = false}
end

local function ggSetBB(b, size, alpha255)
	local on = size > 0 and alpha255 > 0
	if on ~= b.on then b.on = on; b.bb.Enabled = on end
	if on then
		if math.abs(size - b.s) > 0.004 then b.s = size; b.bb.Size = UDim2.fromScale(size, size) end
		local transparency = 1 - math.clamp(alpha255 / 255, 0, 1)
		if math.abs(transparency - b.a) > 0.003 then b.a = transparency; b.l.ImageTransparency = transparency end
	end
end

local function ggSetHolding(fx, holding, now)
	if fx.holding == holding then return end
	fx.holding = holding
	if holding then
		ggSet(fx.coreScale, 14, now, 0.2)
		ggSet(fx.coreAlpha, 255, now, 0.1)
		fx.blastOn = false
	else
		ggSet(fx.coreScale, 8, now, 0.2)
		ggSet(fx.coreAlpha, 0, now, 0.2)
	end
end

local function ggBuild(gunPart)
	local G = CFG.GG
	local made = {}
	local fx = {made = made, glows = {}, ends = {}, beams = {}, holding = false, blastOn = false,
		coreScale = {from = 0, to = 1, t0 = os.clock(), dur = 0.1}, coreAlpha = {from = 255, to = 255, t0 = 0, dur = 0},
		blastScale = {from = 0, to = 0, t0 = 0, dur = 0}, blastAlpha = {from = 0, to = 0, t0 = 0, dur = 0},
		glowS = {}, glowA = {}, endS = {}, endA = {}, jitter = {}, root = gunPart}
	for i = 1, 6 do fx.glowS[i], fx.glowA[i] = 6.4, 64 end
	for i = 1, 3 do fx.endS[i], fx.endA[i] = 6.4, 255 end
	for i = 1, 12 do fx.jitter[i] = 0 end

	local muzzleCF = gunPart ~= hrp and getMuzzleCF(gunPart, {}, camera.CFrame.LookVector)
		or hrp.CFrame * CFrame.new(0.8, 0.3, -2.5)
	local carrier = Instance.new("Part")
	carrier.Name = "HL_GravityFX"
	carrier.Size = Vector3.new(0.1, 0.1, 0.1)
	carrier.Transparency = 1
	carrier.Anchored = true
	carrier.CanCollide, carrier.CanQuery, carrier.CanTouch = false, false, false
	carrier.CFrame = muzzleCF
	carrier.Parent = fxFolder
	table.insert(made, carrier)
	fx.carrier = carrier
	local function attach(name, offset)
		local a = Instance.new("Attachment")
		a.Name = name
		a.CFrame = offset or CFrame.identity
		a.Parent = carrier
		table.insert(made, a)
		return a
	end
	local muzzle = attach("Muzzle")
	fx.muzzle = muzzle
	local forks = {}
	for i = 1, 3 do
		local angle = math.rad(90 + (i - 1) * 120)
		local dir = Vector3.new(math.cos(angle), math.sin(angle), 0)
		forks[i] = {
			m = attach("fork" .. i .. "m", CFrame.new(dir * G.forkRadius.m + Vector3.new(0, 0, G.forkBack.m))),
			t = attach("fork" .. i .. "t", CFrame.new(dir * G.forkRadius.t + Vector3.new(0, 0, G.forkBack.t))),
		}
	end

	for i = 1, 3 do
		local tip = forks[i].t
		local function newBeam(textured, w0, w1)
			local beam = Instance.new("Beam")
			if textured then
				beam.Texture = G.beam
				beam.TextureMode = Enum.TextureMode.Stretch
				beam.TextureLength = 1
				beam.TextureSpeed = 2.34375
			end
			beam.Color = ColorSequence.new(G.orange)
			beam.Transparency = NumberSequence.new(textured and 0 or 0.25)
			beam.LightEmission = 1
			beam.LightInfluence = 0
			beam.FaceCamera = true
			beam.Segments = 8
			beam.Width0 = w0
			beam.Width1 = w1
			beam.Attachment0 = tip
			beam.Attachment1 = muzzle
			beam.Enabled = false
			beam.Parent = tip
			table.insert(made, beam)
			return beam
		end
		fx.beams[i] = newBeam(true, 0.12, 0.3)
		fx.beams[i + 3] = newBeam(false, 0.07, 0.12)
	end
	local target = Instance.new("Part")
	target.Name = "HL_GravityTarget"
	target.Size = Vector3.new(0.1, 0.1, 0.1)
	target.Transparency = 1
	target.Anchored = true
	target.CanCollide, target.CanQuery, target.CanTouch = false, false, false
	target.Parent = fxFolder
	table.insert(made, target)
	fx.target = target
	local targetAtt = Instance.new("Attachment")
	targetAtt.Parent = target
	local old = Instance.new("Beam")
	old.Color = ColorSequence.new(G.orange)
	old.Transparency = NumberSequence.new(0.3)
	old.LightEmission = 1
	old.LightInfluence = 0
	old.FaceCamera = true
	old.Segments = 12
	old.Width0 = 0.18
	old.Width1 = 0.18
	old.Attachment0 = muzzle
	old.Attachment1 = targetAtt
	old.Enabled = false
	old.Parent = muzzle
	table.insert(made, old)
	fx.beams[7] = old
	return fx
end

local function ggPuntBeam(from, to)
	local p = GFX.punt
	if not p then
		local a0, a1 = Instance.new("Attachment"), Instance.new("Attachment")
		local beam = Instance.new("Beam")
		beam.Texture = CFG.GG.beam
		beam.TextureMode = Enum.TextureMode.Stretch
		beam.TextureLength = 1
		beam.LightEmission = 1
		beam.LightInfluence = 0
		beam.FaceCamera = true
		beam.Segments = 1
		beam.Width0 = 0.96
		beam.Width1 = 0.32
		beam.Color = ColorSequence.new(CFG.GG.orange)
		beam.Transparency = NumberSequence.new(0)
		beam.Attachment0, beam.Attachment1 = a0, a1
		beam.Enabled = false
		a0.Parent, a1.Parent, beam.Parent = workspace.Terrain, workspace.Terrain, workspace.Terrain
		p = {beam = beam, a0 = a0, a1 = a1, untilT = 0}
		GFX.punt = p
	end
	p.a0.WorldPosition, p.a1.WorldPosition = from, to
	p.untilT = os.clock() + 0.1
	p.beam.Enabled = true
end

function GFX.destroy()
	GFX.active = false
	local fx = GFX.fx
	GFX.fx = nil
	if fx then
		for _, inst in ipairs(fx.made) do inst:Destroy() end
	end
end

function GFX.stop()
	if not GFX.active then return end
	GFX.active = false
	local fx = GFX.fx
	if fx then
		ggSetHolding(fx, false, os.clock())
		fx.fadeAt = os.clock() + 0.45
	end
end

function GFX.start(part)
	GFX.destroy()
	local gun = gunHandles.gravity
	local gunPart = (gun and gun.Parent) and GFX.original(gun) or hrp
	GFX.fx = ggBuild(gunPart)
	GFX.active = true
	ggSetHolding(GFX.fx, true, os.clock())
end

function GFX.throw(targetPos)
	local fx = GFX.fx
	if not fx then return end
	local now = os.clock()
	fx.fadeAt = math.max(fx.fadeAt or 0, now + 0.45)
	ggPuntBeam(fx.muzzle.WorldPosition, targetPos)
end

function GFX.update()
	local now = os.clock()
	local p = GFX.punt
	if p and p.beam.Enabled and now > p.untilT then p.beam.Enabled = false end
	local fx = GFX.fx
	if not fx then return end

	if GFX.active then
		local part = selectedPart
		if not (part and part.Parent) then GFX.stop() end
	end
	if not fx.carrier.Parent or not fx.root.Parent or (not GFX.active and fx.fadeAt and now > fx.fadeAt) then
		GFX.destroy()
		return
	end
	if selectedPart and selectedPart.Parent then fx.target.CFrame = selectedPart.CFrame end
	if fx.root ~= hrp then
		fx.carrier.CFrame = getMuzzleCF(fx.root, {}, camera.CFrame.LookVector)
	else
		fx.carrier.CFrame = hrp.CFrame * CFrame.new(0.8, 0.3, -2.5)
	end

	local holding = fx.holding
	for i = 1, 6 do
		fx.glowS[i] = (0.05 + math.random() * 0.025) * 128
		fx.glowA[i] = math.random(24, 32)
	end
	for i = 1, 3 do
		fx.endS[i] = 3 + math.random() * 2
		fx.endA[i] = math.random(200, 255)
	end
	for i = 1, #fx.jitter do fx.jitter[i] = math.random() * 2 - 1 end

	for i, beam in ipairs(fx.beams) do
		if beam.Enabled ~= holding then beam.Enabled = holding end
		if holding then
			local j = (i - 1) % 3 + 1
			local amount = i == 7 and 0.15 or 0.4
			beam.CurveSize0 = fx.jitter[j * 2 - 1] * amount
			beam.CurveSize1 = fx.jitter[j * 2] * amount
		end
	end
end

local function applySpread(dir, spread)
	if spread <= 0 then return dir end
	local ang = math.random() * math.pi * 2
	local off = math.random() * spread
	return (CFrame.lookAt(Vector3.zero, dir) * CFrame.Angles(0, 0, ang) * CFrame.Angles(off, 0, 0)).LookVector
end

local function launchBullet(origin, target, dir)
	if not bulletHandle or not bulletHandle.Parent or gunBulletBusy or isShooting then return end
	gunBulletBusy = true
	coroutine.wrap(function()
		local startCF = CFrame.lookAt(origin, origin + dir)
		local endCF = CFrame.new(target) * (startCF - startCF.Position)

		unparkHandle(bulletHandle)
		bulletHandle.CFrame = startCF
		bulletHandle.AssemblyLinearVelocity = Vector3.zero
		bulletHandle.AssemblyAngularVelocity = Vector3.zero
		RunService.Heartbeat:Wait()
		RunService.Heartbeat:Wait()

		local arrived = false
		flyBullet(startCF, target, CFG.BULLET_SPEED[mode] or 650, function() arrived = true end)
		while not arrived do RunService.Heartbeat:Wait() end

		RunService.Heartbeat:Wait()
		wait()

		if bulletHandle.Parent and hrp and hrp.Parent then
			parkHandle(bulletHandle)
		end
		gunBulletBusy = false
	end)()
end

local function fireWeapon()
	local cfg = CFG.WEAPONS[mode]
	if not cfg or not aiming or sequence then return false end
	local handle = gunHandles[mode]
	if not (handle and handle.Parent) then return false end
	local t = clock()
	if t < nextShotTime then return false end
	nextShotTime = math.max(nextShotTime, t - 0.03) + cfg.Cooldown

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore = {char, fxFolder}
	if bulletHandle then table.insert(ignore, bulletHandle) end
	for _, w in ipairs(allWalls) do table.insert(ignore, w) end
	params.FilterDescendantsInstances = ignore

	local camCF = camera.CFrame
	local camHit = workspace:Raycast(camCF.Position, camCF.LookVector * cfg.Range, params)
	local aimPoint = camHit and camHit.Position or (camCF.Position + camCF.LookVector * cfg.Range)
	local muzzleCF = getMuzzleCF(handle, cfg, camCF.LookVector)
	local origin = muzzleCF.Position
	local toAim = aimPoint - origin
	local dir = (toAim.Magnitude > 0.5) and toAim.Unit or camCF.LookVector
	dir = applySpread(dir, cfg.Spread)

	local hit = workspace:Raycast(origin, dir * cfg.Range, params)
	local target = hit and hit.Position or (origin + dir * cfg.Range)

	muzzleEffect(CFrame.lookAt(origin, origin + dir), cfg)
	tracerEffect(origin, target, cfg)
	if hit then
		impactEffect(hit.Position, hit.Normal, hit.Instance, hit.Material, cfg)
	end
	playGunSound(mode, GFX.original(handle))
	launchBullet(origin, target, dir)

	if cfg.ShellDelay > 0 then
		task.delay(cfg.ShellDelay, function() ejectShell(handle, cfg) end)
	else
		ejectShell(handle, cfg)
	end

	recoil.x = math.min(recoil.x + cfg.RecoilKick, cfg.RecoilMax)

	if cfg.LockTime > 0 then
		shotLockUntil = t + cfg.LockTime
	end
	return true
end

local function actionFirePress()
	if not CFG.GUN_MODES[mode] then return end
	local cfg = CFG.WEAPONS[mode]
	firing = true
	fireWeapon()
	if cfg and not cfg.Auto then firing = false end
end

local function actionFireRelease()
	firing = false
end

local function updateRecoil(dt)
	dt = math.min(dt, 1 / 30)
	local cfg = CFG.WEAPONS[mode]
	local K = cfg and cfg.RecoilK or 100
	local D = cfg and cfg.RecoilD or 20
	recoil.v += (-K * recoil.x - D * recoil.v) * dt
	recoil.x += recoil.v * dt
	if math.abs(recoil.x) < 1e-4 and math.abs(recoil.v) < 1e-3 then
		recoil.x, recoil.v = 0, 0
	end
end

local function applyRecoil(c0)
	local cfg = CFG.WEAPONS[mode]
	if not (cfg and torsoPart and camera) or recoil.x == 0 then return c0 end
	local camCF = camera.CFrame
	local torsoRot = torsoPart.CFrame - torsoPart.CFrame.Position
	local rotWorld = CFrame.fromAxisAngle(camCF.RightVector, recoil.x)
	local rotLocal = torsoRot:Inverse() * rotWorld * torsoRot
	local pivot = c0.Position
	local result = cf(pivot) * rotLocal * (c0 - pivot)
	local ratio = math.min(recoil.x / cfg.RecoilKick, 2)
	local backDir = torsoRot:VectorToObjectSpace(camCF.LookVector)
	return cf(-backDir * (ratio * cfg.RecoilBack)) * result
end

local cloneBuilt = false
local buildClones
local UI = {want = "none", idx = 1, ragdoll = false}

local function getButton(name)
	return clones[name] or ContextActionService:GetButton(name)
end

local function setButtonVisible(actionName, visible)
	local btn = getButton(actionName)
	if btn and btn.Visible ~= visible then
		btn.Visible = visible
	end
end

local function setButtonActive(name, on)
	local btn = getButton(name)
	if not btn then return end
	btn.BackgroundColor3 = on and CFG.UI_GREEN or CFG.UI_DARK
	btn.BackgroundTransparency = on and 0.2 or 0.4
	local label = btn:FindFirstChildOfClass("TextLabel")
	if label then label.TextColor3 = on and CFG.UI_DARK or CFG.UI_GREEN end
	local icon = btn:FindFirstChildOfClass("ImageLabel")
	if icon then icon.ImageColor3 = on and CFG.UI_DARK or CFG.UI_GREEN end
end

function UI.shiftLock()
	HL_ENV.__HLShiftLock = not HL_ENV.__HLShiftLock
	setButtonActive("HL_ShiftLock", HL_ENV.__HLShiftLock)
	if not HL_ENV.__HLShiftLock then
		fpAutoRotateOriginal = true
		if savedMove then savedMove.AutoRotate = true end
	end
end

local function refreshButtons()
	buildClones()

	local gravity = mode == "gravity" and not sequence
	local toolgun = mode == "toolgun" and not sequence
	local gun = CFG.GUN_MODES[mode] == true and not sequence
	local menu = gravity and tkMenuOpen

	setButtonVisible("HL_Aim", toolgun or gun)
	setButtonActive("HL_Aim", aiming)
	setButtonVisible("HL_WallType", (toolgun or gravity) and not menu)
	setButtonVisible("HL_Telekinesis", gravity and not menu)
	for _, name in ipairs({"HL_RotX", "HL_RotY", "HL_RotZ", "HL_Closer", "HL_Farther", "HL_Anchor", "HL_TkBack"}) do
		setButtonVisible(name, menu)
	end
	setButtonVisible("HL_Heavy", mode == "crowbar" and not sequence and not UI.ragdoll)
	setButtonVisible("HL_Defend", mode == "firsts" and not sequence and not UI.ragdoll)
	UI.refreshFire()
end

function UI.refreshFire()
	local btn = clones["HL_Fire"]
	if not btn then return end
	local text
	local menu = mode == "gravity" and tkMenuOpen
	if mode ~= "none" and not sequence and not menu and not UI.ragdoll and not (UI.dance and UI.dance.active) then
		if mode == "crowbar" or mode == "firsts" then text = "Attack"
		elseif mode == "gravity" then text = selectedPart and "Drop" or "Grab"
		elseif mode == "toolgun" then text = aiming and "Build" or "Aim"
		elseif CFG.GUN_MODES[mode] then text = aiming and "Fire" or "Aim"
		elseif mode == "popcorn" then text = eating and "..." or "Eat"
		end
	end
	local visible = text ~= nil
	if btn.Visible ~= visible then btn.Visible = visible end
	if text and text ~= UI.fireText then
		UI.fireText = text
		local label = btn:FindFirstChildOfClass("TextLabel")
		if label then label.Text = text end
	end
end

function UI.select(delta)
	if UI.dance and UI.dance.active then return end
	if UI.ragdoll then return end
	UI.idx = (UI.idx - 1 + delta) % #CFG.TOOLS + 1
	UI.want = CFG.TOOLS[UI.idx]
	local plate = clones["HL_ToolPlate"]
	local label = plate and plate:FindFirstChildOfClass("TextLabel")
	if label then label.Text = CFG.TOOL_NAMES[UI.want] end
end

local RAG = {active = false, uis = game:GetService("UserInputService")}

do
	local V = Vector3.new
	local STEP, ITER = 1 / 120, 4
	local SIZE = {Torso = V(2, 2, 1), Head = V(1.2, 1.2, 1.2), ["Left Arm"] = V(1, 2, 1), ["Right Arm"] = V(1, 2, 1),
		["Left Leg"] = V(1, 2, 1), ["Right Leg"] = V(1, 2, 1)}
	local MASS = {Torso = 4, Head = 1.2, ["Left Arm"] = 2, ["Right Arm"] = 2, ["Left Leg"] = 2, ["Right Leg"] = 2}
	local SOCKETS = {
		{"Head", V(0, 1, 0), V(0, -0.5, 0), 35, 45},
		{"Left Arm", V(-1, 0.5, 0), V(0.5, 0.5, 0), 110, 80},
		{"Right Arm", V(1, 0.5, 0), V(-0.5, 0.5, 0), 110, 80},
		{"Left Leg", V(-1, -1, 0), V(-0.5, 1, 0), 70, 45},
		{"Right Leg", V(1, -1, 0), V(0.5, 1, 0), 70, 45},
	}

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true

	local function invInertia(b, v)
		local l = b.rot:VectorToObjectSpace(v)
		return b.rot:VectorToWorldSpace(V(l.X * b.invI.X, l.Y * b.invI.Y, l.Z * b.invI.Z))
	end

	local function rotate(b, w)
		local m = w.Magnitude
		if m > 1e-7 then b.rot = (CFrame.fromAxisAngle(w / m, math.min(m, 0.5)) * b.rot):Orthonormalize() end
	end

	local function weight(b, r, n)
		local rn = r:Cross(n)
		return b.invM + rn:Dot(invInertia(b, rn))
	end

	local function push(b, r, impulse)
		b.pos += impulse * b.invM
		rotate(b, invInertia(b, r:Cross(impulse)))
	end

	local function angular(a, b, axis, angle)
		local wa, wb = axis:Dot(invInertia(a, axis)), axis:Dot(invInertia(b, axis))
		local l = angle / (wa + wb)
		rotate(a, -invInertia(a, axis) * l)
		rotate(b, invInertia(b, axis) * l)
	end

	local function solveJoint(j, torso)
		local b = j.body
		local ra, rb = torso.rot:VectorToWorldSpace(j.anchor), b.rot:VectorToWorldSpace(j.localB)
		local err = (b.pos + rb) - (torso.pos + ra)
		local d = err.Magnitude
		if d > 1e-5 then
			local n = err / d
			local l = d / (weight(torso, ra, n) + weight(b, rb, n))
			push(torso, ra, n * l)
			push(b, rb, -n * l)
		end
		local upA, upB = torso.rot.UpVector, b.rot.UpVector
		local axis = upA:Cross(upB)
		local angle = math.atan2(axis.Magnitude, upA:Dot(upB))
		if angle > j.cone and axis.Magnitude > 1e-4 then
			angular(torso, b, axis.Unit, -(angle - j.cone))
		end
		local mid = torso.rot.UpVector + b.rot.UpVector
		if mid.Magnitude > 0.2 then
			mid = mid.Unit
			local x, y = torso.rot.RightVector, b.rot.RightVector
			x -= mid * x:Dot(mid)
			y -= mid * y:Dot(mid)
			if x.Magnitude > 0.1 and y.Magnitude > 0.1 then
				local t = math.atan2(x.Unit:Cross(y.Unit):Dot(mid), x.Unit:Dot(y.Unit))
				if math.abs(t) > j.twist then
					angular(torso, b, mid, -(t - math.sign(t) * j.twist))
				end
			end
		end
	end

	local function contact(b, localP)
		local r = b.rot:VectorToWorldSpace(localP)
		local p = b.pos + r
		local before = b.prevPos + b.prevRot:VectorToWorldSpace(localP)
		local hit = workspace:Raycast(b.pos, r, params)
		if not hit and (p - before).Magnitude > 0.05 then hit = workspace:Raycast(before, p - before, params) end
		if not hit then return end
		local n = hit.Normal
		local depth = (hit.Position - p):Dot(n)
		if depth <= 0 then return end
		push(b, r, n * (depth / weight(b, r, n)))
		b.grounded = b.grounded or n.Y > 0.5
		r = b.rot:VectorToWorldSpace(localP)
		local slide = (b.pos + r) - before
		slide -= n * slide:Dot(n)
		local m = slide.Magnitude
		if m > 1e-5 then
			local t = slide / m
			local amount = math.min(m, depth * 1.0 + 0.002)
			push(b, r, -t * (amount / weight(b, r, t)))
		end
	end

	local function integrate()
		local bodies = RAG.bodies
		local g = V(0, -workspace.Gravity, 0)
		for _, b in ipairs(bodies) do
			b.prevPos, b.prevRot = b.pos, b.rot
			b.v += g * STEP
			b.pos += b.v * STEP
			rotate(b, b.w * STEP)
			b.grounded = false
		end
		for _, b in ipairs(bodies) do
			local move = b.pos - b.prevPos
			if move.Magnitude > 1e-4 then
				local hit = workspace:Raycast(b.prevPos, move + move.Unit * 0.4, params)
				if hit then
					local depth = 0.4 - (b.pos - hit.Position):Dot(hit.Normal)
					if depth > 0 then b.pos += hit.Normal * depth end
				end
			end
		end
		local torso = bodies[1]
		for _, j in ipairs(RAG.joints) do
			j.anchor = j.anchor:Lerp(j.localA, 0.02)
			j.cone += (j.maxCone - j.cone) * 0.02
		end
		for _ = 1, ITER do
			for _, j in ipairs(RAG.joints) do solveJoint(j, torso) end
		end
		for _, b in ipairs(bodies) do
			for _, c in ipairs(b.corners) do contact(b, c) end
		end
		for _, j in ipairs(RAG.joints) do
			local b = j.body
			local tip = V(0, b.name == "Head" and 0.3 or -0.8, 0)
			local r = b.rot:VectorToWorldSpace(tip)
			local l = torso.rot:PointToObjectSpace(b.pos + r - torso.pos)
			local dx, dz = 1.35 - math.abs(l.X), 0.85 - math.abs(l.Z)
			if dx > 0 and dz > 0 and math.abs(l.Y) < 1 then
				local axis = dx < dz and V(l.X < 0 and -1 or 1, 0, 0) or V(0, 0, l.Z < 0 and -1 or 1)
				local n = torso.rot:VectorToWorldSpace(axis)
				push(b, r, n * (math.min(dx, dz) * 0.3 / weight(b, r, n)))
			end
		end
		for _, b in ipairs(bodies) do
			b.v = (b.pos - b.prevPos) / STEP * 0.999
			local a, c = b.prevRot, b.rot
			b.w = (a.XVector:Cross(c.XVector) + a.YVector:Cross(c.YVector) + a.ZVector:Cross(c.ZVector)) * (0.5 / STEP) * 0.996
			if b.v.Magnitude > 150 then b.v = b.v.Unit * 150 end
			if b.grounded and b.v.Magnitude < 0.3 and b.w.Magnitude < 0.3 then b.v, b.w = Vector3.zero, Vector3.zero end
		end
		for _, j in ipairs(RAG.joints) do
			j.body.w = j.body.w:Lerp(torso.w, 0.006)
		end
	end

	local function apply()
		local f = {}
		for _, b in ipairs(RAG.bodies) do f[b.name] = b.rot + b.pos end
		local T = f.Torso
		hrp.CFrame = T
		for _, m in ipairs(RAG.motorList) do
			if m:IsA("Motor6D") and m.Part1 then
				if m.Part1.Name == "Torso" then
					m.C0 = m.C1
				elseif f[m.Part1.Name] then
					m.C0 = T:Inverse() * f[m.Part1.Name] * m.C1
				end
			end
		end
	end

	local function newBody(name, cf, vel)
		local size, mass = SIZE[name], MASS[name]
		local h = size * 0.48
		local corners = {}
		for x = -1, 1, 2 do
			for y = -1, 1, 2 do
				for z = -1, 1, 2 do table.insert(corners, V(h.X * x, h.Y * y, h.Z * z)) end
			end
		end
		return {name = name, pos = cf.Position, rot = cf.Rotation, v = vel, w = Vector3.zero, invM = 1 / mass, corners = corners,
			invI = V(12 / (mass * (size.Y ^ 2 + size.Z ^ 2)), 12 / (mass * (size.X ^ 2 + size.Z ^ 2)), 12 / (mass * (size.X ^ 2 + size.Y ^ 2))),
			prevPos = cf.Position, prevRot = cf.Rotation, grounded = false}
	end

	function RAG.enable()
		local torsoPartV = hrp and char:FindFirstChild("Torso")
		if RAG.active or not torsoPartV then return end
		local vel = hrp.AssemblyLinearVelocity
		local torso = newBody("Torso", torsoPartV.CFrame, vel)
		torso.w = torso.rot.RightVector * -1.5
		RAG.bodies, RAG.joints = {torso}, {}
		RAG.stillTime, RAG.motorList = 0, {}
		for _, m in ipairs(char:GetDescendants()) do
			if m:IsA("Motor6D") then table.insert(RAG.motorList, m) end
		end
		for _, s in ipairs(SOCKETS) do
			local part = char:FindFirstChild(s[1])
			if part then
				local b = newBody(s[1], part.CFrame, vel)
				table.insert(RAG.bodies, b)
				local angle = math.acos(clamp(torso.rot.UpVector:Dot(b.rot.UpVector), -1, 1))
				local max = rad(s[4])
				table.insert(RAG.joints, {body = b, localA = s[2], localB = s[3],
					anchor = torsoPartV.CFrame:PointToObjectSpace(part.CFrame:PointToWorldSpace(s[3])),
					cone = math.max(angle, max), maxCone = max, twist = rad(s[5])})
			end
		end
		RAG.acc, RAG.charge, RAG.tDown, RAG.lastJump, RAG.grounded = 0, 0, false, 0, false
		HL_ENV.__HLRagdoll, HL_ENV.__HLJumpReq = true, false
		crouching = false
		RAG.active = true
	end

	local function impulse(v)
		for _, b in ipairs(RAG.bodies) do b.v += v end
	end

	function RAG.step(dt)
		local uis = RAG.uis
		params.FilterDescendantsInstances = HL_ENV.__HLIgnore or {player.Character}
		local dir = HL_ENV.__HLMoveDir or Vector3.zero
		local shift = uis:IsKeyDown(Enum.KeyCode.LeftShift)

		if HL_ENV.__HLJumpReq and RAG.grounded and clock() - RAG.lastJump > 0.4 then
			RAG.lastJump = clock()
			impulse(V(0, 35, 0))
		end
		HL_ENV.__HLJumpReq = false

		local tDown = uis:IsKeyDown(Enum.KeyCode.T)
		if tDown then RAG.charge = math.min(RAG.charge + dt * 200, 200) end
		if RAG.tDown and not tDown then
			if RAG.grounded then impulse((camera.CFrame.LookVector + V(0, 0.3, 0)) * RAG.charge) end
			RAG.charge = 0
		end
		RAG.tDown = tDown

		local still = dir.Magnitude < 0.05 and not tDown
		for _, b in ipairs(RAG.bodies) do
			still = still and b.v.Magnitude < 0.4 and b.w.Magnitude < 0.4
		end
		RAG.stillTime = still and (RAG.stillTime or 0) + dt or 0
		if RAG.stillTime > 0.7 then RAG.acc = 0 return apply() end
		RAG.acc = math.min(RAG.acc + dt, STEP * 4)
		while RAG.acc >= STEP do
			RAG.acc -= STEP
			if dir.Magnitude > 0.05 and RAG.grounded then
				RAG.bodies[1].v += dir * ((shift and 90 or 35) * STEP)
			end
			integrate()
			RAG.grounded = false
			for _, b in ipairs(RAG.bodies) do RAG.grounded = RAG.grounded or b.grounded end
		end

		local torso = RAG.bodies[1]
		if torso.pos.Y < workspace.FallenPartsDestroyHeight + 30 then
			local up = V(0, 60 - torso.pos.Y, 0)
			for _, b in ipairs(RAG.bodies) do b.pos += up; b.v = Vector3.zero end
		end
		apply()
	end

	function RAG.disable()
		if not RAG.active then return end
		RAG.active = false
		local torso = RAG.bodies[1]
		local T = torso.rot + torso.pos
		params.FilterDescendantsInstances = HL_ENV.__HLIgnore or {player.Character}
		local ground = workspace:Raycast(T.Position + V(0, 1, 0), V(0, -8, 0), params)
		local pos = ground and V(T.X, ground.Position.Y + 3, T.Z) or T.Position
		local look = V(T.LookVector.X, 0, T.LookVector.Z)
		if look.Magnitude < 0.01 then look = V(T.UpVector.X, 0, T.UpVector.Z) end
		if look.Magnitude < 0.01 then look = V(0, 0, -1) end
		hrp.CFrame = CFrame.lookAt(pos, pos + look.Unit)
		hrp.AssemblyLinearVelocity = Vector3.zero
		for _, item in ipairs(jointsList) do
			if item.Inst:IsA("Motor6D") then
				restoreOriginal(item)
				item.Smooth = item.Inst.C0
			end
		end
		HL_ENV.__HLRagdoll = false
		lastPose = nil
		resetLastUpdates()
	end
end

local function actionEquip(name)
	if RAG.active or mode ~= "none" or sequence then return end
	startEquip(name)
	refreshButtons()
end

local function actionEat()
	if RAG.active or mode ~= "popcorn" or sequence or eating then return end
	eating = {idx = 1, t0 = clock()}
	resetLastUpdates()
	refreshButtons()
end

local function actionUnequip()
	if RAG.active or mode == "none" or sequence or attacking or ST.heavy then return end
	startUnequip()
	refreshButtons()
end

local function actionAttack()
	if UI.dance and UI.dance.active then return end
	if RAG.active or sequence or attacking or ST.heavy or ST.defending then return end
	if mode == "crowbar" then
		ST.attackName = "crowbar"
	elseif mode == "firsts" then
		ST.attackName = "punch"
	else
		return
	end
	attacking = true
	attackPhase = 1
	attackTimer = clock()
	resetLastUpdates()
	refreshButtons()
end

function UI.heavyDown()
	if UI.dance and UI.dance.active then return end
	if RAG.active or mode ~= "crowbar" or sequence or attacking or ST.heavy then return end
	ST.heavy = {phase = 1, t0 = clock(), held = true}
	resetLastUpdates()
	refreshButtons()
end

function UI.heavyUp()
	if ST.heavy then ST.heavy.held = false end
end

function UI.defendDown()
	if UI.dance and UI.dance.active then return end
	if RAG.active or mode ~= "firsts" or sequence or attacking then return end
	ST.defending = true
	resetLastUpdates()
end

function UI.defendUp()
	if ST.defending then
		ST.defending = false
		resetLastUpdates()
	end
end

local function actionAim()
	if UI.dance and UI.dance.active then return end
	if RAG.active or not (mode == "toolgun" or CFG.GUN_MODES[mode]) or sequence then return end
	aiming = not aiming
	if not aiming then firing = false end
	if aiming and running then
		running = false
		setButtonActive("HL_Run", false)
	end
	resetLastUpdates()
	refreshButtons()
end

local function actionTelekinesis()
	if mode ~= "gravity" or sequence then return end
	tkMenuOpen = true
	refreshButtons()
end

local function actionTkBack()
	tkMenuOpen = false
	for k in pairs(tk) do tk[k] = false end
	refreshButtons()
end

local function actionRagdoll()
	if UI.dance then UI.dance.stop() end
	if RAG.active then
		RAG.disable()
	elseif not (sequence or attacking or ST.heavy) then
		RAG.enable()
	end
	UI.ragdoll = RAG.active
	setButtonActive("HL_Ragdoll", RAG.active)
	refreshButtons()
end

local function actionCrouch()
	if UI.dance and UI.dance.active then return end
	if RAG.active then return end
	crouching = not crouching
	if crouching and running then
		running = false
		setButtonActive("HL_Run", false)
	end
	setButtonActive("HL_Crouch", crouching)
	if humanoid and not moveLocked then humanoid.WalkSpeed = currentWalkSpeed() end
	resetLastUpdates()
end

local function actionRun()
	if UI.dance and UI.dance.active then return end
	if RAG.active or aiming then return end
	running = not running
	if running then
		crouching = false
		setButtonActive("HL_Crouch", false)
	end
	setButtonActive("HL_Run", running)
	if humanoid and not moveLocked then humanoid.WalkSpeed = currentWalkSpeed() end
	resetLastUpdates()
end

do
	local DANCE = {active = false, id = "rbxassetid://84658481455741"}
	UI.dance = DANCE

	local NAMES = {"LowerTorso", "UpperTorso", "Head", "LeftUpperArm", "LeftLowerArm", "RightUpperArm", "RightLowerArm",
		"LeftUpperLeg", "LeftLowerLeg", "RightUpperLeg", "RightLowerLeg", "LeftFoot", "RightFoot"}
	local WANTED = {}
	for _, n in ipairs(NAMES) do WANTED[n] = true end

	local function loadCurves(anim)
		local curves, length, found = {}, 0, false
		local function measure(curve)
			if curve:IsA("FloatCurve") or curve:IsA("RotationCurve") then
				for _, key in ipairs(curve:GetKeys()) do length = math.max(length, key.Time) end
			else
				for _, child in ipairs(curve:GetChildren()) do
					if child:IsA("FloatCurve") then measure(child) end
				end
			end
		end
		for _, folder in ipairs(anim:GetDescendants()) do
			if folder:IsA("Folder") and WANTED[folder.Name] then
				local position, rotation = folder:FindFirstChild("Position"), folder:FindFirstChild("Rotation")
				if position or rotation then
					curves[folder.Name] = {position = position, rotation = rotation}
					found = true
					if position then measure(position) end
					if rotation then measure(rotation) end
				end
			end
		end
		assert(found, "a CurveAnimation não tem curvas R15")
		DANCE.length = math.max(length, 1 / 30)
		return curves
	end

	local function sampleCurve(curve, time)
		local pos, rot = Vector3.zero, CFrame.identity
		if curve.position then
			local v = curve.position:GetValueAtTime(time)
			pos = Vector3.new(v[1] or 0, v[2] or 0, v[3] or 0)
		end
		local r = curve.rotation
		if r then
			if r:IsA("EulerRotationCurve") then
				local a = r:GetAnglesAtTime(time)
				if a[1] and a[2] and a[3] then
					rot = r:GetRotationAtTime(time)
				else
					rot = CFrame.fromEulerAngles(a[1] or 0, a[2] or 0, a[3] or 0, r.RotationOrder)
				end
			else
				rot = r:GetValueAtTime(time) or rot
			end
		end
		return CFrame.new(pos) * rot.Rotation
	end

	local function load()
		if DANCE.tracks or DANCE.curves then return true end
		local ok, result = pcall(function()
			local obj = game:GetObjects(DANCE.id)[1]
			if obj:IsA("Animation") then obj = game:GetObjects(obj.AnimationId)[1] end
			local curveAnim = obj:IsA("CurveAnimation") and obj or obj:FindFirstChildWhichIsA("CurveAnimation", true)
			if curveAnim then
				DANCE.curves = loadCurves(curveAnim)
				return nil
			end
			local seq = obj:IsA("KeyframeSequence") and obj or obj:FindFirstChildWhichIsA("KeyframeSequence", true)
			assert(seq, "nenhuma KeyframeSequence ou CurveAnimation (classe recebida: " .. obj.ClassName .. ")")
			local frames = seq:GetKeyframes()
			table.sort(frames, function(a, b) return a.Time < b.Time end)
			local tracks, length = {}, 0
			for _, key in ipairs(frames) do
				length = math.max(length, key.Time)
				for _, p in ipairs(key:GetDescendants()) do
					if p:IsA("Pose") and WANTED[p.Name] and p.Weight > 0 then
						tracks[p.Name] = tracks[p.Name] or {}
						table.insert(tracks[p.Name], {t = key.Time, cf = p.CFrame, style = p.EasingStyle.Name})
					end
				end
			end
			assert(next(tracks), "a animação não tem poses R15")
			DANCE.length = math.max(length, 1 / 30)
			return tracks
		end)
		if ok then DANCE.tracks = result else warn("[HL] emote: " .. tostring(result)) end
		return ok
	end

	local function sample(name, time)
		if DANCE.curves then
			local curve = DANCE.curves[name]
			return curve and sampleCurve(curve, time) or CFrame.identity
		end
		local track = DANCE.tracks[name]
		if not track then return CFrame.identity end
		local prev = track[1]
		for i = 2, #track do
			local nxt = track[i]
			if nxt.t >= time then
				if prev.style == "Constant" then return prev.cf end
				local a = clamp((time - prev.t) / math.max(nxt.t - prev.t, 1e-4), 0, 1)
				if prev.style == "Cubic" or prev.style == "CubicV2" then a = a * a * (3 - 2 * a) end
				return prev.cf:Lerp(nxt.cf, a)
			end
			prev = nxt
		end
		return prev.cf
	end

	local disabled = {}
	local function silence()
		for _, model in ipairs({char, player.Character}) do
			local animate = model:FindFirstChild("Animate")
			if animate and animate:IsA("LocalScript") and not animate.Disabled then
				animate.Disabled = true
				table.insert(disabled, animate)
			end
			local hum = model:FindFirstChildOfClass("Humanoid")
			local animator = hum and hum:FindFirstChildOfClass("Animator")
			if animator then
				pcall(function()
					for _, track in ipairs(animator:GetPlayingAnimationTracks()) do track:Stop(0) end
				end)
			end
			for _, d in ipairs(model:GetDescendants()) do
				if d:IsA("Motor6D") then d.Transform = CFrame.identity end
			end
		end
	end

	function DANCE.stop()
		if not DANCE.active then return end
		DANCE.active = false
		HL_ENV.__HLEmoteJoints = nil
		for _, animate in ipairs(disabled) do
			if animate.Parent then animate.Disabled = false end
		end
		table.clear(disabled)
		for _, item in ipairs(jointsList) do
			if item.Original and item.Inst:IsA("Motor6D") and item.Inst.Parent then
				item.Inst.C1 = item.Original.C1
				item.Smooth = item.Inst.C0
				item.Phys, item.LastUpdate = nil, 0
			end
		end
		lastPose = nil
		resetLastUpdates()
		setButtonActive("HL_Dance", false)
		refreshButtons()
	end

	function DANCE.toggle()
		if DANCE.active then return DANCE.stop() end
		if RAG.active or sequence or attacking or UI.busy() or not load() then return end
		aiming, firing, crouching, running, eating = false, false, false, false, nil
		tkMenuOpen = false
		releaseHeld()
		setButtonActive("HL_Run", false)
		setButtonActive("HL_Crouch", false)
		applyStructureForPose(POSES.idleNormal)
		lastPose = POSES.idleNormal
		for _, item in ipairs(jointsList) do
			local k = item.StateKey
			if k == "RootJoint" or k == "Neck" or k:find("Hip") or k:find("Shoulder") then restoreOriginal(item) end
		end
		for _, item in ipairs(jointsList) do
			local d = POSES.idleNormal[item.StateKey]
			if d and item.StateKey:sub(1, 4) == "Acc_" and item.Inst.Parent then
				item.Smooth = targetCFrame(d, clock())
				item.Inst.C0 = item.Smooth
			end
		end
		DANCE.t0, DANCE.active = clock(), true
		task.delay(1.5, function()
			if not (DANCE.active and torsoPart) then return end
			local real = player.Character
			for _, name in ipairs({"Left Leg", "Right Leg"}) do
				local leg = char:FindFirstChild(name)
				local other = real and real ~= char and real:FindFirstChild(name)
				if leg then
					print(("[HL] %s | rel. ao Torso: %s | original - virtual: %s"):format(name,
						tostring(torsoPart.CFrame:PointToObjectSpace(leg.Position)),
						other and tostring(other.Position - leg.Position) or "-"))
				end
			end
		end)
		setButtonActive("HL_Dance", true)
		refreshButtons()
	end

	function DANCE.step(dt, t)
		silence()
		local time = (t - DANCE.t0) % DANCE.length
		local lower = sample("LowerTorso", time)
		local function joint(parent, c0y, c1y, name, x)
			return parent * CFrame.new(x or 0, c0y, 0) * sample(name, time) * CFrame.new(0, -c1y, 0)
		end
		local lowerTorso = joint(CFrame.identity, -1, -0.2, "LowerTorso")
		local T = joint(lowerTorso, 0.2, -0.8, "UpperTorso") * CFrame.new(0, -0.2, 0)
		local upper = T.Rotation

		local function leg(side, x)
			local upperLeg = joint(lowerTorso, -0.2, 0.421, side .. "UpperLeg", x)
			local lowerLeg = joint(upperLeg, -0.401, 0.379, side .. "LowerLeg")
			if CFG.DANCE_LEG == "LowerLeg" then return lowerLeg * CFrame.new(0, 0.2, 0) end
			local foot = joint(lowerLeg, -0.547, 0.102, side .. "Foot")
			return foot * CFrame.new(0, 0.85, 0)
		end

		local function chain(base, a, b)
			return base * sample(a, time).Rotation * sample(b, time).Rotation
		end
		local function part(px, py, rot, ox, oy)
			return CFrame.new(T:PointToWorldSpace(Vector3.new(px, py, 0))) * rot * CFrame.new(ox, oy, 0)
		end
		local targets = {
			["Neck"] = part(0, 1, upper * sample("Head", time).Rotation, 0, 0.5),
			["Left Shoulder"] = part(-1, 0.5, chain(upper, "LeftUpperArm", "LeftLowerArm"), -0.5, -0.5),
			["Right Shoulder"] = part(1, 0.5, chain(upper, "RightUpperArm", "RightLowerArm"), 0.5, -0.5),
			["Left Hip"] = leg("Left", -0.5),
			["Right Hip"] = leg("Right", 0.5),
		}

		local alpha = 1 - math.exp(-dt * 20)
		for _, item in ipairs(jointsList) do
			local inst, k, orig = item.Inst, item.StateKey, item.Original
			local target = targets[k]
			if (k == "Left Hip" or k == "Right Hip") and torsoPart and inst.Parent and inst.Part0 ~= torsoPart then
				local current = inst.Part0.CFrame * inst.C0
				inst.Part0 = torsoPart
				inst.C0 = torsoPart.CFrame:ToObjectSpace(current)
			end
			if orig and inst.Parent and (target or k == "RootJoint") then
				local C1 = orig.C1
				local C0 = (k == "RootJoint") and (T * C1) or (T:Inverse() * target * C1)
				inst.C1 = inst.C1:Lerp(C1, alpha)
				inst.C0 = inst.C0:Lerp(C0, alpha)
			end
		end

		local ordered = {}
		for _, k in ipairs({"RootJoint", "Neck", "Left Shoulder", "Right Shoulder", "Left Hip", "Right Hip"}) do
			if itemsByKey[k] then table.insert(ordered, itemsByKey[k].Inst) end
		end
		HL_ENV.__HLEmoteJoints = ordered
	end
end

function UI.busy() return ST.heavy ~= nil or ST.defending end

do
	ContextActionService:UnbindAction("HL_DanceKey")
	local TextChatService = game:GetService("TextChatService")
	local env = (getgenv and getgenv()) or _G
	for _, c in ipairs(env.__HLDanceChat or {}) do c:Disconnect() end
	local connections = {}
	env.__HLDanceChat = connections

	local last = 0
	local function onText(text)
		text = string.lower(tostring(text)):gsub("^%s+", ""):gsub("%s+$", "")
		if not (text:match("^/e%s+dance%d?$") or text:match("^/emote%s+dance%d?$")) then return end
		if os.clock() - last < 0.5 then return end
		last = os.clock()
		task.defer(function()
			if not UI.dance.active then UI.dance.toggle() end
		end)
	end

	table.insert(connections, player.Chatted:Connect(onText))
	pcall(function()
		table.insert(connections, TextChatService.SendingMessage:Connect(function(message) onText(message.Text) end))
	end)
	pcall(function()
		for _, d in ipairs(TextChatService:GetDescendants()) do
			if d:IsA("TextChatCommand") and d.Name == "RBXEmoteCommand" then
				table.insert(connections, d.Triggered:Connect(function(_, text) onText(text) end))
			end
		end
	end)

	local controls
	pcall(function()
		controls = require(player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 5)):GetControls()
	end)
	function UI.dance.moving()
		if controls and controls:GetMoveVector().Magnitude > 0.1 then return true end
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		return hum ~= nil and hum.MoveDirection.Magnitude > 0.1
	end
end

ContextActionService:BindAction("HL_Crouch", function(_, state)
	if state == Enum.UserInputState.Begin then actionCrouch() end
end, false, Enum.KeyCode.C)
ContextActionService:BindAction("HL_Run", function(_, state)
	if state == Enum.UserInputState.Begin then actionRun() end
end, false, Enum.KeyCode.R)
ContextActionService:BindAction("HL_ShiftLock", function(_, state)
	if state == Enum.UserInputState.Begin then UI.shiftLock() end
end, false, Enum.KeyCode.LeftShift)
ContextActionService:BindAction("HL_Ragdoll", function(_, state)
	if state == Enum.UserInputState.Begin then actionRagdoll() end
end, false, Enum.KeyCode.Z)

ContextActionService:BindAction("HL_HeavyKey", function(_, state)
	if state == Enum.UserInputState.Begin then UI.heavyDown() elseif state == Enum.UserInputState.End then UI.heavyUp() end
end, false, Enum.KeyCode.F)
ContextActionService:BindAction("HL_DefendKey", function(_, state)
	if state == Enum.UserInputState.Begin then UI.defendDown() elseif state == Enum.UserInputState.End then UI.defendUp() end
end, false, Enum.KeyCode.G)

function UI.fireDown()
	if UI.dance and UI.dance.active then return end
	if RAG.active or sequence then return end
	if mode == "crowbar" or mode == "firsts" then
		actionAttack()
	elseif mode == "gravity" then
		toggleSelectObject()
	elseif mode == "popcorn" then
		actionEat()
	elseif mode == "toolgun" then
		if aiming then shootToolgun() else actionAim() end
	elseif CFG.GUN_MODES[mode] then
		if aiming then actionFirePress() else actionAim() end
	end
	refreshButtons()
end

function UI.fireUp()
	if CFG.GUN_MODES[mode] and aiming then actionFireRelease() end
end

local function isPointerInput(input)
	return input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
end

buildClones = function()
	if cloneBuilt then return end

	local parent
	if gethui then
		local ok, result = pcall(gethui)
		if ok then parent = result end
	end
	parent = parent or player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui")
	local old = parent:FindFirstChild("HL_Buttons")
	if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "HL_Buttons"
	gui.ResetOnSpawn = false
	local env = (getgenv and getgenv()) or _G
	env.__GarryGui = gui
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = 50
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	pcall(function() gui.OnTopOfCoreBlur = true end)
	gui.Parent = parent
	UI.gui = gui

	local holder = Instance.new("Frame")
	holder.Name = "HL_TouchButtons"
	holder.BackgroundTransparency = 1
	holder.Size = UDim2.fromScale(1, 1)
	holder.Visible = not UI.pc
	holder.Parent = gui

	local cross = Instance.new("Frame")
	cross.Name = "HL_Crosshair"
	cross.AnchorPoint = Vector2.new(0.5, 0.5)
	cross.Position = UDim2.fromScale(0.5, 0.5)
	cross.Size = UDim2.fromOffset(8, 8)
	cross.BackgroundColor3 = Color3.new(1, 1, 1)
	cross.BorderSizePixel = 0
	cross.Active = false
	cross.Visible = false
	Instance.new("UICorner", cross).CornerRadius = UDim.new(1, 0)
	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.new(0, 0, 0)
	stroke.Thickness = 1
	stroke.Parent = cross
	cross.Parent = gui
	UI.crosshair = cross

	local function make(name, text, anchor, pos, size, circle, onPress, onRelease, iconKey)
		local btn = Instance.new("TextButton")
		btn.Name = name
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.AnchorPoint = anchor
		btn.Position = pos
		btn.Size = size
		btn.BackgroundColor3 = CFG.UI_DARK
		btn.BackgroundTransparency = 0.4
		btn.BorderSizePixel = 0
		btn.Visible = false

		local corner = Instance.new("UICorner")
		corner.CornerRadius = circle and UDim.new(1, 0) or UDim.new(0, 12)
		corner.Parent = btn
		local stroke = Instance.new("UIStroke")
		stroke.Color = CFG.UI_GREEN
		stroke.Thickness = 2
		stroke.Transparency = 0.3
		stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		stroke.Parent = btn

		local iconId = iconKey and CFG.UI_ICONS[iconKey] or ""
		if iconId ~= "" then
			local icon = Instance.new("ImageLabel")
			icon.Name = "Icon"
			icon.BackgroundTransparency = 1
			icon.AnchorPoint = Vector2.new(0.5, 0.5)
			icon.Position = UDim2.fromScale(0.5, 0.5)
			icon.Size = UDim2.fromScale(0.62, 0.62)
			icon.Image = iconId
			icon.ImageColor3 = CFG.UI_GREEN
			icon.Parent = btn
		end

		local label = Instance.new("TextLabel")
		label.Name = "Label"
		label.BackgroundTransparency = 1
		label.Size = UDim2.fromScale(1, 1)
		label.Font = Enum.Font.GothamBold
		label.TextColor3 = CFG.UI_GREEN
		label.Text = text
		label.TextScaled = true
		label.TextTransparency = (iconId ~= "") and 1 or 0
		local pad = Instance.new("UIPadding")
		local p = UDim.new(circle and 0.2 or 0.1, 0)
		pad.PaddingLeft, pad.PaddingRight, pad.PaddingTop, pad.PaddingBottom = p, p, p, p
		pad.Parent = label
		local limit = Instance.new("UITextSizeConstraint")
		limit.MaxTextSize = circle and 18 or 16
		limit.MinTextSize = 8
		limit.Parent = label
		label.Parent = btn

		if onRelease then
			btn.InputBegan:Connect(function(input)
				if isPointerInput(input) then onPress() end
			end)
			btn.InputEnded:Connect(function(input)
				if isPointerInput(input) then onRelease() end
			end)
		elseif onPress then
			btn.Activated:Connect(onPress)
		end
		btn.Parent = holder
		clones[name] = btn
		return btn
	end

	local function arrow(name, dir, pos, onPress)
		local btn = Instance.new("TextButton")
		btn.Name = name
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.BackgroundTransparency = 1
		btn.AnchorPoint = Vector2.new(0.5, 0.5)
		btn.Position = pos
		btn.Size = UDim2.fromOffset(64, 64)
		local d = 22
		local clip = Instance.new("Frame")
		clip.BackgroundTransparency = 1
		clip.ClipsDescendants = true
		clip.AnchorPoint = Vector2.new(0.5, 0.5)
		clip.Position = UDim2.fromScale(0.5, 0.5)
		clip.Size = UDim2.fromOffset(d, d * 2)
		clip.Parent = btn
		local tri = Instance.new("Frame")
		tri.BorderSizePixel = 0
		tri.BackgroundColor3 = CFG.UI_GREEN
		tri.AnchorPoint = Vector2.new(0.5, 0.5)
		tri.Rotation = 45
		tri.Size = UDim2.fromOffset(d * 1.4142, d * 1.4142)
		tri.Position = UDim2.fromOffset(dir > 0 and 0 or d, d)
		tri.Parent = clip
		btn.Activated:Connect(onPress)
		btn.Parent = holder
		clones[name] = btn
	end

	local half = Vector2.new(0.5, 0.5)
	local circleSize = UDim2.fromOffset(62, 62)

	arrow("HL_ToolPrev", -1, UDim2.new(0.5, -125, 0.9, 0), function() UI.select(-1) end)
	make("HL_ToolPlate", CFG.TOOL_NAMES[UI.want], half, UDim2.new(0.5, 0, 0.9, 0), UDim2.fromOffset(170, 46), false)
	arrow("HL_ToolNext", 1, UDim2.new(0.5, 125, 0.9, 0), function() UI.select(1) end)
	clones["HL_ToolPrev"].Visible = true
	clones["HL_ToolPlate"].Visible = true
	clones["HL_ToolNext"].Visible = true

	make("HL_Fire", "Fire", half, UDim2.new(0.86, 0, 0.46, 0), UDim2.fromOffset(92, 92), true, UI.fireDown, UI.fireUp, "fire")
	make("HL_Heavy", "Heavy", half, UDim2.new(0.76, 0, 0.42, 0), circleSize, true, UI.heavyDown, UI.heavyUp)
	make("HL_Defend", "Defend", half, UDim2.new(0.76, 0, 0.42, 0), circleSize, true, UI.defendDown, UI.defendUp)
	make("HL_ShiftLock", "Shift Lock", half, UDim2.new(0.07, 0, 0.22, 0), circleSize, true, UI.shiftLock)
	clones["HL_ShiftLock"].Visible = true
	setButtonActive("HL_ShiftLock", HL_ENV.__HLShiftLock)
	make("HL_Aim", "Aim", half, UDim2.new(0.95, 0, 0.28, 0), UDim2.fromOffset(58, 58), true, actionAim, nil, "aim")
	make("HL_Crouch", "Crouch", half, UDim2.new(0.76, 0, 0.66, 0), circleSize, true, actionCrouch, nil, "crouch")
	make("HL_Run", "Run", half, UDim2.new(0.07, 0, 0.38, 0), circleSize, true, actionRun, nil, "run")
	make("HL_Ragdoll", "Ragdoll", half, UDim2.new(0.95, 0, 0.62, 0), circleSize, true, actionRagdoll, nil, "ragdoll")
	clones["HL_Crouch"].Visible = true
	clones["HL_Run"].Visible = true
	clones["HL_Ragdoll"].Visible = true

	local tl, rect = Vector2.zero, UDim2.fromOffset(112, 44)
	make("HL_Telekinesis", "Telekinesis", tl, UDim2.new(0.50, 0, 0.10, 0), rect, false, actionTelekinesis)
	make("HL_WallType", wallKind == "wall" and "Wall" or "Block", tl, UDim2.new(0.65, 0, 0.10, 0), rect, false, actionWallType)
	make("HL_RotX", "Rot X", tl, UDim2.new(0.50, 0, 0.1, 0), rect, false, function() tk.rotX = true end, function() tk.rotX = false end)
	make("HL_RotY", "Rot Y", tl, UDim2.new(0.65, 0, 0.1, 0), rect, false, function() tk.rotY = true end, function() tk.rotY = false end)
	make("HL_RotZ", "Rot Z", tl, UDim2.new(0.80, 0, 0.1, 0), rect, false, function() tk.rotZ = true end, function() tk.rotZ = false end)
	make("HL_Closer", "Closer", tl, UDim2.new(0.50, 0, 0.3, 0), rect, false, function() tk.closer = true end, function() tk.closer = false end)
	make("HL_Farther", "Farther", tl, UDim2.new(0.65, 0, 0.3, 0), rect, false, function() tk.farther = true end, function() tk.farther = false end)
	make("HL_Anchor", "Anchor", tl, UDim2.new(0.80, 0, 0.3, 0), rect, false, toggleAnchorWall)
	make("HL_TkBack", "Back", tl, UDim2.new(0.50, 0, 0.5, 0), rect, false, actionTkBack)

	cloneBuilt = true
end

game:GetService("UserInputService").InputEnded:Connect(function(input)
	if isPointerInput(input) then
		for k in pairs(tk) do tk[k] = false end
		firing = false
		UI.heavyUp()
		UI.defendUp()
	end
end)

do
	local uis = game:GetService("UserInputService")
	UI.pc = uis.KeyboardEnabled and uis.MouseEnabled

	if UI.pc then
		local K = Enum.KeyCode
		local numbers = {K.One, K.Two, K.Three, K.Four, K.Five, K.Six, K.Seven, K.Eight, K.Nine, K.Zero}
		local holds = {[K.H] = "rotX", [K.J] = "rotY", [K.K] = "rotZ", [K.N] = "closer", [K.M] = "farther"}
		local rightAt, rightPos

		local function alive()
			return UI.gui == nil or UI.gui.Parent ~= nil
		end

		uis.InputBegan:Connect(function(input, processed)
			if processed or not alive() or uis:GetFocusedTextBox() then return end
			local key = input.KeyCode

			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				UI.fireDown()
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
				rightAt, rightPos = clock(), uis:GetMouseLocation()
			elseif key == K.Q then
				UI.select(-1)
			elseif key == K.E then
				UI.select(1)
			elseif table.find(numbers, key) then
				local index = table.find(numbers, key)
				if CFG.TOOLS[index] then UI.select(index - UI.idx) end
			elseif key == K.X and mode == "gravity" then
				if tkMenuOpen then actionTkBack() else actionTelekinesis() end
			elseif key == K.Y and (mode == "toolgun" or mode == "gravity") then
				actionWallType()
			elseif key == K.V and mode == "gravity" then
				toggleAnchorWall()
			elseif holds[key] and tkMenuOpen then
				tk[holds[key]] = true
			end
		end)

		uis.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 then
				UI.fireUp()
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
				if alive() and rightAt and clock() - rightAt < 0.25 and (uis:GetMouseLocation() - rightPos).Magnitude < 8 then
					actionAim()
				end
				rightAt = nil
			elseif holds[input.KeyCode] then
				tk[holds[input.KeyCode]] = false
			end
		end)
	end
end

task.defer(function()
	for _ = 1, 50 do
		task.wait(0.1)
		refreshButtons()
		if cloneBuilt then break end
	end
end)

local crouchCache = {}
local function crouchVariant(base, moving, keepArms)
	local body = moving and POSES.crouchWalk or POSES.crouchIdle
	if not keepArms then return body end
	local perPose = crouchCache[base]
	if not perPose then perPose = {}; crouchCache[base] = perPose end
	local merged = perPose[moving and 2 or 1]
	if not merged then
		merged = mergeArms(body, base)
		perPose[moving and 2 or 1] = merged
	end
	return merged
end

local function poseRootCFrame(d)
	local b = d.Base
	return cf(b[1], b[2], b[3]) * angles(rad(b[4]), rad(b[5]), rad(b[6]))
end

local crouchSeqCache = {}
local function crouchSequencePose(pose, moving)
	local body = moving and POSES.crouchWalk or POSES.crouchIdle
	local per = crouchSeqCache[pose]
	if not per then per = {}; crouchSeqCache[pose] = per end
	if per[body] then return per[body] end
	local merged = {}
	for key, data in pairs(pose) do
		if isArmKey(key) then
			merged[key] = data
		elseif key == "RootJoint" then
			local c = poseRootCFrame(body.RootJoint) * poseRootCFrame(POSES.idleNormal.RootJoint):Inverse() * poseRootCFrame(data)
			local rx, ry, rz = c:ToEulerAnglesXYZ()
			local nd = {}
			for k, v in pairs(body.RootJoint) do nd[k] = v end
			nd.Base = {c.X, c.Y, c.Z, math.deg(rx), math.deg(ry), math.deg(rz)}
			if not moving then
				nd.Amp, nd.Speed, nd.Offset, nd.Wave = data.Amp, data.Speed, data.Offset, data.Wave
			end
			merged[key] = nd
		else
			merged[key] = body[key] or data
		end
	end
	per[body] = merged
	return merged
end

local function baseLocomotionPose(movingOverride)
	local speed = 0
	if hrp then
		local vel = hrp.AssemblyLinearVelocity
		speed = Vector3.new(vel.X, 0, vel.Z).Magnitude
	end
	local moving = speed > 0.5
	if movingOverride ~= nil then moving = movingOverride end

	if mode == "firsts" then
		if not UI.firstsWalk then UI.firstsWalk = mergeArms(POSES.walkNormal, POSES.firstsIdle); CFG.WALK_POSES[UI.firstsWalk] = true end
		return moving and UI.firstsWalk or POSES.firstsIdle
	elseif mode == "crowbar" then
		return moving and POSES.crowbarWalk or POSES.crowbarIdle
	elseif mode == "gravity" then
		return moving and POSES.gravityWalk or POSES.gravityIdle
	elseif mode == "toolgun" then
		if aiming then
			return moving and POSES.toolgunAimWalk or POSES.toolgunAim
		end
		return moving and POSES.toolgunWalk or POSES.toolgunIdle
	elseif mode == "sniper" then
		if aiming then
			return moving and POSES.sniperAimWalk or POSES.sniperAim
		end
		return moving and POSES.sniperWalk or POSES.sniperIdle
	elseif mode == "thompson" then
		if aiming then
			return moving and POSES.thompsonAimWalk or POSES.thompsonAim
		end
		return moving and POSES.thompsonWalk or POSES.thompsonIdle
	elseif mode == "deagle" then
		if aiming then
			return moving and POSES.deagleAimWalk or POSES.deagleAim
		end
		return moving and POSES.deagleWalk or POSES.deagleIdle
	elseif mode == "ak47" then
		if aiming then
			return moving and POSES.ak47AimWalk or POSES.ak47Aim
		end
		return moving and POSES.ak47Walk or POSES.ak47Idle
	elseif mode == "popcorn" then
		return moving and popcornWalk or POSES.popcornIdle
	end
	return moving and POSES.walkNormal or POSES.idleNormal
end

local runCache = {}
local function runVariant(walkPose)
	if walkPose == POSES.walkNormal then return POSES.runNormal end
	if CFG.RUN_VARIANT[walkPose] then return CFG.RUN_VARIANT[walkPose] end
	local merged = runCache[walkPose]
	if not merged then
		merged = mergeArms(POSES.runNormal, walkPose)
		runCache[walkPose] = merged
	end
	return merged
end

local function locomotionPose()
	if not crouching then
		local base = baseLocomotionPose(nil)
		if running and not aiming and CFG.WALK_POSES[base] then return runVariant(base) end
		return base
	end
	local speed = 0
	if hrp then
		local vel = hrp.AssemblyLinearVelocity
		speed = Vector3.new(vel.X, 0, vel.Z).Magnitude
	end
	local moving = speed > 0.5
	local base = baseLocomotionPose(moving and mode == "none")
	return crouchVariant(base, moving, mode ~= "none")
end

local attackCache = {}
local function attackPoseFor(name, base)
	local frame = POSES[name]
	local oldPhase = tonumber(name:match("^crowbarAttack(%d)$"))
	local per = attackCache[name]
	if not per then per = {}; attackCache[name] = per end
	local merged = per[base]
	if merged then return merged end
	if oldPhase then
		merged = mergeArms(base, frame)
		local d = CFG.ATTACK_ROOT_DELTA[oldPhase]
		if base.RootJoint and d then
			local c = poseRootCFrame(base.RootJoint) * cf(d[1], d[2], d[3]) * angles(rad(d[4]), rad(d[5]), rad(d[6]))
			local rx, ry, rz = c:ToEulerAnglesXYZ()
			local nd = {}
			for k, v in pairs(base.RootJoint) do nd[k] = v end
			nd.Base = {c.X, c.Y, c.Z, math.deg(rx), math.deg(ry), math.deg(rz)}
			merged.RootJoint = nd
		end
		per[base] = merged
		return merged
	end
	merged = mergeArms(base, {["Left Shoulder"] = frame["Left Shoulder"], ["Right Shoulder"] = frame["Right Shoulder"]})
	local c = poseRootCFrame(base.RootJoint) * poseRootCFrame(POSES.idleNormal.RootJoint):Inverse() * poseRootCFrame(frame.RootJoint)
	local rx, ry, rz = c:ToEulerAnglesXYZ()
	local nd = {}
	for k, v in pairs(base.RootJoint) do nd[k] = v end
	nd.Base = {c.X, c.Y, c.Z, math.deg(rx), math.deg(ry), math.deg(rz)}
	merged.RootJoint = nd
	per[base] = merged
	return merged
end

local airCache = {}
local function airPose(air, base)
	if mode == "none" then return air end
	if (mode == "toolgun" or mode == "deagle") and not aiming then
		local key = mode .. "Air"
		airCache[key] = airCache[key] or {}
		if not airCache[key][air] then
			local idle = POSES[mode .. "Idle"]
			airCache[key][air] = CFG.overlay(air, idle, POSES.idleNormal)
		end
		return airCache[key][air]
	end
	local per = airCache[air]
	if not per then per = {}; airCache[air] = per end
	if not per[base] then per[base] = mergeArms(air, base) end
	return per[base]
end

local function applyPose(pose, t, dt)
	local alpha = clamp(dt * 15 * (UI.lerpSpeed or 1), 0.05, 0.9)
	for _, item in ipairs(jointsList) do
		if item.StateKey ~= "Neck" then
			local d = pose[item.StateKey]
			if d and item.Inst.Parent then
				if (UI.dance and UI.dance.active) or d.FrameStep == 0 or t - item.LastUpdate >= d.FrameStep then
					item.LastUpdate = t
					local target = targetCFrame(d, t)
					if d.Phys and not (UI.dance and UI.dance.active) then target = applyPhysics(item, d, target, t) end
					item.Smooth = item.Smooth:Lerp(target, alpha)
				end
			end
		end
	end
end

local function updateAim(dt)
	local yawT, pitchT = 0, 0
	local active = (not sequence) and (mode == "crowbar" or mode == "firsts" or mode == "gravity" or ((mode == "toolgun" or CFG.GUN_MODES[mode]) and aiming))
	aimActiveNow = active

	if active then
		local lv = hrp.CFrame:VectorToObjectSpace(camera.CFrame.LookVector)
		local yaw = math.atan2(-lv.X, -lv.Z)
		local pitch = math.asin(clamp(lv.Y, -1, 1))
		local armExtends = (mode ~= "crowbar" and mode ~= "firsts")
		local maxYaw = armExtends and CFG.ARM_TOTAL_YAW or CFG.TORSO_MAX_YAW
		local maxPitch = armExtends and CFG.ARM_TOTAL_PITCH or CFG.TORSO_MAX_PITCH
		yawT = clamp(yaw, -maxYaw, maxYaw)
		pitchT = clamp(pitch, -maxPitch, maxPitch)
	end

	local a = 1 - math.exp(-dt * 20)
	totYaw += (yawT - totYaw) * a
	totPitch += (pitchT - totPitch) * a

	local tYaw = clamp(totYaw, -CFG.TORSO_MAX_YAW, CFG.TORSO_MAX_YAW)
	local tPitch = clamp(totPitch, -CFG.TORSO_MAX_PITCH, CFG.TORSO_MAX_PITCH)

	local R = angles(0, tYaw, 0) * angles(tPitch, 0, 0)
	local D = angles(0, totYaw, 0) * angles(totPitch, 0, 0)
	local E = R:Inverse() * D
	return R, E
end

local function writeJoints(R, E, dt)
	local rootItem = itemsByKey["RootJoint"]
	local T0 = rootItem and (rootItem.Smooth * rootItem.Inst.C1:Inverse()) or CFrame.identity
	local T0inv = T0:Inverse()

	local armFix = CFrame.identity
	local held = crouching and (mode ~= "none" or sequence) and not UI.wasAir
	UI.armK = (UI.armK or 0) + ((held and 1 or 0) - (UI.armK or 0)) * clamp(dt * 15, 0, 1)
	if rootItem and UI.armK > 0.001 then
		local c1inv = rootItem.Inst.C1:Inverse()
		local function torsoRot(d) return (poseRootCFrame(d) * c1inv).Rotation end
		local standing = (mode == "toolgun" and aiming) and POSES.toolgunAim or POSES.idleNormal
		local v = hrp.AssemblyLinearVelocity
		local body = Vector3.new(v.X, 0, v.Z).Magnitude > 0.5 and POSES.crouchWalk or POSES.crouchIdle
		local K = T0.Rotation:Inverse() * torsoRot(standing.RootJoint) * torsoRot(body.RootJoint):Inverse() * T0.Rotation
		armFix = CFrame.identity:Lerp(K, UI.armK)
	end
	local counter = T0inv * R:Inverse() * T0
	local extra = T0inv * E * T0
	local gunArmKey = (mode == "deagle") and "Left Shoulder" or "Right Shoulder"

	for _, item in ipairs(jointsList) do
		local inst = item.Inst
		local key = item.StateKey
		if inst.Parent and key ~= "Neck" then
			local pre = nil
			if key == "RootJoint" then
				pre = R
			elseif key == "Left Hip" or key == "Right Hip" then
				if inst.Part0 == torsoPart then pre = counter end
			elseif key == "Left Shoulder" or key == "Right Shoulder" then
				if inst.Part0 == torsoPart then
					if mode == "crowbar" or mode == "firsts" then
					elseif mode == "gravity" and key == "Right Shoulder" then
						pre = extra
					elseif mode == "toolgun" and key == "Left Shoulder" then
						pre = extra
					elseif CFG.GUN_MODES[mode] and key == gunArmKey then
						pre = extra
					end
				end
			end
			local c0 = pre and (pre * item.Smooth) or item.Smooth
			if key == gunArmKey and CFG.GUN_MODES[mode] and not sequence and inst.Part0 == torsoPart then
				c0 = applyRecoil(c0)
			end
			if (key == "Left Shoulder" or key == "Right Shoulder") and inst.Part0 == torsoPart then
				local socket = Vector3.new(key == "Left Shoulder" and -1 or 1, 0.5, 0)
				c0 = cf(socket) * armFix * cf(-socket) * c0
			end
			inst.C0 = c0
		end
	end
end

CFG.feetStep = (function()
	local F, V = CFG.FOOT, Vector3.new
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.RespectCanCollide = true
	local feet = {["Left Hip"] = {socket = V(-0.5, -1, 0)}, ["Right Hip"] = {socket = V(0.5, -1, 0)}}
	local legDir, drop, lastT = V(0, 0, -1), 0, 0

	local function reset()
		for _, f in pairs(feet) do
			f.pos, f.step, f.air, f.w, f.lock, f.progress, f.stance, f.weight = nil, nil, nil, 0, nil, nil, false, 0
		end
		drop = 0
	end
	reset()

	local function floorY() return hrp.Position.Y - hrp.Size.Y / 2 - 2 - (humanoid and humanoid.HipHeight or 0) end

	local function ground(p, h)
		local hit = workspace:Raycast(V(p.X, hrp.Position.Y + 0.5, p.Z), V(0, -6, 0), params)
		return V(p.X, (hit and hit.Position.Y or floorY()) + h, p.Z)
	end

	local function tipOf(c0, c1) return (c0 * c1:Inverse()):PointToWorldSpace(V(0, -1, 0)) end

	local function swingHip(c0, pivot, a, b, maxAngle, scale)
		local axis = a:Cross(b)
		if axis.Magnitude < 1e-4 then return c0 end
		local angle = math.min(math.atan2(axis.Magnitude, a:Dot(b)), maxAngle) * scale
		return cf(pivot) * CFrame.fromAxisAngle(axis.Unit, angle) * cf(-pivot) * c0
	end

	local function steer(c0, c1, neutral, pivot)
		local tip = tipOf(c0, c1)
		local delta = tip - neutral
		local swing = -delta.Z
		local target = tip + V(legDir.X * F.SIDE_STRIDE * swing, 0, legDir.Z * swing - delta.Z)
		return swingHip(c0, pivot, (tip - pivot).Unit, (target - pivot).Unit, math.pi, 1)
	end

	local function blend(f, c0, c1, pivot, moveDir, dt)
		local tip = tipOf(c0, c1)
		local floor = ground(hrp.CFrame:PointToWorldSpace(tip), 0)

		local progress = tip:Dot(hrp.CFrame:VectorToObjectSpace(moveDir))
		if f.progress then
			if progress < f.progress - 0.003 then f.stance = true
			elseif progress > f.progress + 0.003 then f.stance = false end
		end
		f.progress = progress

		if f.stance then
			f.lock = f.lock or floor
			if (f.lock - floor).Magnitude > F.LOCK_BREAK then f.lock = floor end
		end
		f.weight = f.weight + ((f.stance and 1 or 0) - f.weight) * clamp(dt * 12, 0, 1)

		if f.lock and f.weight > 0.01 then
			local goal = hrp.CFrame:PointToObjectSpace(f.lock)
			c0 = swingHip(c0, pivot, (tip - pivot).Unit, (goal - pivot).Unit, rad(F.PLANT_MAX), F.PLANT_BLEND * f.weight)
		end
		if not f.stance and f.weight < 0.05 then f.lock = nil end

		local after = hrp.CFrame:PointToWorldSpace(tipOf(c0, c1))
		local under = ground(after, 0).Y - after.Y
		if under > 0 then c0 = cf(0, math.min(under, 0.5), 0) * c0 end
		return c0
	end

	local function plant(f, c0, c1, neutral, stepping, dt)
		local h = clamp(neutral.Y + (hrp.Position.Y - floorY()), 0, 1.2)
		local want = ground(hrp.CFrame:PointToWorldSpace(neutral), h)
		if not f.pos or (f.pos - want).Magnitude > 5 then f.pos, f.step = want, nil end
		f.air = Vector3.zero
		if not f.step and not stepping and V(want.X - f.pos.X, 0, want.Z - f.pos.Z).Magnitude > F.STEP_DISTANCE then
			f.step = {t = 0, from = f.pos}
		end
		if f.step then
			f.step.t = f.step.t + dt / F.STEP_TIME
			local u = clamp(f.step.t, 0, 1)
			f.pos = f.step.from:Lerp(want, u * u * (3 - 2 * u))
			f.air = V(0, math.sin(math.pi * u) * F.STEP_HEIGHT, 0)
			if u >= 1 then f.step = nil end
		else
			f.pos = V(f.pos.X, f.pos.Y + (ground(f.pos, h).Y - f.pos.Y) * clamp(dt * 15, 0, 1), f.pos.Z)
		end

		local pose = hrp.CFrame * c0 * c1:Inverse()
		local top = pose:PointToWorldSpace(V(0, 1, 0))
		local tip = f.pos + f.air
		if (top - tip).Magnitude < 0.1 then return c0 end
		local up, u = pose.UpVector, (top - tip).Unit
		local axis = up:Cross(u)
		local rot = pose.Rotation
		if axis.Magnitude > 1e-4 then
			rot = CFrame.fromAxisAngle(axis.Unit, math.atan2(axis.Magnitude, up:Dot(u))) * rot
		end
		f.w = math.min(f.w + dt * 10, 1)
		return c0:Lerp(hrp.CFrame:Inverse() * (rot + (tip + u)) * c1, f.w)
	end

	return function(pose, dt)
		local now = clock()
		if now - lastT > 0.2 then reset() end
		lastT = now
		local root = itemsByKey["RootJoint"]
		if not (F.ENABLED and root and torsoPart) or UI.wasAir or now < ST.landUntil then
			reset()
			return
		end

		local ignore = table.clone(HL_ENV.__HLIgnore or {player.Character})
		table.insert(ignore, char)
		params.FilterDescendantsInstances = ignore

		local vel = hrp.AssemblyLinearVelocity
		local flat = V(vel.X, 0, vel.Z)
		local gait = flat.Magnitude > 0.5
		if gait then
			legDir = legDir:Lerp(hrp.CFrame:VectorToObjectSpace(flat.Unit), clamp(dt * F.TURN_SMOOTH, 0, 1))
		end

		local low = 0
		for _, f in pairs(feet) do
			if f.pos and not f.step then low = math.min(low, f.pos.Y - floorY()) end
		end
		drop = drop + (clamp(low, -F.MAX_DROP, 0) - drop) * clamp(dt * 8, 0, 1)
		root.Inst.C0 = cf(0, drop, 0) * root.Inst.C0
		local torsoRel = root.Inst.C0 * root.Inst.C1:Inverse()

		local stepping = false
		for _, f in pairs(feet) do stepping = stepping or f.step ~= nil end

		for key, f in pairs(feet) do
			local item, data = itemsByKey[key], pose[key]
			if item and data and item.Inst.Part0 == hrp then
				local c0, c1 = cf(0, drop, 0) * item.Inst.C0, item.Inst.C1
				local neutral = tipOf(poseRootCFrame(data), c1)
				if gait then
					f.pos, f.step, f.w = nil, nil, 0
					local pivot = torsoRel:PointToWorldSpace(f.socket)
					if F.DYNAMIC_WALK then c0 = steer(c0, c1, neutral, pivot) end
					c0 = blend(f, c0, c1, pivot, flat.Unit, dt)
				else
					f.lock, f.progress, f.stance, f.weight = nil, nil, false, 0
					c0 = plant(f, c0, c1, neutral, stepping, dt)
					stepping = stepping or f.step ~= nil
				end
				item.Inst.C0 = c0
			else
				f.pos, f.step, f.w, f.lock, f.progress, f.weight = nil, nil, 0, nil, nil, 0
			end
		end
	end
end)()

local function updateHead(dt)
	local neckItem, rootItem = itemsByKey["Neck"], itemsByKey["RootJoint"]
	if not (neckItem and rootItem and neckItem.Inst.Parent and rootItem.Inst.Parent) then return end
	local neck, root = neckItem.Inst, rootItem.Inst

	local torsoCF = hrp.CFrame * root.C0 * root.C1:Inverse()
	local lv = torsoCF:VectorToObjectSpace(camera.CFrame.LookVector)
	local yaw = clamp(math.atan2(-lv.X, -lv.Z), -CFG.HEAD_MAX_YAW, CFG.HEAD_MAX_YAW)
	local pitch = clamp(math.asin(clamp(lv.Y, -1, 1)), -CFG.HEAD_MAX_PITCH, CFG.HEAD_MAX_PITCH)

	local a = 1 - math.exp(-dt * 25)
	headYaw += (yaw - headYaw) * a
	headPitch += (pitch - headPitch) * a

	local c1Rot = neck.C1 - neck.C1.Position
	neck.C0 = cf(0, 1, 0) * angles(0, headYaw, 0) * angles(headPitch, 0, 0) * c1Rot
end

CFG.FP_ENTER_DIST, CFG.FP_EXIT_DIST = 1.0, 1.6
CFG.FP_HIDE_PARTS = {"Head", "Torso", "Left Leg", "Right Leg"}
CFG.FP_KEEP_PARTS = {"Left Arm", "Right Arm"}
CFG.FP_LIMB_TRANSPARENCY = {Arm = 0, Torso = 0, Leg = 0}
CFG.FP_MIN_HORIZONTAL = 0.25
CFG.FP_TURN_SPEED = 30

local fpSaved = {}
local fpKeepParts = {}
local fpNextScan = 0

local keepMeshIds = {
	[CFG.BULLET_MESH_ID] = true,
	[CFG.WALL_MESH_ID] = true,
	[CFG.BLOCK_MESH_ID] = true,
	[CFG.SNIPER_MESH_ID] = true,
	[CFG.THOMPSON_MESH_ID] = true,
	[CFG.DEAGLE_MESH_ID] = true,
	[CFG.AK47_MESH_ID] = true,
}
for key in pairs(POSES.idleNormal) do
	local id = key:match("^Acc_(%d+)")
	if id and not CFG.AVATAR_ACC[key] then keepMeshIds[id] = true end
end

local function fpIsScriptAccessory(accessory)
	local handle = accessory:FindFirstChild("Handle")
	if not handle then return false end
	return keepMeshIds[getMeshId(handle)] == true
end

local function fpHide(inst)
	if fpSaved[inst] == nil then fpSaved[inst] = inst.Transparency end
	inst.Transparency = 1
end

local function fpScan()
	table.clear(fpKeepParts)
	for _, name in ipairs(CFG.FP_HIDE_PARTS) do
		local part = char:FindFirstChild(name)
		if part and part:IsA("BasePart") then
			fpHide(part)
			for _, child in ipairs(part:GetChildren()) do
				if child:IsA("Decal") then fpHide(child) end
			end
		end
	end
	for _, name in ipairs(CFG.FP_KEEP_PARTS) do
		local part = char:FindFirstChild(name)
		if part and part:IsA("BasePart") then table.insert(fpKeepParts, part) end
	end
	for _, accessory in ipairs(char:GetChildren()) do
		if accessory:IsA("Accessory") then
			local keep = fpIsScriptAccessory(accessory)
			for _, d in ipairs(accessory:GetDescendants()) do
				if d:IsA("BasePart") then
					if keep then table.insert(fpKeepParts, d) else fpHide(d) end
				elseif d:IsA("Decal") and not keep then
					fpHide(d)
				end
			end
		end
	end
end

local function fpRestore()
	for inst, original in pairs(fpSaved) do
		if inst.Parent then inst.Transparency = original end
	end
	table.clear(fpSaved)
	table.clear(fpKeepParts)
end

local function updateFirstPerson(dt, t)
	local headPart = char:FindFirstChild("Head")
	local dist = (camera.CFrame.Position - camera.Focus.Position).Magnitude
	local want = player.CameraMode == Enum.CameraMode.LockFirstPerson
		or (fpActive and dist < CFG.FP_EXIT_DIST)
		or dist < CFG.FP_ENTER_DIST
	if not (headPart and humanoid) then want = false end

	if want and not fpActive then
		fpActive = true
		callRequestInvisible(CFG.INVISIBLE_VALUE, keepMeshIds, CFG.FP_LIMB_TRANSPARENCY)
		fpAutoRotateOriginal = ((moveLocked and savedMove) and savedMove.AutoRotate) or humanoid.AutoRotate
		fpNextScan = 0
	elseif not want and fpActive then
		fpActive = false
		fpRestore()
		callRequestInvisible(0)
		HL_ENV.__HLSubject(nil)
		if moveLocked and savedMove then
			savedMove.AutoRotate = fpAutoRotateOriginal
		else
			humanoid.AutoRotate = fpAutoRotateOriginal
		end
		return
	end
	if not fpActive then return end

	HL_ENV.__HLSubject(headPart)
	humanoid.AutoRotate = false
	if t >= fpNextScan then
		fpNextScan = t + 0.5
		fpScan()
	end

	if not moveLocked then
		local lv = hrp.CFrame:VectorToObjectSpace(camera.CFrame.LookVector)
		local horizontal = math.sqrt(lv.X * lv.X + lv.Z * lv.Z)
		if horizontal > CFG.FP_MIN_HORIZONTAL then
			local yaw = math.atan2(-lv.X, -lv.Z)
			hrp.CFrame = hrp.CFrame * CFrame.Angles(0, yaw * (1 - math.exp(-dt * CFG.FP_TURN_SPEED)), 0)
		end
	end
end

pcall(function() RunService:UnbindFromRenderStep("HL_FirstPersonVisuals") end)
RunService:BindToRenderStep("HL_FirstPersonVisuals", Enum.RenderPriority.Camera.Value + 1, function()
	if not fpActive then return end
	for _, part in ipairs(fpKeepParts) do
		if part.Parent then part.LocalTransparencyModifier = 0 end
	end
end)

local popcornAttached = nil
local popcornWeldParent = nil

local function setPopcornAttached(attached)
	if popcornAttached == attached then return end
	popcornAttached = attached
	local item = itemsByKey[CFG.POPCORN_KEY]
	if not (item and popcornHandle and popcornHandle.Parent) then return end
	local weld, orig = item.Inst, item.Original
	if attached then
		unparkHandle(popcornHandle)
		weld.Part0, weld.Part1, weld.C0, weld.C1 = orig.Part0, orig.Part1, orig.C0, orig.C1
		weld.Parent = popcornWeldParent or popcornHandle
		lastPose = nil
		resetLastUpdates()
	else
		popcornWeldParent = popcornWeldParent or weld.Parent
		weld.Parent = nil
		popcornHandle.AssemblyLinearVelocity = Vector3.zero
		parkHandle(popcornHandle)
	end
end

local eatCache = {}
local function eatPose(frameIdx, basePose)
	local perFrame = eatCache[frameIdx]
	if not perFrame then perFrame = {}; eatCache[frameIdx] = perFrame end
	local merged = perFrame[basePose]
	if not merged then
		merged = mergeArms(basePose, popcornEatFrames[frameIdx])
		perFrame[basePose] = merged
	end
	return merged
end

UI.kick = StartRealisticCamera(char, humanoid, hrp, function() return crouching end)
RunService.RenderStepped:Connect(function(dt)
	local t = clock()
	camera = workspace.CurrentCamera or camera
	if not (camera and hrp and hrp.Parent) then return end

	if not RAG.active then
		setMoveLock(UI.dance.active or sequence ~= nil or ST.heavy ~= nil or t < shotLockUntil)
		if humanoid then
			humanoid.WalkSpeed = moveLocked and 0 or currentWalkSpeed()
		end
	end

	setPopcornAttached(mode == "popcorn" or (sequence ~= nil and sequence.finalMode == "popcorn"))
	if popcornAttached == false and popcornHandle then parkHandle(popcornHandle) end

	if bulletHandle then
		bulletHandle.AssemblyAngularVelocity = Vector3.zero
		if not isShooting and not gunBulletBusy then
			parkHandle(bulletHandle)
		else
			unparkHandle(bulletHandle)
			bulletHandle.AssemblyLinearVelocity = Vector3.zero
		end
	end
	for _, w in ipairs(allWalls) do
		if w ~= selectedPart then
			if not isShooting and not w.CanCollide and not w.Anchored then
				parkHandle(w)
			else
				unparkHandle(w)
			end
		end
	end

	if mode == "gravity" and selectedPart then
		updateHeldObject(dt)
	end
	GFX.update()
	if UI.crosshair then
		local m = mode
		UI.crosshair.Visible = (m == "toolgun" or m == "gravity" or m == "sniper" or m == "thompson" or m == "deagle" or m == "ak47" or HL_ENV.__HLShiftLock)
			and not RAG.active and not UI.dance.active and not sequence
	end

	updateRecoil(dt)
	if firing then
		local cfg = CFG.WEAPONS[mode]
		if cfg and cfg.Auto and aiming and not sequence then
			local n = 0
			while t >= nextShotTime and n < 3 do
				n += 1
				if not fireWeapon() then break end
			end
		else
			firing = false
		end
	end

	if RAG.active then
		RAG.step(dt)
		return
	end

	if UI.dance.active and UI.dance.moving() then
		UI.dance.stop()
	end
	if UI.dance.active then
		UI.refreshFire()
		UI.dance.step(dt, t)
		updateFirstPerson(dt, t)
		return
	end

	if not sequence and not attacking and not ST.heavy and not eating and mode ~= UI.want then
		if mode ~= "none" then startUnequip() else startEquip(UI.want) end
		refreshButtons()
	end
	UI.refreshFire()

	local pose
	local special = false

	if sequence then
		UI.lerpSpeed = 1
		local frame = sequence.frames[sequence.idx]
		pose = frame.pose
		special = true
		if t - sequence.t0 >= frame.dur then
			sequence.idx += 1
			if sequence.idx > #sequence.frames then
				mode = sequence.finalMode
				aiming = false
				sequence = nil
				lastPose = nil
				resetLastUpdates()
				refreshButtons()
			else
				sequence.t0 = t
				resetLastUpdates()
				pose = sequence.frames[sequence.idx].pose
			end
		end
	end

	if not sequence then
		UI.lerpSpeed = 1
		if mode ~= "firsts" then ST.defending = false end
		if attacking then
			local atk = CFG.ATTACKS[ST.attackName]
			if t - attackTimer >= (atk.times and atk.times[attackPhase] or atk.frameTime or CFG.FRAME_TIME) then
				attackPhase += 1
				attackTimer = t
				resetLastUpdates()
				if attackPhase > #atk.frames then
					attacking = false
					attackPhase = 0
					refreshButtons()
				elseif attackPhase == #atk.frames and UI.kick then
					UI.kick(3)
				end
			end
		end
		if ST.heavy then
			if ST.heavy.phase == 1 and not ST.heavy.held and t - ST.heavy.t0 >= CFG.FRAME_TIME then
				ST.heavy.phase, ST.heavy.t0 = 2, t
				resetLastUpdates()
				if UI.kick then UI.kick(8) end
			elseif ST.heavy.phase == 2 and t - ST.heavy.t0 >= CFG.FRAME_TIME then
				ST.heavy = nil
				resetLastUpdates()
				refreshButtons()
			end
		end

		if ST.heavy then
			UI.lerpSpeed = CFG.ATTACKS.heavy.speed
			special = true
			pose = ST.heavy.phase == 1 and POSES.heavy1 or POSES.heavy2
		else
			special = false
			pose = locomotionPose()
			local air, velY
			air, velY = HL_ENV.__HLAir == true, HL_ENV.__HLVelY or 0
			if air then
				UI.airSince = UI.airSince or t
				if velY > 0 or t - UI.airSince > 0.1 then
					UI.wasAir = true
					pose = airPose(velY > 0 and POSES.jump or POSES.fall, pose)
				end
			else
				UI.airSince = nil
				if UI.wasAir then UI.wasAir = false; ST.landUntil = t + 0.25 end
				if t < ST.landUntil then pose = airPose(POSES.land, pose) end
			end
			if attacking then
				local atk = CFG.ATTACKS[ST.attackName]
				UI.lerpSpeed = atk.speed
				pose = attackPoseFor(atk.frames[attackPhase], pose)
			elseif ST.defending then
				UI.lerpSpeed = CFG.ATTACKS.punch.speed
				local v = hrp.AssemblyLinearVelocity
				if not crouching and Vector3.new(v.X, 0, v.Z).Magnitude <= 0.5 then
					pose = POSES.defend
				else
					pose = attackPoseFor("defend", pose)
				end
			end
			if eating and mode == "popcorn" then
				if t - eating.t0 >= CFG.EAT_FRAME_TIME then
					eating.idx += 1
					eating.t0 = t
					resetLastUpdates()
					if eating.idx > #popcornEatFrames then
						eating = nil
						refreshButtons()
					end
				end
				if eating then pose = eatPose(eating.idx, pose) end
			end
		end
	end

	if special and crouching then
		local v = hrp.AssemblyLinearVelocity
		pose = crouchSequencePose(pose, Vector3.new(v.X, 0, v.Z).Magnitude > 0.5)
	end

	if pose ~= lastPose then
		applyStructureForPose(pose)
		lastPose = pose
	end

	applyPose(pose, t, dt)
	local R, E = updateAim(dt)
	writeJoints(R, E, dt)
	CFG.feetStep(pose, dt)
	updateHead(dt)
	updateFirstPerson(dt, t)
end)
end

GlobalEnv.__HLChar = non

StartFDless()

task.spawn(StartGarrysMod)
