--!nonstrict
-- Self-contained viewing controls. None of these scripts are part of an exported model.
local cam=workspace.CurrentCamera
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local collection=workspace:WaitForChild("FacetLab")
local titles={"All","Miso","Captain","Turbo","Bonsai","Quartz"}
for i=2,#titles do collection:WaitForChild(titles[i]) end
local group=require(script:WaitForChild("Lineup"))(collection)
local gui=Instance.new("ScreenGui")
gui.Name="Facets"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.Parent=game.Players.LocalPlayer:WaitForChild("PlayerGui")
local accent=Color3.fromHex("63E9EA")
local paper=Color3.fromHex("F2F6FF")
local ink=Color3.fromHex("0D172B")
local bar=Instance.new("Frame")
bar.BackgroundColor3=ink
bar.AnchorPoint=Vector2.new(.5,1)
bar.Position=UDim2.new(.5,0,1,-12)
bar.Size=UDim2.new(.955,0,0,45)
bar.BorderSizePixel=0
bar.Parent=gui
local limit=Instance.new("UISizeConstraint")
limit.MaxSize=Vector2.new(776,45)
limit.Parent=bar
local function round(o)
    local r=Instance.new("UICorner")
    r.CornerRadius=UDim.new(0,10)
    r.Parent=o
end
round(bar)
local buttons={}
for i=1,7 do
    local b=Instance.new("TextButton")
    b.Name=titles[i] or "Motion"
    b.Size=UDim2.new((1/7),-6,1,-8)
    b.Position=UDim2.new((i-1)*(1/7),3,0,4)
    b.Font=Enum.Font.GothamBold
    b.TextScaled=true
    b.TextColor3=paper
    b.BackgroundColor3=ink
    b.Text=titles[i] or "Pause"
    b.BorderSizePixel=0
    b.Parent=bar
    round(b)
    local max=Instance.new("UITextSizeConstraint")
    max.MaxTextSize=15
    max.MinTextSize=7
    max.Parent=b
    buttons[i]=b
end
local shot=1
local t=0
local paused=false
gui:SetAttribute("Paused",false)
local function selectShot(i)
    shot=i
    if not paused then t=0 end
    gui:SetAttribute("Exhibit",titles[i])
    for j,b in buttons do
        b.TextColor3=if j==i then ink else paper
        b.BackgroundColor3=if j==i then accent else ink
    end
end
for i=1,6 do buttons[i].Activated:Connect(function() selectShot(i) end) end
buttons[7].Activated:Connect(function()
    paused=not paused
    buttons[7].Text=if paused then "Resume" else "Pause"
    gui:SetAttribute("Paused",paused)
end)
local function joint(model)
    local cf=model:GetPivot()
    return function(rotation) model:PivotTo(cf*rotation) end
