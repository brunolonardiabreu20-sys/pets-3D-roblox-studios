--!nonstrict
-- Geometry shared by the five Facets models. Y up, +Z forward.
local G=require(script.Parent.Geometry)
local V,C=Vector3.new,CFrame.new
local H=Color3.fromHex
local K={G=G}
local function col(c)
    return if typeof(c)=="Color3" then c else H(c)
end
function K.group(parent,n,pivot)
    local m=Instance.new("Model")
    m.Name=n
    m.WorldPivot=pivot or C()
    m.Parent=parent
    return m
end
function K.box(p,n,cf,size,t,m)
    return G.box(p,n,cf,size,col(t),m)
end
-- Extrude a square-cornered profile with four short straight chamfers.
-- XY is the drawing plane. The same depth runs along Z for every piece.
function K.cut(p,n,cf,size,t,cut,m)
    local w,h,d=size.X,size.Y,size.Z
    local r=math.min(cut,w*.49,h*.49)
    local c=K.box(p,n,cf,V(w-r*2,h,d),t,m)
    for sx=-1,1,2 do
        local x=sx*(w-r)/2
        K.box(p,n.."Side",cf*C(x,0,0),V(r,h-r*2,d),t,m)
        for sy=-1,1,2 do
            local y=sy*(h-r)/2
            local up,back=V(0,sy,0),V(-sx,0,0)
            local f=cf*CFrame.fromMatrix(V(x,y,0),up:Cross(back),up,back)
            local wdg=G.wedge(p,n.."Bevel",f,V(d,r,r),col(t))
            if m then wdg.Material=m end
        end
    end
    return c
end
function K.line(p,n,a,b,w,h,t,m)
    return K.box(p,n,CFrame.lookAt((a+b)*.5,b),V(w,h,(a-b).Magnitude),t,m)
end
-- Split an arbitrary triangle along the altitude to its longest edge.
function K.tri(p,n,a,b,c,t,m,th)
    local ab,ac,bc=(a-b).Magnitude,(a-c).Magnitude,(b-c).Magnitude
    if ab>=ac and ab>=bc then a,c=c,a elseif ac>=ab and ac>=bc then a,b=b,a end
    local axis=(c-b).Unit
    local foot=b+axis*(a-b):Dot(axis)
    local len=(a-foot).Magnitude
    if len<.006 then return end
    local up=(a-foot).Unit
    for _,endPoint in {b,c} do
        local width=(endPoint-foot).Magnitude
        if width>.006 then
            local z=(foot-endPoint).Unit
            local cf=CFrame.fromMatrix((a+endPoint)/2,up:Cross(z),up,z)
            local w=G.wedge(p,n,cf,V(th or .036,len,width),col(t))
            if m then w.Material=m end
        end
    end
end
function K.quad(p,n,a,b,c,d,t,m,w)
    K.tri(p,n,a,b,c,t,m,w)
    K.tri(p,n,c,d,a,t,m,w)
end
return K
