local RS=game:GetService("ReplicatedStorage")
local Pet=require(RS:WaitForChild("BloomPets"))
local Lagoon=require(RS:WaitForChild("Lagoon"))
local hatch=require(RS:WaitForChild("Bud"))
local V,C,A,hex=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local pi=math.pi
local world=Instance.new("Folder")
world.Name="Bay"
world.Parent=workspace
Lagoon.build(world)
local gui=Instance.new("ScreenGui")
gui.Name="BloomBay"
gui.ResetOnSpawn=false
gui.ScreenInsets=Enum.ScreenInsets.DeviceSafeInsets
gui.Parent=game.Players.LocalPlayer:WaitForChild("PlayerGui")
local event=Instance.new("BindableEvent")
event.Name,event.Parent="Control",gui
local navy="173948"
local function box(p,kind,key,x,y,w,h,color,round,label,sz)
    local b=Instance.new(kind)
    b.Name=key
    b.Size=UDim2.fromOffset(w,h)
    b.Position=UDim2.fromOffset(x,y)
    b.BackgroundColor3=hex(color)
    b.BorderSizePixel=0
    if round then Instance.new("UICorner",b).CornerRadius=UDim.new(0,round) end
    if label then
        b.Font=Enum.Font.FredokaOne
        b.TextColor3=hex(navy)
        b.TextSize=sz or 17
        b.Text=label
    end
    b.Parent=p
    return b
end
local title=box(gui,"TextLabel","Label",0,0,288,54,"FFF7DE",22,"Bloom Bay",28)
title.AnchorPoint=Vector2.new(.5,0)
title.Position=UDim2.new(.5,0,0,14)
local line=Instance.new("UIStroke",title)
line.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
line.Color=hex(navy)
line.Thickness=2
local dock=box(gui,"Frame","Dock",0,0,735,98,navy,26)
dock.AnchorPoint=Vector2.new(.5,1)
dock.Position=UDim2.new(.5,0,1,-13)
local ui=Instance.new("UIScale",dock)
local header=Instance.new("UIScale",title)
local picks,buttons={},{}
local selected,t,angle,rate=4,0,0,1
local group,turning,paused,opening=false,false,false,nil
local cast,scene={},nil
local function add(i,x,z)
    local model,draw=Pet.new(i,scene)
    cast[i]={model=model, draw=draw, offset=C(x,0,z), shade=Lagoon.island(scene,x,z,group and 2.58 or 3.38)}
end
local function show(i,all,egg)
    if scene then
        for _,a in cast do
            if not a.model.Parent then a.model:Destroy() end
        end
        scene:Destroy()
    end
    scene=Instance.new("Folder")
    scene.Name,scene.Parent="Cast",world
    table.clear(cast)
    selected,group,t,angle,paused,turning=i,all,0,0,false,false
    if all then
        for n=1,#Pet.list do add(n,(n-3)*5.12,n%2==0 and -1.23 or 0) end
    else
        add(i,0,0)
    end
    opening=nil
    if egg and not all then
        cast[i].model.Parent=nil
        opening=hatch(scene,Pet.list[i])
    end
    for n,b in picks do
        b.BackgroundColor3=hex(n==i and not all and "FFDA69" or "EDF7EE")
    end
    gui:SetAttribute("Index",i)
    gui:SetAttribute("Group",all)
    gui:SetAttribute("FromEgg",egg and not all)
end
local function control(key,n)
    if key=="Pet" then show(n,false,true)
    elseif key=="Solo" then show(n or selected,false,false)
    elseif key=="Hatch" then show(selected,false,true)
    elseif key=="Group" then show(selected,not group,false)
    elseif key=="Turn" then turning=not turning
    elseif key=="Angle" then angle=n turning=false
    elseif key=="Pause" then paused=not paused
    elseif key=="Seek" then t=n paused=true
    elseif key=="HUD" then gui.Enabled=not gui.Enabled
    elseif key=="Rate" then rate=n or (rate==1 and .33 or 1)
    end
end
event.Event:Connect(control)
for n,info in Pet.list do
    local b=box(dock,"TextButton",info.name,10+(n-1)*87,9,81,80,"EDF7EE",16,"")
    picks[n]=b
    local vp=box(b,"ViewportFrame","Icon",1,0,79,62,"FFFFFF")
    vp.BackgroundTransparency=1
    vp.Ambient=hex("E1DDEE")
    vp.LightColor=hex("FFF8DC")
    vp.LightDirection=V(-.42,-1,-.45)
    local camera=Instance.new("Camera")
    camera.FieldOfView=31
    local center=V(0,n==4 and 2 or 1.49,0)
    camera.CFrame=CFrame.lookAt(center+V(0,.132,1)*(n==4 and 8.18 or 7.38),center)
    camera.Parent=vp
    vp.CurrentCamera=camera
    local _,f=Pet.new(n,vp)
    f(n==4 and .45 or 0,A(0,info.yaw,0))
    local label=box(b,"TextLabel","Name",0,57,81,20,navy,nil,info.name,15)
    label.BackgroundTransparency=1
    b.Activated:Connect(function() control("Pet",n) end)