end
local sin=math.sin
local function motion(set)
    local panda,pirate,kart,turtle,dragon=set.Miso,set.Captain,set.Turbo,set.Bonsai,set.Quartz
    local nod,tail,tray=joint(panda.Head),joint(panda.Tail),joint(panda.Serving)
    local steam=panda.Serving.Ramen.Steam
    local offset=panda.Serving:GetPivot():ToObjectSpace(steam:GetPivot())
    local tip,wave,scope=joint(pirate.Head),joint(pirate.Wave),joint(pirate.Spyglass)
    local helmet=joint(kart.Driver.Helmet)
    local wheels={joint(kart.FrontRight.Rim),joint(kart.FrontLeft.Rim),joint(kart.RearRight.Rim),joint(kart.RearLeft.Rim)}
    local turtleHead,tree=joint(turtle.Head),joint(turtle.SpringGarden.Cherry)
    local drops={}
    for _,part in turtle.SpringGarden.Falls:GetChildren() do
        if part.Name=="Drop" then table.insert(drops,{part,part.CFrame}) end
    end
    local west,east=joint(turtle.FrontWest),joint(turtle.FrontEast)
    local face,fan=joint(dragon.Head),joint(dragon.Tail)
    local wingL,wingR=joint(dragon.WestWing),joint(dragon.EastWing)
    return {
        function()
            nod(A(.066*sin(t*2.39),.131*sin(t*1.652),.085*sin(t*2.31)))
            tail(A(.048*sin(t*2.25),0,.092+.086*sin(t*2.16)))
            tray(A(-.038*sin(t*2.37),0,0))
            steam:PivotTo(panda.Serving:GetPivot()*offset*C(.07*sin(3.16*t),.17+.17*sin(3.21*t),0))
        end,
        function()
            tip(A(.024*sin(t*2),.09*sin(t*1.85),.04*sin(t*2.49)))
            wave(A(.044*sin(t*2.37),0,.124+.169*sin(t*4.36)))
            scope(A(-.046*sin(t*2.6),0,-.067-.083*sin(t*2.82)))
        end,
        function()
            helmet(A(.035*sin(t*6.9),.21*sin(t*2.22),.077*sin(t*2.22)))
            for _,spin in wheels do spin(A(t*5.19,0,0)) end
        end,
        function()
            turtleHead(A(-.081*sin(t*2.12),.109*sin(t*1.96),.07*sin(t*2.38)))
            tree(A(0,.028*sin(t*2.614),.06*sin(t*2.04)))
            west(A(0,.067*sin(t*2.74),-.081*sin(t*2.69)))
            east(A(0,.046*sin(t*2.74),.079*sin(t*2.69)))
            for j,d in drops do
                d[1].CFrame=d[2]+V(0,.15*sin(t*6.86+j*2.47),0)
            end
        end,
        function()
            face(A(.043*sin(t*2.84),.142*sin(t*1.974),.062*sin(t*2.08)))
            fan(A(.03-.032*sin(t*2.2),.092*sin(t*1.7),0))
            local flap=.077+.168*sin(t*3.27)
            local bend=.126*sin(t*3.27-.715)
            wingL(A(0,-bend,-flap))
            wingR(A(0,bend,flap))
        end,
    }
end
local closeups=motion(collection)
local chorus=motion(group)
-- Focus, camera position, vertical lens angle, minimum aspect ratio, yaw excursion.
local views={
    {V(600,4.67,1.38),V(600,17.51,38.87),30.6,1.688,0.023},
    {V(0.48,3.0,0.14),V(4.6,6.4,15.3),33,1.16,0.217},
    {V(120.08,3.24,0.24),V(118.1,7.1,18.97),30,1.27,0.203},
    {V(240,2.34,0),V(245.965,7.45,17.649),31,1.26,0.183},
    {V(360,3.8,0.14),V(367.72,10.55,23.204),31,1.32,0.135},
    {V(480,4.55,0.28),V(483.9,8.37,23.6),31,1.54,0.16},
}
local function step(dt)
    if not paused then
        t+=dt
        if shot==1 then
            for _,pose in chorus do pose() end
        else
            closeups[shot-1]()
        end
    end
    local view=views[shot]
    local halfHeight=math.tan(math.rad(view[3]*.5))
    local turn=view[5]*sin(t*1.109-1.348)
    local vp=cam.ViewportSize
    local ratio=vp.X/math.max(1,vp.Y)
    local room=math.clamp(65/vp.Y,.066,.28)
    local zoom=math.max(1,view[4]/ratio)/(1-room)
    local target=view[1]
    local ray=A(0,turn,0)*(view[2]-target)
    local up=CFrame.lookAt(target+ray,target).UpVector
    target-=up*(ray.Magnitude*halfHeight*room*zoom)
    cam.CameraType=Enum.CameraType.Scriptable
    cam.FieldOfView=math.min(112,2*math.deg(math.atan(halfHeight*zoom)))
    cam.CFrame=CFrame.lookAt(target+ray,target)
    cam.Focus=C(target)
end
selectShot(1)
step(0)
game:GetService("RunService"):BindToRenderStep("Facets",Enum.RenderPriority.Camera.Value+1,step)
