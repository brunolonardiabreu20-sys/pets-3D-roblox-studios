--!nonstrict
-- The group portrait is local to this gallery. One plinth per character.
return function(collection)
    local group=Instance.new("Folder")
    group.Name="Lineup"
    local C,V,A=CFrame.new,Vector3.new,CFrame.Angles
    local function mount(name,x,y,z,angle,scale,halfWidth,color)
        local function slab(label,floor,height,r,tint)
            local p=Instance.new("Part")
            p.Name=name..label
            p.Shape=Enum.PartType.Block
            p.Material=Enum.Material.SmoothPlastic
            p.Color=Color3.fromHex(tint)
            p.Size=V(2*r,height,2*r)
            p.Anchored=true
            p.CanCollide=false
            p.CanQuery=false
            p.CanTouch=false
            p.CFrame=C(600+x,floor+height*.5,z)
            p.Parent=group
        end
        slab("Base",0,y-.22,halfWidth-.11,"282163")
        slab("Edge",y-.39,.196,halfWidth-.043,color)
        slab("Deck",y-.197,.197,halfWidth,"E0E9FF")
        local model=collection:WaitForChild(name):Clone()
        model:ScaleTo(scale)
        model:PivotTo(C(600+x,y,z)*A(0,angle,0))
        model.Parent=group
    end
    mount("Quartz",0,4.512,-3.27,-.049,.81,4.4,"AA83FF")
    mount("Bonsai",-11.83,3.79,-3.27,-.051,.69,5.35,"39ECEC")
    mount("Captain",11.83,3.79,-3.27,-.062,.968,4.98,"FF7587")
    mount("Miso",4.748,.647,7.72,-.344,.823,3.97,"FFAE57")
    mount("Turbo",-4.718,.648,7.72,.528,.766,4.355,"28ECFA")
    group.Parent=workspace
    return group
end
