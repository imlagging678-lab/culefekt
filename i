local RunService = game:GetService("RunService")
local char = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")

local frequency = 0.03 
local lastSpawn = 0
local spawnRadius = 8 

RunService.Heartbeat:Connect(function()
    -- Kontrol falan yok, mermi her zaman aktif!
    if tick() - lastSpawn > frequency then
        lastSpawn = tick()

        local p = Instance.new("Part")
        p.Parent = game.Workspace.Terrain
        p.Anchored = true
        p.CanCollide = false
        p.Material = Enum.Material.Neon
        p.Color = Color3.fromRGB(255, 0, 0)
        p.Transparency = 0.4
        
        local mesh = Instance.new("SpecialMesh")
        mesh.MeshType = Enum.MeshType.Sphere
        mesh.Parent = p

        local rw = math.random(15, 30) / 10
        local rl = math.random(40, 70) / 10
        p.Size = Vector3.new(rw, 0.1, rl)

        -- Karakterin 1 stud altı ve geniş alan
        local offsetX = math.random(-spawnRadius, spawnRadius)
        local offsetZ = math.random(-spawnRadius, spawnRadius)
        
        p.CFrame = (hrp.CFrame * CFrame.new(offsetX, -3.2, offsetZ)) * CFrame.Angles(0, math.rad(math.random(0, 360)), 0)

        task.spawn(function()
            for i = 1, 15 do
                p.Transparency = p.Transparency + (1 - p.Transparency) * 0.2
                p.Size = p.Size + Vector3.new(0.2, 0, 0.2)
                task.wait(0.05)
            end
            p:Destroy()
        end)
    end
end)
