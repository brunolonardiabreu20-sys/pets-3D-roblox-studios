-- Run in the local client during Play. All measurements use disposable copies.
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local library=require(game.Players.LocalPlayer.PlayerScripts.Prism.Library)
local roster=game.ReplicatedStorage.Roster
local function vec(t) return V(t[1],t[2],t[3]) end
local function bind(m,spec)
    local nodes={Root=m}
    for _,child in m:GetDescendants() do
        if child:IsA("Model") then nodes[child.Name]=child end
    end
    local result={}
    for _,j in spec.joints do
        table.insert(result,{obj=assert(nodes[j[1]],j[1]),parent=assert(nodes[j[2]],j[2]),
            delta=vec(j[3]),angles=vec(j[4])*math.pi/180,shift=vec(j[5]),arc=vec(j[6])})
    end
    return result
end
local function pose(rig,t)
    for _,k in rig do
        local a=k.angles*t
        local p=k.delta+k.shift*t+k.arc*(4*t*(1-t))
        k.obj:PivotTo(k.parent:GetPivot()*C(p)*A(a.X,a.Y,a.Z))
    end
end

local beast=function(i,m,t)
    if i~=7 and i~=8 and i~=10 then return {} end
    assert(t>=-1e-5 and t<=1.00001,"pose outside A to B")
    local function group(n)
        return assert(m:FindFirstChild(n,true),n)
    end
    -- Test every part in its true orientation. A wedge's enclosing box is
    -- conservative, so a positive separation proves clearance for the wedge.
    local function boxes(g,direct)
        local list={}
        local parts=if direct then g:GetChildren() else g:GetDescendants()
        for _,p in parts do
            if p:IsA("BasePart") then
                local f=p.CFrame
                table.insert(list,{f.Position,f.XVector,f.YVector,f.ZVector,p.Size/2})
            end
        end
        assert(#list>0,g.Name)
        return list
    end
    local function radius(a,u)
        local h=a[5]
        return h.X*math.abs(a[2]:Dot(u))+h.Y*math.abs(a[3]:Dot(u))+h.Z*math.abs(a[4]:Dot(u))
    end
    local function separation(A,B)
        local minimum=math.huge
        for _,a in A do
            for _,b in B do
                local d=b[1]-a[1]
                -- Fifteen separating axes for two oriented boxes. The largest
                -- projected gap gives a lower bound on surface clearance.
                local function gap(u)
                    return math.abs(d:Dot(u))-radius(a,u)-radius(b,u)
                end
                local best=-math.huge
                for k=2,4 do
                    best=math.max(best,gap(a[k]),gap(b[k]))
                end
                if best>=minimum then continue end
                for k=2,4 do
                    for l=2,4 do
                        local u=a[k]:Cross(b[l])
                        if u.Magnitude>1e-5 then best=math.max(best,gap(u.Unit)) end
                    end
                end
                minimum=math.min(minimum,best)
            end
        end
        return minimum
    end
    if i==7 then
        local tail={}
        for j=1,5 do
            local link=boxes(group("Tail"..j),true)
            table.move(link,1,#link,#tail+1,tail)
        end
        return {tailGap=math.min(separation(tail,boxes(group("ClawL"))),
            separation(tail,boxes(group("ClawR"))))}
    elseif i==10 then
        return {headArmorGap=separation(boxes(group("Head")),boxes(group("Armor")))}
    end
    -- The moving tenon must retain its own pivot inside a fixed bearing.
    local function depth(p,pt)
        local v=p.CFrame:PointToObjectSpace(pt)
        local h=p.Size*.5
        return math.min(h.X-math.abs(v.X),h.Y-math.abs(v.Y),h.Z-math.abs(v.Z))
    end
    local inset,drift=math.huge,0
    for _,side in {"L","R"} do
        local wing=group("Wing"..side)
        local pivot=wing:GetPivot().Position
        local tenon=assert(wing:FindFirstChild("Dovetail",true),"Dovetail")
        local fixed=-math.huge
        for _,p in m:GetDescendants() do
            if p:IsA("BasePart") and p.Name=="Bearing" then
                fixed=math.max(fixed,depth(p,pivot))
            end
        end
        inset=math.min(inset,fixed,depth(tenon,pivot))
        drift=math.max(drift,(tenon.Position-pivot).Magnitude)
    end
    return {hingeInset=inset,hingeDrift=drift}
end

local results={}
for i,spec in library do
    local m=roster[spec.name]:Clone()
    m:PivotTo(C())
    local rig=bind(m,spec)
    local items={}
    local low=math.huge
    for _,part in m:GetDescendants() do
        if part:IsA("BasePart") then
            assert(part:IsA("WedgePart") or part:IsA("Part") and part.Shape==Enum.PartType.Block)
            assert(part.Anchored and not part.CanCollide and not part.CanQuery and not part.CanTouch)
            table.insert(items,part)
        end
    end
    assert(#items==spec.count and (i~=1 or #items<=30))
    local stats={}
    for j=0,24 do
        local t=j/24
        pose(rig,t)
        for key,val in beast(i,m,t) do
            stats[key]=if key=="hingeDrift" then math.max(stats[key] or 0,val) else math.min(stats[key] or 1e6,val)
        end
        for _,p in items do
            local w=p.CFrame
            local v=p.Size*V(w.XVector.Y,w.YVector.Y,w.ZVector.Y)
            local floor=w.Y-.5*(math.abs(v.X)+math.abs(v.Y)+math.abs(v.Z))
            if p:IsA("WedgePart") then
                floor=w.Y+.5*(math.min(-v.Y-v.Z,-v.Y+v.Z,v.Y+v.Z)-math.abs(v.X))
            end
            if floor<low then
                low=floor
                if floor<-.0004 then stats.lowPart=p.Name end
            end
            if i==9 and p.Name=="Inlay" then stats.counterTop=w.Y+p.Size.Y/2 end
            if i==12 and p.Name=="Knuckle" and j==24 then stats[p.Parent.Name]=floor end
        end
    end
    stats.ground=low
    stats.parts=#items
    results[spec.name]=stats
    m:Destroy()
end
return results