end
for j,key in {"Hatch","Group","Turn","Pause"} do
    local b=box(dock,"TextButton",key,451+(j-1)%2*139,9+math.floor((j-1)/2)*43,
        132,37,j==1 and "80F3C0" or "325A68",13,key,18)
    if j>1 then b.TextColor3=hex("FFFFFF") end
    buttons[key]=b
    b.Activated:Connect(function() control(key) end)
end
local function fitDock(w,h)
    local portrait=w<600 and w<h
    local small=h<540 or portrait
    local width=portrait and 449 or (small and 829 or 735)
    dock.Size=UDim2.fromOffset(width,portrait and 158 or 98)
    dock.Position=UDim2.new(.5,0,1,small and -5 or -13)
    ui.Scale=math.clamp(math.min((w-14)/width,small and h/428 or h/606),.4,1.13)
    for j,key in {"Hatch","Group","Turn","Pause"} do
        local b=buttons[key]
        if portrait then
            b.Position=UDim2.fromOffset(10+109*(j-1),96)
            b.Size=UDim2.fromOffset(102,53)
        elseif small then
            b.Position=UDim2.fromOffset(450+94*(j-1),13)
            b.Size=UDim2.fromOffset(88,72)
        else
            b.Position=UDim2.fromOffset(451+(j-1)%2*139,9+math.floor((j-1)/2)*43)
            b.Size=UDim2.fromOffset(132,37)
        end
        b.TextSize=small and 17 or 18
    end
    header.Scale=math.clamp(h/655,.66,1.12)
end
local lastWidth,lastHeight
show(4,true,false)
local function frame(dt)
    if not paused then
        t+=dt*rate
        if turning then angle=(angle+dt*.87*rate)%(2*pi) end
    end
    local visible,scale,lift=true,1,0
    if opening then
        visible,scale,lift=opening(t)
        if t>=1.709 then opening=nil end
    end
    for i,a in cast do
        local phase=opening and 0 or (t-(gui:GetAttribute("FromEgg") and 1.709 or 0))%4
        if visible then
            if a.model.Parent~=scene then a.model.Parent=scene end
            local origin=a.offset*C(0,lift,0)*A(0,angle+Pet.list[i].yaw,0)
            local pose=a.draw(phase,origin,scale)
            local b=pose.Body or pose.Base
            local off=origin.Rotation*b.Position
            local shadow=(i==5 and 1-.36*math.clamp(b.Y-1,0,1)) or (i==4 and .79 or 1)
            a.shade(C(off.X,0,off.Z*.39),math.max(.45,scale*shadow))
        else
            a.shade(C(),.93)
        end
    end
    local cam=workspace.CurrentCamera
    local w,h=cam.ViewportSize.X,cam.ViewportSize.Y
    if lastWidth~=w or lastHeight~=h then
        lastWidth,lastHeight=w,h
        fitDock(w,h)
    end
    title.Visible=not opening
    title.Text=group and "Bloom Bay" or Pet.list[selected].name.."   /   "..Pet.list[selected].type
    title.TextSize=group and 30 or 24
    buttons.Group.Text=group and "Solo" or "Group"
    buttons.Turn.Text=turning and "Stop turn" or "Turn"
    buttons.Pause.Text=paused and "Play" or "Pause"
    local tall=selected==4 or selected==5
    local target=V(0,group and 1.02 or (tall and 1.85 or 1.48),group and -.35 or 0)
    local height=math.max(group and 10 or (tall and 7.69 or 6.88),(group and 26.77 or 6.62)*h/math.max(1,w))
    local offset=V(0,group and .231 or .184,1).Unit
    cam.CameraType,cam.FieldOfView=Enum.CameraType.Scriptable,25
    cam.CFrame=CFrame.lookAt(target+offset*(height/(2*math.tan(math.rad(12.5)))),target)
    cam.Focus=C(target)
    gui:SetAttribute("Egg",opening~=nil)
    gui:SetAttribute("Seconds",t)
end
game:GetService("RunService").PreRender:Connect(frame)
