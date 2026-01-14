-- [[ EZFISHING V88: FINAL HOUR EVENT SHOP BYPASS ]] --
local lp = game:GetService("Players").LocalPlayer
local RS = game:GetService("ReplicatedStorage")

-- 1. DRAGGABLE CYBER UI (PROFESSIONAL HACKER STYLE)
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "ZombieShopBypass"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 380, 0, 350)
main.Position = UDim2.new(0.5, -190, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
main.Active = true
main.Draggable = true -- BISA DI DRAG
local corner = Instance.new("UICorner", main)
local stroke = Instance.new("UIStroke", main)
stroke.Color = Color3.fromRGB(0, 255, 150)
stroke.Thickness = 2

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "CHRISTMAS SHOP BRUTE-FORCER"
title.TextColor3 = Color3.fromRGB(0, 255, 150)
title.Font = Enum.Font.GothamBold
title.BackgroundTransparency = 1

-- 2. THE BRUTE FORCE ENGINE
local function bruteForceClaim(itemName)
    print(">> ATTEMPTING FORCE CLAIM: " .. itemName)
    
    -- Mencari Remote yang berhubungan dengan Exchange/Shop
    local potentialRemotes = {
        RS:FindFirstChild("ExchangeReward", true),
        RS:FindFirstChild("ChristmasExchange", true),
        RS:FindFirstChild("GopayExchange", true),
        RS:FindFirstChild("RemoteEvent", true) -- Beberapa game menggunakan nama generik
    }

    for _, remote in pairs(potentialRemotes) do
        if remote then
            -- Mengerikan: Kita tembak 100 paket sekaligus untuk mencoba membobol delay server
            for i = 1, 100 do
                task.spawn(function()
                    if remote:IsA("RemoteEvent") then
                        remote:FireServer(itemName)
                        remote:FireServer("Exchange", itemName)
                    elseif remote:IsA("RemoteFunction") then
                        remote:InvokeServer(itemName)
                    end
                end)
            end
        end
    end
end

-- 3. ITEM BUTTONS (Berdasarkan Screenshot Kamu)
local function createItemBtn(name, pos, color)
    local btn = Instance.new("TextButton", main)
    btn.Size = UDim2.new(0, 340, 0, 45)
    btn.Position = pos
    btn.Text = "FORCE CLAIM: " .. name:upper()
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    Instance.new("UICorner", btn)
    
    btn.MouseButton1Click:Connect(function()
        btn.Text = "SENDING PACKETS..."
        bruteForceClaim(name)
        task.wait(1)
        btn.Text = "CLAIM SENT!"
    end)
end

-- List item dari screenshot
createItemBtn("Winter Line", UDim2.new(0, 20, 0, 50), Color3.fromRGB(0, 100, 255))
createItemBtn("Holiday Ribbon", UDim2.new(0, 20, 0, 110), Color3.fromRGB(200, 0, 50))
createItemBtn("Stardust Sparkle", UDim2.new(0, 20, 0, 170), Color3.fromRGB(100, 0, 200))
createItemBtn("Ice Dragon", UDim2.new(0, 20, 0, 230), Color3.fromRGB(0, 150, 100))

local closeBtn = Instance.new("TextButton", main)
closeBtn.Size = UDim2.new(0, 340, 0, 30)
closeBtn.Position = UDim2.new(0, 20, 0, 290)
closeBtn.Text = "CLOSE UI"
closeBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)