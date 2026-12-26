-- Authored facing +Z. Pivot at the floor between the paws.
-- Models have no scripts, constraints, physics or external asset IDs.
local Critters = {}
local V, C, A, hex = Vector3.new, CFrame.new, CFrame.Angles, Color3.fromHex
local ink, ivory, white, rose, honey = "231D3C", "FFF2D5", "FFFFFF", "FF9199", "FFB333"
Critters.catalog = {
    {name="Briar", species="Rabbit", body="57D9B6", trim="239F8B", mark="F88491"},
    {name="Sorbet", species="Axolotl", body="FFB5AC", trim="EE527E", mark="FFEE94"},
    {name="Cinder", species="Red panda", body="F77B38", trim="683749", mark="FFDB78"},
    {name="Vesper", species="Owl", body="8772EF", trim="533DA6", mark="78EEFF"},
}
function Critters.build(index)
    local info = assert(Critters.catalog[index], "Unknown pet")
    local m = Instance.new("Model")
    m.Name = info.name
    local body, trim, mark = info.body, info.trim, info.mark
    local function oval(name, color, x,y,z, w,h,d, roll, pitch)
        local p = Instance.new("Part")
        p.Name = name
        p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, false, false, false
        p.Material = Enum.Material.SmoothPlastic
        -- Sphere meshes preserve the independently authored widths and heights in Workspace.
        Instance.new("SpecialMesh",p).MeshType = Enum.MeshType.Sphere
        p.Size, p.Color = V(w,h,d), hex(color)
        p.CFrame = C(x,y,z)*A(math.rad(pitch or 0),0,math.rad(roll or 0))
        p.Parent = m
        return p
    end
    local y = ({1.34,1.04,1.33,1.32})[index]
    local eye = index==2 and .68 or .52
    local z = index==2 and .78 or .85
    local eyes = {}
    oval("Coat",body,0,.79,-.28,1.83,1.49,1.72)
    oval("Bib",ivory,0,.67,.42,1.27,1.07,.59)
    oval("Head",body,0,y,.07,index==2 and 2.64 or 2.17,index==2 and 1.37 or 1.84,1.74)
    if index==1 then
        oval("Cotton",ivory,-1.02,.67,-.82,.83,.83,.83)
        oval("Tuft",trim,.06,2.22,.16,.36,.73,.33,-48)
        oval("Tuft",body,-.12,2.23,.17,.28,.6,.3,56)
    elseif index==2 then
        oval("Tail",body,.77,.59,-1.18,1.82,.73,.73,15)
        oval("Tail curl",body,1.52,1.21,-1.48,.72,1.62,.58,-26)
        oval("Dorsal fin",trim,1.79,1.68,-1.46,.59,1.62,.46,-25)
        oval("Fin stripe",mark,1.84,1.87,-1.28,.22,.84,.21,-27)
        for j=-1,1 do oval("Freckle",trim,.22*j,1.47-.044*math.abs(j),.726,.149,.146,.119) end
    elseif index==3 then
        for j=0,12 do
            local a = j*.185
            local w=.61+.21*math.sin(math.pi*j/12)
            oval("Ring"..j,math.floor((j+1)/2)%2==0 and trim or body,-.58-.72*math.sin(a)-.06*j,.38+.65*(1-math.cos(a)),-.79,w,w,w)
        end
        oval("Snout",ivory,0,y-.17,.88,.96,.59,.33)
    else
        oval("Breast",ivory,0,.91,.6,1.51,1.27,.45)
        for j=-1,1 do
            oval("Chest marking",mark,j*.28,.57+.12*math.abs(j),.817,.15,.25,.072,j*29)
        end
    end
    for _,s in ipairs({-1,1}) do
        oval("Paw",index==4 and honey or index==3 and trim or ivory,s*.51,.23,.38,.56,.46,.69)
        if index==1 then
            local tilt = s==1 and -18 or 10
            oval("Ear",body,s*.65,2.51,0,.68,1.88,.52,tilt)
            oval("Velvet",mark,s*.66,2.61,.16,.42,1.39,.29,tilt)
            oval("Arm",trim,s*.84,.69,.22,.43,.68,.56,s*23)
        elseif index==2 then
            for j=-1,1 do
                local x, h = (j==0 and 1.49 or 1.36), y+j*.42
                local tilt = -s*(90-j*44)
                oval("Gill",trim,s*x,h,.04,.32,1.02,.31,tilt)
                oval("Gill spot",mark,s*(x+(j==0 and .31 or .22)),h+j*.21,.16,.15,.22,.14,tilt)
            end
        elseif index==3 then
            oval("Ear edge",ivory,s*.77,2.05,.04,.68,.93,.43,-s*29)
            oval("Ear",trim,s*.79,2.07,.17,.5,.69,.32,-s*29)
            oval("Mask","A74437",s*.56,y-.09,.748,.62,.81,.25,s*31)
            oval("Brow",ivory,s*.56,y+.37,.725,.46,.21,.21,-s*17)
            oval("Cheek",ivory,s*.88,y-.21,.51,.56,.36,.32,s*18)
            oval("Arm",trim,s*.86,.62,.31,.43,.59,.56,s*16)
        else
            oval("Ear tuft",trim,s*.72,2.01,0,.52,1.02,.51,-s*38)
            oval("Moon",ivory,s*.47,y+.1,.71,1.09,1.08,.41)
            oval("Iris",honey,s*.52,y+.07,.872,.68,.74,.22)
            oval("Wing",trim,s*1.11,1.02,-.07,.72,1.03,.74,-s*39)
            for j=1,3 do
                local x = 1.24+.106*j
                local h = .49+.27*j
                oval("Flight feather",j==3 and mark or j==2 and "AB9AFF" or body,s*x,h,.05,.322,.67+.143*j,.51,-s*(94-j*13))
            end
            z=1.012
        end
        local ey = y+(index==4 and .07 or .035)
        local height = index==4 and .55 or .435
        local pupil = oval("Eye",ink,s*eye,ey,z,height*.87,height,.19)
        local glint = oval("Catchlight",white,s*eye-.058,ey+.096,z+.081,.122,.122,.055)
        table.insert(eyes,{pupil,glint,height})
        if index<=2 then oval("Blush",index==1 and rose or trim,s*(eye+.185),y-.187,z-.063,.26,.118,.11) end
    end
    if index==4 then
        oval("Beak",honey,0,y-.163,1.02,.31,.4,.37,0,-27)
        oval("Crown",mark,0,2,.65,.24,.35,.15)
    else
        local snout = index==3 and 1.059 or index==2 and .924 or .955
        if index~=2 then oval("Nose",index==1 and rose or ink,0,y-.085,snout,.24,.164,.15) end
        for _,s in ipairs({-1,1}) do
            oval("Smile",ink,s*.091,y-.215,snout-.022,.22,.055,.094,s*21)
        end
    end
    m.WorldPivot = C()
    local last, oldScale
    local function blink(closed)
        if last==closed and oldScale==m:GetScale() then return end
        last, oldScale = closed, m:GetScale()
        for _,entry in ipairs(eyes) do
            local pupil,glint,h = table.unpack(entry)
            pupil.Size = m:GetScale() * V(h*.87,closed and .066 or h,.19)
            glint.Transparency = closed and 1 or 0
        end
    end
    return m, blink
end
return Critters
