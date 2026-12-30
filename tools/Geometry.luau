--!strict
-- All builders work off-tree, in studs. The ground is y=0, front is +Z.
local G = {}
export type Palette = {name:string, primary:Color3, trim:Color3, shade:Color3}
export type Options = {size:number, adjust:number, theme:number, low:boolean}
export type Range = {label:string, min:number, max:number, step:number, default:number}
export type Spec = {id:string, title:string, size:Range, adjust:Range, build:(Options)->Model}
local hex = Color3.fromHex
G.ink = hex("182843")
G.rubber = hex("263B58")
G.steel = hex("A5BCD1")
G.alloy = hex("536C87")
G.white = hex("F5F7EC")
G.gold = hex("FFB632")
G.palettes = {
    {name="Lagoon",primary=hex("0BD2B5"),shade=hex("068798"),trim=hex("FFC239")},
    {name="Guava",primary=hex("FF5C63"),shade=hex("B32858"),trim=hex("FFE166")},
    {name="Iris",primary=hex("9564FF"),shade=hex("5539BA"),trim=hex("56F6CD")},
    {name="Volt",primary=hex("C2F042"),shade=hex("5EAA34"),trim=hex("3FBEFF")},
    {name="Glacier",primary=hex("4098FF"),shade=hex("2853C8"),trim=hex("FF9D43")},
}
function G.snap(value:number,r:Range):number
    if value~=value then return r.default end
    return math.clamp(r.min+math.round((value-r.min)/r.step)*r.step,r.min,r.max)
end
function G.options(spec:Spec,requested:Options?):Options
    local o=requested or {size=spec.size.default,adjust=spec.adjust.default,theme=1,low=false}
    return {size=G.snap(o.size,spec.size),adjust=G.snap(o.adjust,spec.adjust),
        theme=if G.palettes[o.theme] then o.theme else 1,low=o.low==true}
end
function G.folder(parent:Instance,name:string):Folder
    local folder=Instance.new("Folder")
    folder.Name=name
    folder.Parent=parent
    return folder
end
function G.start(id:string,o:Options):(Model,Folder,Folder)
    local m=Instance.new("Model")
    m.Name=id
    m:SetAttribute("WorkshopVersion",1)
    m:SetAttribute("Palette",G.palettes[o.theme].name)
    m:SetAttribute("Detail",if o.low then "Low" else "Full")
    return m,G.folder(m,"Art"),G.folder(m,"Gameplay")
end
local function finish(p:BasePart,parent:Instance,name:string,cf:CFrame,size:Vector3,color:Color3,mat:Enum.Material?)
    p.Name=name
    p.Anchored=true
    p.Size=size
    p.CFrame=cf
    p.Color=color
    p.Material=mat or Enum.Material.SmoothPlastic
    p.CanCollide=false
    p.CanQuery=false
    p.CanTouch=false
    p.TopSurface=Enum.SurfaceType.Smooth
    p.BottomSurface=Enum.SurfaceType.Smooth
    p.Parent=parent
end
function G.box(parent:Instance,name:string,cf:CFrame,size:Vector3,color:Color3,mat:Enum.Material?):Part
    local p=Instance.new("Part")
    finish(p,parent,name,cf,size,color,mat)
    return p
end
function G.wedge(parent:Instance,name:string,cf:CFrame,size:Vector3,color:Color3):WedgePart
    local p=Instance.new("WedgePart")
    finish(p,parent,name,cf,size,color,nil)
    return p
end
-- A native cylinder's axis is its local X.
function G.cylinder(parent:Instance,name:string,cf:CFrame,length:number,dia:number,color:Color3,mat:Enum.Material?):Part
    local p=G.box(parent,name,cf,Vector3.new(length,dia,dia),color,mat)
    p.Shape=Enum.PartType.Cylinder
    return p
end
function G.rod(parent:Instance,name:string,a:Vector3,b:Vector3,dia:number,color:Color3,mat:Enum.Material?):Part
    local x=(b-a).Unit
    local z=x:Cross(if math.abs(x.Y)>.98 then Vector3.zAxis else Vector3.yAxis).Unit
    return G.cylinder(parent,name,CFrame.fromMatrix((a+b)*.5,x,z:Cross(x),z),(b-a).Magnitude,dia,color,mat)
end
function G.solid(p:Part):Part
    p.Transparency=1
    p.CastShadow=false
    p.CanCollide=true
    p.CanTouch=true
    p.CanQuery=true
    return p
end
function G.point(p:BasePart,name:string,world:CFrame):Attachment
    local a=Instance.new("Attachment")
    a.Name=name
    a.CFrame=p.CFrame:ToObjectSpace(world)
    a.Parent=p
    return a
end
function G.count(m:Instance):number
    local n=0
    for _,p in m:GetDescendants() do
        if p:IsA("BasePart") then n+=1 end
    end
    return n
end
return G
