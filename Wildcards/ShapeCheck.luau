-- Wildcards silhouette check. Run on the Studio Play client only.
-- Set this to false for the five-character study. No Studio place edits are saved.
local wingTest=true
local pg=game.Players.LocalPlayer.PlayerGui
assert(game.PlaceId==0 and workspace:FindFirstChild("WildcardLab") and pg:FindFirstChild("Wildcards"))
local id="WildcardsShapeCheck"
assert(not pg:FindFirstChild(id))
local ui=Instance.new("ScreenGui")
ui.Name=id
ui.IgnoreGuiInset=true
ui.DisplayOrder=200
ui.ResetOnSpawn=false
local V,C,H=Vector3.new,CFrame.new,Color3.fromHex
local card=Instance.new("Frame")
card.Size=UDim2.fromScale(1,1)
card.BackgroundColor3=H("F6F6FC")
card.BorderSizePixel=0
card.Parent=ui
local function label(x,y,w,h,name,px,ink,bg)
    local l=Instance.new("TextLabel")
    l.Size=UDim2.fromScale(w,h)
    l.Position=UDim2.fromScale(x,y)
    l.Text=name
    l.TextColor3=H(ink)
    l.Font=Enum.Font.GothamBold
    l.TextSize=px
    l.BorderSizePixel=0
    l.BackgroundTransparency=if bg then 0 else 1
    if bg then l.BackgroundColor3=H(bg) end
    l.Parent=card
end
label(0,0,1,.087,if wingTest then "QUARTZ     /     WING POSE TEST" else "WILDCARDS     /     SILHOUETTE STUDY",19,"F7F7FF","20213E")
local yaw={.44,.44,math.pi/2}
local names=if wingTest then {"Original","Swept back","Longer upper arms"} else {"Miso","Captain","Turbo","Bonsai","Quartz"}
local width=if wingTest then .302 else .182
for j,name in names do
    local x=.086+(j-1)*width
    local model=workspace.WildcardLab[if wingTest then "Quartz" else name]
    label(x,.096,width,.052,name,16,"262949")
    for row=1,3 do
        local y=.16+(row-1)*.272
        local f=Instance.new("ViewportFrame")
        f.Name=name..row
        f.Position=UDim2.fromScale(x+.004,y)
        f.Size=UDim2.fromScale(width-.008,.259)
        f.BackgroundColor3=H(if row==1 then "DEE5FC" else "FFFFFF")
        f.BorderSizePixel=0
        if row>1 then
            f.BackgroundTransparency=1
            f.ImageColor3=Color3.new(0,0,0)
        end
        f.Ambient=H("C8C3D5")
        f.LightColor=H("FFEEE2")
        f.LightDirection=V(-.25,-1,-.4)
        local m=model:Clone()
        m:PivotTo(C())
        local target=m:GetBoundingBox().Position
        if wingTest and j>1 then
            for side,part in {[-1]=m.WestWing,[1]=m.EastWing} do
                local yawOffset=if j==2 then .5 else 0
                local base=part:GetPivot()
                local shift=if j==3 then 1.91 else 0
                part:PivotTo(base*C(side*shift,0,0)*CFrame.Angles(0,side*yawOffset,0))
                if shift>0 then
                    local bar=part.Shoulder
                    local p,q=base.Position,part.Elbow.Position
                    local dir=(q-p).Unit
                    local right=dir:Cross(V(0,1,0)).Unit
                    bar.Size=V((p-q).Magnitude,bar.Size.Y,bar.Size.Z)
                    bar.CFrame=CFrame.fromMatrix((p+q)/2,dir,right)
                end
            end
        end
        m.Parent=f
        local ray=V(math.sin(yaw[row]),if row==3 then .04 else .27,math.cos(yaw[row])).Unit
        local camera=Instance.new("Camera")
        camera.FieldOfView=19
        local d=if wingTest then 12.56 else ({9,9.74,10.84,14.67,13.34})[j]
        camera.CFrame=CFrame.lookAt(target+ray*(d/(2*math.tan(math.rad(9.5)))),target)
        camera.Parent=f
        f.CurrentCamera=camera
        f.Parent=card
    end
end
for i,s in {"COLOR","SHAPE","SIDE"} do label(0,.16+(i-1)*.272,.086,.259,s,12,"565C81") end
local caption=if wingTest then "Fixed camera and scale" else "Same pose and scale per column"
label(0,.949,1,.051,"ROBLOX STUDIO      /      "..caption.."      /      Three-quarter view and side profile",12,"585D87")
ui.Parent=pg
task.delay(45,function() if ui.Parent then ui:Destroy() end end)
task.wait(1.5)
return #ui:GetDescendants()
