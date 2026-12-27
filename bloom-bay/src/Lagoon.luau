-- Display set only. All generated geometry belongs to the calling scene.
local Set={}
local V,C,A,hex=Vector3.new,CFrame.new,CFrame.Angles,Color3.fromHex
local pi,cos,sin=math.pi,math.cos,math.sin
function Set.ball(parent,cf,size,color)
    local p=Instance.new("Part")
    p.Name="Seed"
    p.Anchored=true
    p.CanCollide,p.CanTouch,p.CanQuery,p.CastShadow=false,false,false,false
    p.Size,p.CFrame,p.Color=size,cf,hex(color)
    p.Material=Enum.Material.SmoothPlastic
    Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
    p.Parent=parent
    return p
end
function Set.build(world)
    local light=game:GetService("Lighting")
    light.ClockTime,light.Brightness=11.5,1.65
    light.Ambient,light.OutdoorAmbient=hex("9993BC"),hex("BBB7CD")
    light.FogColor,light.FogStart,light.FogEnd=hex("ACEEFA"),36,79
    local rng=Random.new(603)
    local function dot(x,y,z,w,h,d,col)
        return Set.ball(world,C(x,y,z),V(w,h,d),col)
    end
    local water=dot(0,-1.65,0,255,1.73,255,"46C9D6")
    water.Name="Lagoon"
    for j=1,88 do
        local x,z=rng:NextNumber(-32,32),rng:NextNumber(-26,12)
        dot(x,-.785,z,rng:NextNumber(.55,2.77),.115,.178,j%3==1 and "9BECEA" or "6BDFE5")
    end
    for j=-7,7 do
        local x=5.25*j
        local h=rng:NextNumber(5.4,11)
        dot(x,-1.3,-29,12,h,12,"68C3B9")
        dot(x-1.2,-1.25,-21,9,h*.62,8,"78DCC0")
        if j%2==0 then
            dot(x,2.1,-23,.77,5.1,.73,"BB7864")
            for n=-1,1 do
                dot(x+n*1.18,4.4-math.abs(n)+rng:NextNumber(-.4,.4),-23,3.8,4.3,3,n==0 and "4AC298" or "63D79C")
            end
        end
        if j%3==0 then
            for n=-1,1 do dot(x+1.6*n,8.1+.68*cos(n*2.1),-33,5.02,2.68,2.46,"FFFBF3") end
        end
    end
    for j=-6,6 do
        local x=3.8*j+1.6
        local z=-9.9+cos(j)*1.68
        dot(x,-.6,z,4.2,.79,3.46,"53B78F")
        for k=1,4 do
            dot(x+cos(k)*1.05,.046,z+sin(k)*.66,1.8,1+.71*sin(j+k),1.54,k%2==0 and "6DD876" or "56C889")
        end
        if j%2==1 then
            for k=1,3 do
                local tx=x+.6*k-1.2
                local y=1.3+.6*sin(k*2)
                dot(tx,y*.39,z,.43,y*1.13,.43,"FFF3CE")
                dot(tx,y,z,1.16,.75,1.16,k==2 and "FFC539" or "FF7A6A")
                dot(tx+.18,y+.161,z+.461,.215,.168,.133,"FFFAD7")
            end
        end
    end
end
function Set.island(parent,x,z,r)
    local function add(dx,y,dz,w,h,d,col)
        return Set.ball(parent,C(x+dx,y,z+dz),V(w,h,d),col)
    end
    add(0,-.79,0,2*r,1.13,2*r,"C89264")
    add(0,-.645,0,2*r+.09,.878,2*r+.09,"FFE1A0")
    add(0,-.408,0,1.931*r,.696,1.931*r,"79C864")
    add(0,-.314,0,1.84*r,.616,1.84*r,"A2E572")
    -- Flat center makes toe height and shadow contact measurable.
    local top=add(0,-.074,0,.148,r*1.435,r*1.435,"A2E572")
    top:FindFirstChildOfClass("SpecialMesh"):Destroy()
    top.Shape=Enum.PartType.Cylinder
    top.CFrame=C(x,-.074,z)*A(0,0,pi/2)
    for j=1,9 do
        local a=j*2*pi/9+.32
        local dx,dz=.813*r*cos(a),.813*r*sin(a)
        for n=-1,1 do
            local blade=add(dx+.094*n,-.082,dz,.162,.43+.097*cos(j+n),.148,n==0 and "40AC78" or "69BE48")
            blade.CFrame*=A(.27,0,-n*.69)
        end
        if j%2==1 then
            for k=1,5 do
                local f=k*2*pi/5
                add(dx+.112*sin(f),.144+.093*cos(f),dz,.14,.154,.114,j%3==0 and "FF9D95" or "FFFECA")
            end
            add(dx,.148,dz+.054,.175,.153,.134,"FFAA23")
        end
    end
    local shadow=add(0,.008,0,2,.019,1.37,"438D56")
    shadow.Transparency=.44
    return function(cf,scale)
        local center=cf.Position
        shadow.CFrame=C(x+center.X,.013,z+center.Z)
        shadow.Size=V(2.17*scale,.018,1.38*scale)
    end
end
return Set
