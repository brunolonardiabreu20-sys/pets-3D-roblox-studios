--!nonstrict
-- Geometry shared by the five Wildcards models. Y up, +Z forward.
local G=require(script.Parent.Geometry)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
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
function K.ball(p,n,cf,size,t,m)
    local b=K.box(p,n,cf,size,t,m)
    -- Native Ball collision geometry renders uniformly at the shortest axis.
    -- SpecialMesh keeps all three authored ellipsoid dimensions in the display.
    local mesh=Instance.new("SpecialMesh")
    mesh.Name="Ellipsoid"
    mesh.MeshType=Enum.MeshType.Sphere
    mesh.Parent=b
    return b
end
function K.rod(p,n,a,b,d,t,m)
    return G.rod(p,n,a,b,d,col(t),m)
end
function K.disc(p,n,cf,d,h,t,m)
    return G.cylinder(p,n,cf*A(0,0,math.pi/2),h,d,col(t),m)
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
-- A continuous tapered solid through a list of centerline samples.
-- Use an up vector perpendicular to the path plane.
function K.sweep(p,n,path,up,sides,palette,mat)
    local rings={}
    for j,sample in path do
        local a=path[math.max(1,j-1)][1]
        local b=path[math.min(#path,j+1)][1]
        local dir=(b-a).Unit
        local side=up:Cross(dir).Unit
        local axis=dir:Cross(side)
        local row={}
        for i=1,sides do
            local f=2*math.pi*(i-1)/sides
            row[i]=sample[1]+side*(math.cos(f)*sample[2])+axis*(math.sin(f)*(sample[3] or sample[2]))
        end
        rings[j]=row
    end
    for j=2,#rings do
        local l,r=rings[j-1],rings[j]
        for i=1,sides do
            local k=i%sides+1
            K.quad(p,n,l[i],l[k],r[k],r[i],palette[(i-1)%#palette+1],mat)
        end
    end
    for _,j in {1,#rings} do
        local ring=rings[j]
        for i=1,sides do K.tri(p,n,path[j][1],ring[i],ring[i%sides+1],palette[1],mat) end
    end
end
function K.loop(p,n,cf,r,d,t,steps,m,lo,hi)
    local function v(i)
        local a=(lo or 0)+((hi or math.pi*2)-(lo or 0))*i/steps
        return cf*V(r*math.cos(a),r*math.sin(a),0)
    end
    for i=1,steps do K.rod(p,n,v(i-1),v(i),d,t,m) end
end
return K
