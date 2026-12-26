-- Run in Studio Play from the server or client command bar.
return function()
    local Critters = require(script.Parent.Critters)
    local Hatch = require(script.Parent.Hatch)
    local scratch = Instance.new("Folder")
    local counts = {}
    for i,info in ipairs(Critters.catalog) do
        local m,blink = Critters.build(i)
        assert(m.Name==info.name and m:GetPivot().Position.Magnitude<.001, "pivot")
        counts[i] = #m:GetChildren()
        for _,p in ipairs(m:GetChildren()) do
            assert(p.Anchored and not p.CanCollide and not p.CanTouch and not p.CanQuery, p.Name)
            assert(p:FindFirstChildOfClass("SpecialMesh").MeshType==Enum.MeshType.Sphere)
        end
        local height = m.Eye.Size.Y
        for _,scale in ipairs({.5,1,2.25}) do
            m:ScaleTo(scale)
            blink(true)
            assert(m.Eye.Size.Y<.08*scale,"blink")
            blink(false)
            assert(math.abs(m.Eye.Size.Y-height*scale)<.001,"restore eyes")
        end
        m:Destroy()
        for _,fps in ipairs({15,30,60,120}) do
            local view = Hatch.new(scratch,i)
            local phase
            for frame=0,2*fps do
                phase = view:draw(frame/fps,.23)
            end
            assert(phase=="Ready" and view.model.Name==info.name)
            assert(#scratch.Reveal:GetChildren()==1,"debris")
            assert(math.abs(view.model:GetScale()-1)<.001,"scale")
            view:destroy()
            assert(#scratch:GetChildren()==0,"cleanup")
        end
        for _,t in ipairs({0,.85,.94,1.21,1.72,3}) do
            local view = Hatch.new(scratch,i)
            view:draw(t,0)
            view:destroy()
            assert(#scratch:GetChildren()==0,"cancel")
        end
    end
    assert(Hatch.sample(.859).phase=="Warm up" and Hatch.sample(.86).phase=="Crack")
    assert(Hatch.sample(1.45).phase=="Land" and Hatch.sample(1.75).phase=="Ready")
    scratch:Destroy()
    return "PASS | parts "..table.concat(counts,", ").." | 16 hatches | 24 interruptions"
end
