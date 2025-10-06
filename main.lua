```lua
loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({
    Name = "Grow Garden Hub",
    LoadingTitle = "Grow Garden",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil
    }
})

-- 🐾 Pets Tab
local PetsTab = Window:CreateTab("Pets", "🐾")

PetsTab:CreateButton({
    Name = "Egg Randomizer",
    Callback = function()
        print("Randomizing Eggs (dummy script)")
    end
})

PetsTab:CreateToggle({
    Name = "ESP Egg",
    Callback = function(state)
        print("ESP Eggs:", state)
    end
})

PetsTab:CreateButton({
    Name = "Middle All Pets",
    Callback = function()
        for _,pet in pairs(workspace.Pets:GetChildren()) do
            if pet:IsA("Model") then
                pet:SetPrimaryPartCFrame(CFrame.new(0,5,0))
            end
        end
    end
})

-- 🌾 Farm Tab
local FarmTab = Window:CreateTab("Farm", "🌾")

FarmTab:CreateToggle({
    Name = "Auto Harvest All Plants",
    Callback = function(state)
getgenv().AutoHarvest = state
        while AutoHarvest do
            print("Harvesting plants...")
            wait(3)
        end
    end
})

FarmTab:CreateToggle({
    Name = "Auto Sell All Plants",
    Callback = function(state)
        getgenv().AutoSell = state
        while AutoSell do
            print("Selling plants...")
            wait(5)
        end
    end
})

-- 🛒 Shop Tab
local ShopTab = Window:CreateTab("Shop", "🛒")

ShopTab:CreateToggle({
    Name = "Auto Buy Seed",
    Callback = function(v)
        print("Buying Seed:", v)
    end
})

ShopTab:CreateToggle({
    Name = "Auto Buy Gear",
    Callback = function(v)
        print("Buying Gear:", v)
    end
})

ShopTab:CreateToggle({
    Name = "Auto Buy Cosmetic",
    Callback =  function(v)
        print("Buying Cosmetic:", v)
    end
})

ShopTab:CreateToggle({
    Name = "Auto Buy Event",
    Callback = function(v)
        print("Buying Event Items:", v)
    end
})

ShopTab:CreateToggle({
    Name = "Auto Buy Merchant Shop",
    Callback = function(v)
        print("Buying from Merchant Shop:", v)
    end
})
```
