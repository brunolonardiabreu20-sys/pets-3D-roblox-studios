--!nonstrict
-- Local camera and pose controls. Standalone models contain no running code.
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local library=require(script:WaitForChild("Library"))
local stage=workspace:WaitForChild("Stage")
local roster=workspace:WaitForChild("Roster")
for _,spec in library do roster:WaitForChild(spec.name) end
roster.Parent=game:GetService("ReplicatedStorage")
local camera=workspace.CurrentCamera
local ui=Instance.new("ScreenGui")
ui.Name="Prism"
ui.IgnoreGuiInset=true
ui.ResetOnSpawn=false
ui.Parent=game.Players.LocalPlayer:WaitForChild("PlayerGui")
local navy=Color3.fromHex("121837")
local paper=Color3.fromHex("F5F8FF")
local mint=Color3.fromHex("68F6D9")
local indigo=Color3.fromHex("29335C")
local bar=Instance.new("Frame")
bar.Name="Deck"
bar.Size=UDim2.fromOffset(822,96)
bar.AnchorPoint=Vector2.new(.5,1)
bar.Position=UDim2.new(.5,0,1,-14)
bar.BackgroundColor3=navy
bar.Parent=ui
local scale=Instance.new("UIScale")
scale.Parent=bar
local function curve(obj,n)
    local corner=Instance.new("UICorner")
    corner.CornerRadius=UDim.new(0,n)
    corner.Parent=obj
end
curve(bar,17)
local function button(name,caption,x,y,w,fn)
    local b=Instance.new(if fn then "TextButton" else "TextLabel")
    b.Name=name
    b.Position=UDim2.fromOffset(x,y)
    b.Size=UDim2.fromOffset(w,34)
    b.BackgroundColor3=indigo
    b.BackgroundTransparency=if fn then 0 else 1
    b.TextColor3=paper
    b.Font=Enum.Font.GothamBold
    b.TextSize=14
    b.Text=caption
    b.Parent=bar
    if fn then b.Activated:Connect(fn) else b.TextXAlignment=Enum.TextXAlignment.Left end
    curve(b,9)
    return b
end
local function style(b,on)
    b.BackgroundColor3=if on then mint else indigo
    b.TextColor3=if on then navy else paper
