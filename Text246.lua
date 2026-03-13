--------------------------------------------------
-- TOGGLE Weakest Dummy ESP
--------------------------------------------------
if getgenv().WEAKEST_ESP then
    getgenv().WEAKEST_ESP = false

    for _,v in ipairs(workspace:GetDescendants()) do
        if v.Name == "WeakestESP" and v:IsA("Highlight") then
            v:Destroy()
        end
    end

    return
end

getgenv().WEAKEST_ESP = true
--------------------------------------------------

local live = workspace:WaitForChild("Live")  

local function addESP(model)  
    if not getgenv().WEAKEST_ESP then return end
    if model.Name ~= "Weakest Dummy" then return end  
    if model:FindFirstChild("WeakestESP") then return end  

    local h = Instance.new("Highlight")  
    h.Name = "WeakestESP"  
    h.Adornee = model  
    h.FillTransparency = 1  
    h.OutlineTransparency = 0  
    h.OutlineColor = Color3.fromRGB(0,0,0)  
    h.Parent = model  
end  

local function check(obj)  
    if not getgenv().WEAKEST_ESP then return end

    if obj:IsA("Highlight") and obj.Name == "Highlight" then  
        local model = obj:FindFirstAncestorOfClass("Model")  

        if model and model.Name == "Weakest Dummy" then  
            obj:Destroy()  
            addESP(model)  
        end  
    end  

    if obj:IsA("Model") and obj.Name == "Weakest Dummy" then  
        addESP(obj)  
    end  
end  

-- revisar lo que ya existe  
for _,v in ipairs(live:GetDescendants()) do  
    check(v)  
end  

-- detectar cosas nuevas  
live.DescendantAdded:Connect(function(v)  
    task.defer(function()  
        if v and v.Parent then  
            check(v)  
        end  
    end)  
end)
