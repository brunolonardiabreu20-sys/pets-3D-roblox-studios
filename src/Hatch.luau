-- The reveal is cosmetic. Pass an already chosen pet to the presentation.
local Hatch = {}
local Canvas = require(script.Parent.Canvas)
local Critters = require(script.Parent.Critters)
local part = Canvas.part
local V, C, A, hex = Vector3.new, CFrame.new, CFrame.Angles, Color3.fromHex
local function saturate(t) return math.clamp(t,0,1) end
function Hatch.sample(t)
    local peel = saturate((t-.86)/.54)
    local u = saturate((t-.93)/.52)
    local fall = saturate((t-1.33)/.36)
    local phase = if t < .86 then "Warm up" elseif t < 1.45 then "Crack" elseif t < 1.75 then "Land" else "Ready"
    return {
        phase = phase,
        rock = math.sin(t*14+t*t*13)*.23*saturate(t*3)*(1-peel),
        split = 1-(1-peel)^2,
        fade = saturate((peel-.33)*1.5),
        scale = math.max(.08, 1+2.45*(u-1)^3+1.45*(u-1)^2),
        lift = (1-(1-u)^2)*.88*(1-fall*fall)+.13*math.sin(math.pi*saturate((t-1.69)/.19)),
        glow = saturate((t-.86)/.72),
    }
end
function Hatch.new(parent, index)
    local info = Critters.catalog[index]
    local model, blink = Critters.build(index)
    local bin = Instance.new("Folder")
    bin.Name, bin.Parent = "Reveal", parent
    local shell = Instance.new("Model")
    shell.Name, shell.Parent = "Egg", bin
    local halves = {}
    for side=-1,1,2 do
        local half = Instance.new("Model")
        half.Name,half.Parent = side==-1 and "Bottom" or "Top", shell
        local function bead(name, color, cf, size)
            local p=part(half,name,cf,size,hex(color))
            Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
            return p
        end
        -- A shared equator hides the intersection of the two smooth caps.
        local w = side==1 and 2.29 or 2.42
        bead("Cap","FFF2D8",C(0,side*.36,0),V(w,2.38,w))
        if side==-1 then
            part(half,"Belt",C(0,-.05,0)*A(0,0,math.pi/2),V(.34,2.426,2.426),hex(info.trim),Enum.PartType.Cylinder)
            part(half,"Ribbon",C(0,-.05,0)*A(0,0,math.pi/2),V(.18,2.454,2.454),hex(info.mark),Enum.PartType.Cylinder)
        end
        for j=1,9 do
            local cf = A(0,j*math.pi*2/9+side*.25,0)*C(0,side*.626,w*.481)
            bead("Spot",info.body,cf,V(.305,.337,.133))
        end
        half.WorldPivot = C()
        halves[side]=half
    end
    local rays = {}
    for j=1,14 do
        rays[j]=part(bin,"Spark",C(),V(.119,.51,.119),hex(j%2==0 and info.mark or "FFF6B5"),nil,true)
    end
    local self = {model=model}
    function self:draw(t, yaw)
        local f = Hatch.sample(t)
        if shell then
            if f.split>=1 then
                shell:Destroy()
                shell=nil
                table.clear(halves)
            else
                local cf=C(0,1.57+.105*math.abs(f.rock),0)*A(0,yaw,f.rock)
                for s,half in pairs(halves) do
                    half:PivotTo(cf*C(s*f.split*2.11,f.split*(s==1 and 1.12 or .14),-.55*f.split)*A(0,0,-s*f.split*.9))
                    if f.fade>0 then
                        for _,p in ipairs(half:GetChildren()) do p.Transparency = f.fade end
                    end
                end
            end
        end
        for j,r in ipairs(rays) do
            local a = j*math.pi*2/#rays
            r.CFrame = C(0,1.6,-.76)*A(0,0,a+.28*f.glow)*C(0,1.08+f.glow*(1.56+.32*(j%2)),0)
            r.Transparency = f.glow==0 and 1 or f.glow^2
        end
        if f.glow==1 then
            for _,r in ipairs(rays) do r:Destroy() end
            table.clear(rays)
        end
        if t>=.93 then
            if not model.Parent then model.Parent = bin end
            if math.abs(model:GetScale()-f.scale)>.00001 then model:ScaleTo(f.scale) end
            model:PivotTo(C(0,f.lift+.075+.056*math.sin(t*3.4),0)*A(0,yaw+.1*math.sin(t*2),.035*math.sin(t*2.7)))
            blink(t%3.17<.106)
        end
        return f.phase
    end
    function self:destroy()
        model:Destroy()
        bin:Destroy()
    end
    return self
end
return Hatch
