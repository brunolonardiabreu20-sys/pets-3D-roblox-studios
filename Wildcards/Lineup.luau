--!nonstrict
-- The group portrait is local to this gallery. One plinth per character.
return function(collection)
    local group=Instance.new("Folder")
    group.Name="Lineup"
    local C,V,A=CFrame.new,Vector3.new,CFrame.Angles
    local function mount(name,x,y,z,angle,scale,radius,color)
        local function disc(label,floor,height,r,tint)
            local p=Instance.new("Part")
            p.Name=name..label
            p.Shape=Enum.PartType.Cylinder
            p.Material=Enum.Material.SmoothPlastic
            p.Color=Color3.fromHex(tint)
            p.Size=V(height,2*r,2*r)
            p.Anchored=true
            p.CanCollide=false
            p.CanQuery=false
            p.CanTouch=false
            p.CFrame=C(600+x,floor+height*.5,z)*A(0,0,math.pi*.5)
            p.Parent=group
        end
        disc("Base",0,y-.22,radius-.11,"282163")
        disc("Edge",y-.39,.196,radius-.043,color)
        disc("Deck",y-.197,.197,radius,"E0E9FF")
        local model=collection:WaitForChild(name):Clone()
        model:ScaleTo(scale)
        model:PivotTo(C(600+x,y,z)*A(0,angle,0))
        model.Parent=group
    end
    mount("Quartz",0,4.038,-3.27,-.049,.884,4.35,"AA83FF")
    mount("Bonsai",-10.975,2.96,-1.974,-.051,.716,5.59,"39ECEC")
    mount("Captain",11.211,2.96,-1.959,-.13,1.012,5.08,"FF7587")
    mount("Miso",4.632,.647,6.036,-.389,.897,3.89,"FFAE57")
    mount("Turbo",-4.412,.648,6.22,.644,.816,4.366,"28ECFA")
    group.Parent=workspace
    return group
end
