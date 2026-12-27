-- Run from the Client command bar in Play, once the dock is visible.
local P=require(game.ReplicatedStorage.BloomPets)
local gui=game.Players.LocalPlayer.PlayerGui.BloomBay
local function fire(...) gui.Control:Fire(...) end
local function waitFrames()
    for _=1,3 do game:GetService("RunService").Heartbeat:Wait() end
end
local function seek(t)
    fire("Seek",t)
    waitFrames()
    assert(math.abs(gui:GetAttribute("Seconds")-t)<.00001,"Pause or seek failed")
end
local result={}
for i,v in P.list do
    local spec=P.design(i)
    local start=P.pose(i,0)
    local low,peak,seam=100,-100,0
    local previous
    local delta=0
    for n=0,96 do
        local pose=P.pose(i,n/24)
        local minimum=100
        for _,a in spec do
            local cf=pose[a.group]*a.cf
            local r=a.size*.5
            local radius=Vector3.new(cf.XVector.Y*r.X,cf.YVector.Y*r.Y,cf.ZVector.Y*r.Z).Magnitude
            local y=cf.Y-radius
            assert(y==y and y>-10 and y<10,"Invalid height")
            minimum=math.min(minimum,y)
        end
        low,peak=math.min(low,minimum),math.max(peak,minimum)
        for key,group in pose do
            local origin={start[key]:GetComponents()}
            for k,x in {group:GetComponents()} do
                assert(math.abs(x)<20,"Invalid component")
                if n==96 then seam=math.max(seam,math.abs(x-origin[k])) end
            end
            if previous then delta=math.max(delta,(previous[key].Position-group.Position).Magnitude) end
        end
        previous=pose
    end
    assert(seam<.00001,"Loop did not close")
    assert(delta<.36,"Abrupt group translation")
    assert(low>=-.0001,"Parts crossed the floor")
    if i==4 then
        assert(low>.1,"Hover dropped too low")
    elseif i==5 then
        assert(peak>.65 and low<.0001,"Pounce failed")
    else
        assert(peak<.0001,"Lost contact with floor")
    end
    fire("Pet",i)
    seek(.52)
    local cast=workspace.Bay.Cast
    assert(cast:FindFirstChild("Shell") and not cast:FindFirstChild(v.name))
    seek(1.04)
    assert(cast:FindFirstChild("Shell") and #cast[v.name]:GetChildren()==#spec)
    seek(1.72)
    assert(not cast:FindFirstChild("Shell") and not gui:GetAttribute("Egg"))
    assert(math.abs(cast[v.name]:GetScale()-1)<.0001)
    assert(gui.Label.Visible and gui.Label.TextFits)
    local first=cast[v.name][spec[1].name]
    local cf=first.CFrame
    waitFrames()
    assert((first.Position-cf.Position).Magnitude<.0001,"Motion during pause")
    fire("Angle",math.pi/2)
    waitFrames()
    assert((cf.LookVector-first.CFrame.LookVector).Magnitude>1,"Turn failed")
    fire("Pause")
    waitFrames()
    assert(gui:GetAttribute("Seconds")>1.72,"Resume failed")
    result[v.name]={low=low,peak=peak,seam=seam,step=delta}
end
for i=1,10 do
    fire("Pet",i%5+1)
    waitFrames()
    fire("Group")
    waitFrames()
    local count=0
    for _,a in workspace.Bay:GetChildren() do if a.Name=="Cast" then count+=1 end end
    assert(count==1 and not workspace.Bay.Cast:FindFirstChild("Shell"))
    for _,v in P.list do assert(workspace.Bay.Cast:FindFirstChild(v.name)) end
end
fire("Solo",4)
fire("Group")
waitFrames()
print(game:GetService("HttpService"):JSONEncode(result))
return result
