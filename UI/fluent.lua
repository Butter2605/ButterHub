local lib = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))
local Fluent = lib()


local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Window = Fluent:CreateWindow({
    Title = "Butter Hub",
    SubTitle = "by Butter2605",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = false,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.RightControl,
})

local Tabs = {
    Main = Window:AddTab({ Title = "Farm", Icon = "swords" }),
    Teleport = Window:AddTab({ Title = "Teleport", Icon = "car" }),
    Shop = Window:AddTab({ Title = "Shop", Icon = "shop" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" }),
}

-- ========== Tìm vị trí đảo ==========
local islands = {}

local function getPosition(obj)
    if obj:IsA("BasePart") then
        return obj.Position
    elseif obj:IsA("Model") then
        return obj:GetPivot().Position
    end
end

local function scanIslands()
    table.clear(islands)

    local origin = workspace:FindFirstChild("_WorldOrigin")
    local spawns = origin and origin:FindFirstChild("PlayerSpawns")
    if not spawns then
        warn("Không tìm thấy PlayerSpawns")
        return {}
    end

    -- Quét cả Pirates lẫn Marines (nếu có)
    for _, teamFolder in ipairs(spawns:GetChildren()) do
        for _, spawnpoint in ipairs(teamFolder:GetChildren()) do
            local pos = getPosition(spawnpoint)
            if pos and not islands[spawnpoint.Name] then
                islands[spawnpoint.Name] = pos
            end
        end
    end

    local names = {}
    for name in pairs(islands) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

-- ========== Tween ==========
local currentTween
local selectedIsland

local function Tween(pos)
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not (hum and hrp and hum.Health > 0) then return end

	-- Hủy tween cũ để không bị 2 tween đè nhau
	if currentTween then
		currentTween:Stop()
	end

    local targetCFrame = CFrame.new(pos)
	hum.Sit = false

	local speed = 180
	local startCF = hrp.CFrame
	local distance = (targetCFrame.Position - startCF.Position).Magnitude

	if distance < 1 then
		hrp.CFrame = targetCFrame
		return
	end

	local duration = distance / speed
	local elapsed = 0
	local finished = false
	local conn
	local controller = {}

	local function finish(reached)
		if finished then return end
		finished = true
		if conn then conn:Disconnect() end
		_G.NoClip = false
		if hrp and hrp.Parent then
			if reached then
				hrp.CFrame = targetCFrame
			end
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
		end
		if currentTween == controller then
			currentTween = nil
		end
	end

	function controller:Stop()
		finish(false)
	end

	currentTween = controller
	-- NoClip = true

	conn = RunService.Heartbeat:Connect(function(dt)
		if not hrp.Parent or hum.Health <= 0 then
			finish(false)
			return
		end

		elapsed += dt
		local alpha = math.min(elapsed / duration, 1)

		-- Di chuyển thẳng tới đích, không snap Y
		hrp.CFrame = startCF:Lerp(targetCFrame, alpha)

		-- Chặn trọng lực/quán tính gây rung
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero

		if alpha >= 1 then
			finish(true)
		end
	end)

	-- Giữ hành vi chờ tween xong như tween.Completed:Wait() cũ
	while not finished do
		RunService.Heartbeat:Wait()
	end

	return controller
end

-- Farms
local levelFarm, boneFarm, cakeFarm, isFarming

local farmType = Tabs.Main:AddDropdown("Farm Type", {
    Title = "Choose Farm",
    Values = {"Farm Level", "Farm Bone", "Farm Cake Prince"},
    Multi = false,
    Default = "Farm Level",
    Callback = function(value)
        if value == "Farm Level" then
            levelFarm = true
        elseif value == "Farm Bone" then
            boneFarm = true
        elseif value == "Farm Cake Prince" then
            cakeFarm = true
        end
        print("Mode Farm: ", value)
    end
})

local StartFarm = Tabs.Main:AddToggle("Start Farming", {
    Title = "Start Farming",
    Default = false,
    Callback = function(value)
        isFarming = value
        print("Farming: ", value)
    end
})

-- ========== UI Teleport ==========
local Islands = Tabs.Teleport:AddDropdown("Islands", {
    Title = "Choose Island",
    Values = scanIslands(),
    Multi = false,
    Default = nil,
})

Islands:OnChanged(function(value)
    selectedIsland = value
end)

Tabs.Teleport:AddButton({
    Title = "Refresh Islands",
    Callback = function()
        Islands:SetValues(scanIslands())
    end
})

Tabs.Teleport:AddButton({
    Title = "Click to Teleport",
    Callback = function()
        local pos = selectedIsland and islands[selectedIsland]
        if not pos then
            Fluent:Notify({
                Title = "Teleport",
                Content = "Hãy chọn một đảo trước!",
                Duration = 3,
            })
            return
        end
        print("Tweening to", selectedIsland, pos)
        Tween(pos)
    end
})

Tabs.Teleport:AddButton({
    Title = "Stop Tween",
    Callback = function()
        if currentTween then currentTween:Cancel() end
    end
})
