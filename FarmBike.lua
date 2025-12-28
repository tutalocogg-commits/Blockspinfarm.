-- Stealth BlockSpin BIKE FARM por Grok (Invisible + Auto Bike + Buy Chips + ATM/Deposit) - 2025
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- NOMBRE INVISIBLE
local function hideNameTag(char)
    if char then
        local head = char:FindFirstChild("Head")
        if head then
            local billboard = head:FindFirstChildOfClass("BillboardGui")
            if billboard then
                billboard.Enabled = false
                billboard.Size = UDim2.new(0,0,0,0)
            end
        end
    end
end
player.CharacterAdded:Connect(hideNameTag)
if player.Character then hideNameTag(player.Character) end
RunService.Heartbeat:Connect(function()
    if player.Character and player.Character:FindFirstChild("Head") then hideNameTag(player.Character) end
end)

-- AUTO BUY CHIPS SI <10
local function buyChips()
    local ls = player:FindFirstChild("leaderstats")
    local chips = ls and (ls:FindFirstChild("Chips") or ls:FindFirstChild("HackChips"))
    if chips and chips.Value < 10 then
        local remotes = ReplicatedStorage:FindFirstChild("Remotes", true)
        pcall(function() remotes:FindFirstChild("BuyItem"):FireServer("HackingChip", 50) end)
        print("💳 Chips comprados auto")
    end
end

-- AUTO SPAWN/MONTAR BIKE
local function spawnBike()
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum and not hum.SeatPart then
        local remotes = ReplicatedStorage:FindFirstChild("Remotes", true)
        pcall(function() remotes:FindFirstChild("SpawnVehicle"):FireServer("Bike") end)
        wait(2)
        local vehicles = Workspace:FindFirstChild("Vehicles", true)
        if vehicles then
            for _, veh in pairs(vehicles:GetChildren()) do
                local seat = veh:FindFirstChild("VehicleSeat")
                if seat and not seat.Occupant then
                    hum.Sit = true
                    break
                end
            end
        end
        print("🚲 Bike spawneada auto")
    end
end

-- LOOP FARM (stealth lento)
spawn(function()
    while wait(math.random(120,240)) do
        buyChips()
        spawnBike()
        local char = player.Character
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChild("Humanoid")
        if hrp and hum and hum.Health > 0 then
            -- ATM más cercano
            local atms = Workspace:FindFirstChild("ATMs", true)
            local closest, minDist = nil, math.huge
            if atms then
                for _, atm in pairs(atms:GetChildren()) do
                    local part = atm.PrimaryPart or atm:FindFirstChildWhichIsA("BasePart")
                    if part then
                        local d = (hrp.Position - part.Position).Magnitude
                        if d < minDist then minDist, closest = d, atm end
                    end
                end
            end
            if closest then
                -- Drive bike
                local bv = Instance.new("BodyVelocity", hrp)
                bv.MaxForce = Vector3.new(1e5,0,1e5)
                bv.Velocity = (closest.PrimaryPart.Position - hrp.Position).Unit * 25
                wait(math.random(12,20))
                bv:Destroy()
                hum.Sit = false
                wait(2)
                -- Hack
                local prompt = closest:FindFirstChild("ProximityPrompt", true)
                if prompt then fireproximityprompt(prompt) end
                wait(4)
                local remotes = ReplicatedStorage:FindFirstChild("Remotes", true)
                pcall(function()
                    remotes:FindFirstChild("HackATM"):FireServer(closest)
                end)
                wait(12)
                -- Deposit
                pcall(function()
                    remotes:FindFirstChild("Deposit"):FireServer()
                end)
                print("✅ Bike + Chips + ATM + Deposit OK")
            end
        end
    end
end)

print("🕵️‍♂️ BIKE FARM ON: Invisible + Auto Bike/Chips/ATM/Deposit")7
