local lib = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))
local Fluent = lib()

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

-- Teleport
local Sea1, Sea2, Sea3
SeaIslands = {}
if game.PlaceId == 85211729168715 then
    Sea1 = true
    SeaIslands = {"Pirate Base", "Marine Base", "Middle Town", "Jungle", "Pirate Village", "Desert", "Snow Island", "Skyland", "Prison", "Colosseum", "Fishman", "Magma", "Upper Skyland", "Fountain City"}
elseif game.PlaceId == 79091703265657 then
    Sea2 = true
    SeaIslands = {"Cafe", "Kingdom of Rose", "Graveyard", "Green Zone", "Snow Mountain", "Ice Island", "Fire Island", "Ghost Ship", "Ice Castle", "Forgotten Island"}
elseif game.PlaceId == 100117331123089 then
    Sea3 = true
    SeaIslands = {"Mansion", "Castle on the Sea", "Port", "Hydra Island 1", "Hydra Island 2", "Hydra Island 3", "Great Tree", "Pineapple Town", "Haunted Castle", "North Pole", "Cake Island", "Ice Cream Island", "Peanut Island", "Chocolate Island", "Tiki Outpost", "Submerged Island"}
end

local Islands = Tabs.Teleport:AddDropdown("Islands", {
    Title = "Choose Island",
    Values = SeaIslands,
    Multi = false,
    Default = "...",
})

local TweenButton = Tabs.Teleport:AddButton({
    Title = "Click to Teleport",
    Callback = function()
        print("tweening...")
    end
})
