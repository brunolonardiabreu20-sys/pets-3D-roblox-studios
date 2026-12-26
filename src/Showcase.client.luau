local RS = game:GetService("ReplicatedStorage")
local Canvas = require(RS:WaitForChild("Canvas"))
local Critters = require(RS:WaitForChild("Critters"))
local Hatch = require(RS:WaitForChild("Hatch"))
local part = Canvas.part
local V, C, A, hex = Vector3.new, CFrame.new, CFrame.Angles, Color3.fromHex
local world, gui, title, sub, controls, aim = Canvas.new("HatchLab",hex("79F6D4"))
local function disc(parent, diameter, y, height, color, neon)
    return part(parent,"Plinth",C(0,y,0)*A(0,0,math.pi/2),V(height,diameter,diameter),hex(color),Enum.PartType.Cylinder,neon)
end
part(world,"Backdrop",C(0,7,-29),V(300,120,1),hex("23365B"))
part(world,"Floor",C(0,-6,0),V(300,1,300),hex("30496B"))
for i=1,56 do
    local size = i%3==0 and .13 or .06
    local star = part(world,"Star",C(math.sin(i*90)*21,1+math.cos(i*11)*9,-16),V(size,size,.06),hex("B0E4FF"),nil,true)
    star.Transparency=.28
    star.CFrame *= A(0,0,.785)
end
local stage = Instance.new("Folder",world)
stage.Name = "Stage"
local chips = Instance.new("Frame",gui)
chips.Name, chips.AnchorPoint, chips.Position = "Index", Vector2.new(.5,.5), UDim2.fromScale(.5,.724)
chips.BackgroundTransparency, chips.Size = 1, UDim2.fromOffset(280,64)
local chipScale = Instance.new("UIScale",chips)
local function fitIcons()
    chipScale.Scale=math.min(1,gui.AbsoluteSize.X/296,gui.AbsoluteSize.Y/310)
end
fitIcons()
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitIcons)
local function portrait(i)
    local view = Instance.new("ViewportFrame")
    view.Name, view.Size, view.Position = Critters.catalog[i].name, UDim2.fromOffset(64,64), UDim2.fromOffset((i-1)*72,0)
    view.BackgroundColor3, view.Ambient = hex("18203C"),hex("DDDDDD")
    view.LightDirection = V(-1,-1,-1)
    Instance.new("UICorner",view).CornerRadius = UDim.new(0,12)
    local m = Critters.build(i)
    m:PivotTo(A(0,.32,0))
    m.Parent = view
    local cf, size = m:GetBoundingBox()
    local camera = Instance.new("Camera",view)
    camera.FieldOfView = 30
    local d=math.max(size.X,size.Y)*2.21+.84
    camera.CFrame = CFrame.lookAt(cf.Position+V(0,.6,d),cf.Position)
    view.CurrentCamera = camera
    view.Parent = chips
end
for i=1,4 do portrait(i) end
local preferences = game:GetService("GuiService")
local index, t, angle, spin = 1, 0, .22, false
local current, lineup, zoom
local function setup(mode)
    title.Visible, sub.Visible = true, true
    if current then current:destroy() end
    current, lineup, t = nil, {}, 0
    stage:ClearAllChildren()
    zoom = mode=="Giant"
    gui:SetAttribute("Phase",nil)
    gui:SetAttribute("Mode",mode)
    gui:SetAttribute("Index",index)
    chips.Visible = mode=="Index"
    if chips.Visible then
        title.Text, sub.Text = "Field guide", "BRIAR    /    SORBET    /    CINDER    /    VESPER"
        for i=1,4 do
            local m, blink = Critters.build(i)
            m.Parent = stage
            lineup[i]={m,blink}
        end
    else
        disc(stage,5.75,-.315,.37,"12223F")
        disc(stage,5.56,-.134,.059,Critters.catalog[index].body,true)
        disc(stage,5.53,-.078,.145,"374E76")
        disc(stage,4.94,-.006,.026,"50658E")
        disc(stage,2.44,.013,.017,"243453").Transparency=.23
        if zoom then
            local m,blink = Critters.build(index)
            m:ScaleTo(2.25)
            m.Parent=stage
            lineup[1]={m,blink}
            title.Text,sub.Text = Critters.catalog[index].name,"GIANT    /    2.25x"
        else
            current = Hatch.new(stage,index)
        end
    end
end
controls({"Hatch","Next","Spin","Index","Giant"}, function(action)
    if action=="Spin" then
        if preferences.ReducedMotionEnabled then
            angle+=math.pi/4
        else
            spin=not spin
            gui.Controls.Spin.Text = spin and "Stop" or "Spin"
        end
        gui:SetAttribute("Spin",spin)
    else
        if action=="Next" then index=index%4+1 end
        angle=.22
        setup((action=="Index" or action=="Giant") and action or "Hatch")
    end
end)
setup("Hatch")
game:GetService("RunService").PreRender:Connect(function(dt)
    if preferences.ReducedMotionEnabled then
        t=2
        spin=false
        gui.Controls.Spin.Text="Turn"
    else
        t += dt
        if not spin then gui.Controls.Spin.Text="Spin" end
    end
    if spin then angle+=dt*1.15 end
    if current then
        if gui.AbsoluteSize.Y<430 then aim(6.75,9.8,V(0,2.16,0),.18)
        else aim(6.75,8.0,V(0,1.88,0),.18) end
        local phase=current:draw(t,angle)
        if gui:GetAttribute("Phase")~=phase then
            gui:SetAttribute("Phase",phase)
            title.Visible = phase=="Warm up" or phase=="Ready"
            sub.Visible = title.Visible
            local info=Critters.catalog[index]
            title.Text = phase=="Ready" and info.name or "Tidepool egg"
            sub.Text = phase=="Ready" and ("0"..index.."    /    "..string.upper(info.species)) or string.upper(phase)
        end
    else
        if zoom then aim(12.3,gui.AbsoluteSize.Y<430 and 21 or 17.4,V(0,4.28,0),.13)
        else aim(19.65,12.6,V(0,1.45,0),.12) end
        for i,pet in ipairs(lineup) do
            pet[1]:PivotTo(C(zoom and 0 or (i-2.5)*4.37+(i<=2 and -.21 or .21),.13+.084*math.sin(t*3+i),0)*A(0,angle+.075*math.sin(t*2+i),0))
            pet[2]((t+i*.4)%3<.10)
        end
    end
end)