end
local function set(k,v) ui:SetAttribute(k,v) end
local function read(k) return ui:GetAttribute(k) end
local function setup(i)
    set("Index",(i-1)%#library+1)
    set("Distance",0)
    set("Angle",0)
    set("Inspect",false)
    set("Override",nil)
    set("Phase",library[read("Index")].hero)
    set("Playing",true)
end
setup(1)
local name=button("Title","",21,9,254,nil)
local play=button("Motion","Pause",309,9,82,function() set("Playing",not read("Playing")) end)
local steps={}
for j,t in {0,.5,1} do
    steps[j]=button("Step"..j,({"A","Half","B"})[j],394+(j-1)*54,9,50,function()
        set("Playing",false)
        set("Phase",t)
    end)
end
local test=button("Test","Inspect",560,9,91,function() set("Inspect",not read("Inspect")) end)
button("Back","Previous",655,9,88,function() setup(read("Index")-1) end)
button("Next","Next",747,9,63,function() setup(read("Index")+1) end)
local tabs={}
for i=1,#library do
    tabs[i]=button("Pet"..i,string.format("%02d",i),11+(i-1)*34,52,31,function() setup(i) end)
end
local lens={}
for j,d in {0,5,20,50} do
    lens[j]=button("Lens"..d,if d==0 then "Fit" else d.." st",530+(j-1)*53,52,49,function() set("Inspect",false)
        set("Distance",d) end)
end
button("Angle","Turn",746,52,64,function() set("Angle",(read("Angle")+45)%360) end)
local function vec(t) return V(t[1],t[2],t[3]) end
local poseModel,ref,active,lastInspect,clock,links,mannequin=nil,nil,0,nil,0,{},nil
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
local function scaleFigure()
    local fig=Instance.new("Model")
    fig.Name="FiveStudFigure"
    local function block(n,x,y,w,h,col)
        local b=Instance.new("Part")
        b.Name=n
        b.Size=V(w,h,1)
        b.CFrame=C(4.55+x,y,2.35)
        b.Color=col
        b.Anchored=true
        b.CanTouch=false
        b.CanCollide=false
        b.Parent=fig
    end
    block("Head",0,4.5,1,1,paper)
    block("Torso",0,3,2,2,indigo)
    for s=-1,1,2 do
        block("Leg",s*.5,1,1,2,navy)
        block("Arm",s*1.497,3,1,2,mint)
    end
    fig.Parent=workspace
    return fig
end
local labels={"30 studs","Alert","Above","Open","Remove","Black","Curl","Fold","Scale","Armor off","Faces","Knuckles","Far","Behind","Half"}
local function reload(i,inspect)
    if poseModel then poseModel:Destroy() end
    if mannequin then mannequin:Destroy()
        mannequin=nil end
    ref=library[i]
    poseModel=roster[ref.name]:Clone()
    poseModel.Name="Subject"
    poseModel:PivotTo(C())
    poseModel.Parent=workspace
    links=bind(poseModel,ref)
    if inspect then
        if i==6 then
            for _,o in poseModel:GetDescendants() do
                if o:IsA("BasePart") then o.Color=Color3.new(0,0,0)
                    o.Material=Enum.Material.Neon end
            end
        elseif i==9 then mannequin=scaleFigure()
        elseif i==10 then
            for _,o in poseModel.Armor:GetDescendants() do
                if o:IsA("BasePart") then o.Transparency=1 end
            end
        end
    end
    active,lastInspect=i,inspect
    name.Text=string.format("%02d    %s   /   %s",i,ref.name,ref.title)
    test.Text=labels[i]
    for j,b in tabs do style(b,j==i) end
    style(test,inspect)
end
local fit={9.55,11.58,11.35,12.65,16.15,11.38,13.54,10.75,14.83,11.41,16.28,17.64,16.27,14.14,16.5}
local offset={-.125,.1,-.045,-.21,.39,-.34,-.49,-.025,-.266,-.19,-.05,-.29,-.47,0,.24}
local stageTurn=nil
local lastT=nil
local function update(dt)
    local i=read("Index")
    local testOn=read("Inspect")
    local playing=read("Playing")
    local t=read("Phase")
    if i~=active or testOn~=lastInspect then
        reload(i,testOn)
        lastT=nil
        clock=math.acos(1-2*t)
    end
    if playing then
        clock+=dt*math.pi/2
        t=.5-.5*math.cos(clock)
        set("Phase",t)
    else
        clock=math.acos(1-2*t)
    end
    local d=read("Distance")
    if testOn then
        if i==1 then d=30 elseif i==13 then d=50 end
        if i==15 then t=.5 elseif i~=1 and i~=6 and i~=9 and i~=10 and i~=11 and i~=13 then t=1 end
    end
    if lastT~=t then pose(links,t)
        lastT=t end
    local vp=camera.ViewportSize
    scale.Scale=math.clamp((vp.X-16)/822,.35,1.1)
    local clean=read("Clean")==true
    bar.Visible=not clean
    play.Text=if playing then "Pause" else "Play"
    for j,b in steps do style(b,math.abs(t-(j-1)*.5)<.001) end
    for j,b in lens do style(b,d==({0,5,20,50})[j]) end
    local target=if d==5 then vec(ref.near) else vec(ref.target)
    if i==5 and d~=5 then target+=V(2.56*t,0,0) end
    if d==0 then target+=V(0,offset[i],0) end
    if i==9 and testOn then target=V(1.69,3.008,.5) end
    local dir=vec(ref.view)
    if testOn then
        if i==9 then dir=V(.091,.18,1)
        elseif i==3 then dir=V(0,1,.11)
        elseif i==14 then dir=V(.02,.09,-1)
        elseif i==11 then dir=V(0,.121,1) end
    end
    dir=A(0,math.rad(read("Angle")),0)*(read("Override") or dir).Unit
    local yaw=math.atan2(dir.X,dir.Z)
    if stageTurn~=yaw then stage:PivotTo(A(0,yaw,0))
        stageTurn=yaw end
    local distance=if d==0 then fit[i]*math.max(1,1.55*vp.Y/math.max(1,vp.X)) else d
    if d==0 then
        if read("Angle")~=0 then distance*=1.225 end
        if i==3 and (testOn or read("Override")) then distance*=1.25 end
        if i==9 and testOn then distance*=1.14 end
    end
    local fov=if d==5 then 44 else 35
    local room=if clean then 0 else math.min(.33,(112*scale.Scale+20)/math.max(1,vp.Y))
    local base=CFrame.lookAt(target+dir*distance,target)
    local bias=room/(1-room)*distance*math.tan(math.rad(fov/2))
    target-=base.UpVector*bias
    camera.CameraType=Enum.CameraType.Scriptable
    camera.FieldOfView=math.deg(math.atan(math.tan(math.rad(fov/2))/(1-room)))*2
    camera.CFrame=CFrame.lookAt(target+dir*distance,target)
    camera.Focus=C(target)
    set("Pose",t)
end
update(0)
game:GetService("RunService"):BindToRenderStep("Prism",Enum.RenderPriority.Camera.Value+1,update)
