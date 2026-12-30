--!nonstrict
-- A miniature cherry grove travelling on a jade turtle. Y up, +Z forward.
local K=require(script.Parent.Craft)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local pi=math.pi
local neon=Enum.Material.Neon
local mint,jade,sea,pine,depth="5FE6B6","27BFA2","128C85","12636A","123E51"
local rice,amber,white,navy="FFF2C4","FFB333","F4FFFE","141B3C"
local pink,petal,rose="FF83B7","FFC2D8","EE4688"
local vermilion,red,wood="FF4832","B81F3D","642641"

local function shell(root)
    local m=K.group(root,"Carapace",C(0,1.68,0))
    local function layer(name,y,width,height,color)
        return K.cut(m,name,C(0,y,-.305)*A(pi/2,0,0),V(width,width,height),color,width*.292893)
    end
    local belly=layer("Plastron",.733,6.94,1.466,rice)
    K.G.point(belly,"Follow",C())
    layer("AmberRim",1.57,8.58,.47,amber)
    layer("UnderScutes",2.585,7.90,1.972,depth)
    layer("Grass",3.752,7.459,.588,"8DDB49")
    -- Scutes sit on the eight flat faces of the armour. Leave the waterfall lane open.
    for i=0,7 do
        local f=C(0,0,-.305)*A(0,i*pi/4,0)
        K.box(m,"Scute",f*C(0,2.482,3.877)*A(-.141,0,0),V(3.193,1.50,.601),if i%2==0 then pine else sea)
        K.box(m,"Shoulder",f*C(0,3.303,3.836)*A(-.366,0,0),V(3.127,.51,.479),if i%2==0 then sea else jade)
        if i~=1 and i~=0 then
            local gem=f*C(0,2.574,4.17)*A(-.141,0,pi/4)
            K.box(m,"Seal",gem,V(.668,.668,.127),jade)
            K.box(m,"Amber",gem*C(0,0,.075),V(.353,.353,.094),rice)
        end
    end
    K.tri(m,"Tail",V(-.798,1.112,-3.4),V(.798,1.112,-3.4),V(.273,1.112,-5.31),jade,nil,.728)
end

local function paddles(root)
    for s=-1,1,2 do
        for j=0,1 do
            local front=j==0
            local anchor=C(s*2.96,1.224,if front then 1.764 else -2.116)
            local name=(if front then "Front" else "Rear")..(if s==1 then "East" else "West")
            local m=K.group(root,name,anchor)
            local f=anchor*A(0,s*(if front then 1.30 else 2.21),0)*A(.108,0,0)
            local len,w=if front then 4.11 else 3.05,if front then 1.052 else .864
            local function tip(x,z) return f*V(x*s*w,0,z*len) end
            K.box(m,"Heel",f*C(0,0,len*.184),V(w*2,.655,len*.52),sea)
            K.tri(m,"Blade",tip(-1,.444),tip(1,.444),tip(-.67,1),jade,nil,.655)
            K.tri(m,"TrailingEdge",tip(1,.444),tip(.64,.873),tip(-.67,1),mint,nil,.655)
            for k=0,2 do
                local d=.414-k*.052
                local at=f*C(s*(.338-.332*k),.344,len*(.388+.113*k))*A(0,pi/4,0)
                K.box(m,"Scale",at,V(d,.06,d),if k==0 then rice else "9DFFDF")
            end
        end
    end
end

local function face(root)
    local pivot=C(0,1.79,3.166)
    local m=K.group(root,"Head",pivot)
    local f=pivot*A(-.048,.052,0)*C(0,.175,1.773)
    local function box(n,x,y,z,w,h,d,t)
        return K.box(m,n,f*C(x,y,z),V(w,h,d),t)
    end
    box("Neck",0,-.21,-1.65,2.46,1.801,2.096,jade)
    K.cut(m,"Face",f,V(4.035,2.628,3.005),mint,.42)
    box("Chin",0,-1.037,.138,3.411,.782,3.104,rice)
    box("Muzzle",0,-.455,1.548,2.034,.601,.39,"80EDBA")
    box("Smile",0,-.564,1.766,.65,.099,.076,navy)
    for s=-1,1,2 do
        box("Eye",1.231*s,.114,1.552,.756,.946,.182,navy)
        box("Iris",1.231*s,-.172,1.655,.535,.161,.043,"0085A6")
        box("Reflection",1.231*s-.128,.301,1.662,.257,.291,.047,white)
        box("Glint",1.231*s+.17,.032,1.664,.125,.125,.054,white)
        box("Blush",1.419*s,-.54,1.546,.555,.184,.137,"FF978D")
        box("Nostril",.222*s,-.329,1.761,.121,.135,.056,sea)
        K.box(m,"Dimple",f*C(.407*s,-.501,1.765)*A(0,0,s*.612),V(.242,.098,.068),navy)
        K.box(m,"Brow",f*C(s*1.13,.85,1.525)*A(0,0,-s*.143),V(.489,.135,.094),sea)
        for k=0,2 do
            local side=f*C(2.021*s,.278-.283*(k%2),.846-.685*k)*A(pi/4,0,0)
            K.box(m,"TempleScale",side,V(.056,.385,.385),jade)
        end
    end
    for i=-1,1 do
        local k=if i==0 then .672 else .38
        K.box(m,"CrownScale",f*C(i*.79,1.325,.487-.36*math.abs(i))*A(0,pi/4,0),V(k,.065,k),jade)
    end
end

local function shrine(parent)
    local origin=C(-1.558,4.032,.075)*A(0,.288,0)
    local m=K.group(parent,"LanternHouse",origin)
    local function box(n,x,y,z,w,h,d,t,mat)
        K.box(m,n,origin*C(x,y,z),V(w,h,d),t,mat)
    end
    box("Foundation",0,.124,0,3.047,.269,2.685,wood)
    box("Sill",0,.32,0,3.228,.154,2.784,amber)
    for tier=1,2 do
        local base,k=if tier==1 then .394 else 2.779,if tier==1 then 1 else .718
        local h=1.474*k
        local e=base+h
        box("LitScreen",0,base+h/2,0,2.18*k,h,1.802*k,"FFD477",neon)
        for s=-1,1,2 do
            for z=-1,1,2 do
                box("Pillar",s*1.103*k,base+h/2,z*.906*k,.244*k,h,.25*k,vermilion)
                box("Lattice",s*.386*k,base+h/2,z*.918*k,.088*k,h,.121*k,red)
                local up=origin*C(s*1.791*k,e+.335*k,z*1.431*k)*A(-.39*z,0,.409*s)
                K.box(m,"EaveHorn",up,V(.701*k,.241*k,.761*k),navy)
            end
            box("Rail",0,base+h*.477,s*.946*k,2.191*k,.091*k,.107*k,red)
            box("SidePost",s*1.121*k,base+h/2,0,.118*k,h,.152*k,red)
            if tier==1 then
                box("Cord",1.49*s,e-.191,1.117,.063,.442,.071,wood)
                box("Lantern",1.49*s,e-.554,1.117,.36,.464,.355,vermilion,neon)
                box("Tassel",1.49*s,e-.882,1.117,.116,.276,.126,amber)
            end
        end
        box("Lintel",0,e,0,3.15*k,.225*k,2.81*k,red)
        box("Gilt",0,e+.121*k,0,3.767*k,.121*k,3.093*k,amber)
        box("Eaves",0,e+.246*k,0,3.902*k,.206*k,3.32*k,navy)
        for i=1,3 do
            box("Tile",0,e+(.252+i*.179)*k,0,(3.819-i*.557)*k,.245*k,(3.235-i*.504)*k,
                if i==2 then "212B63" else "36489D")
        end
    end
    box("Ridge",0,4.571,0,1.155,.22,.923,navy)
    box("Spire",0,4.985,0,.147,.733,.146,amber)
    K.box(m,"Sun",origin*C(0,5.134,0)*A(0,0,pi/4),V(.448,.448,.317),"FFCC43")
end

local function garden(root)
    local m=K.group(root,"SpringGarden",C(0,3.49,-.24))
    shrine(m)
    local cherry=K.group(m,"Cherry",C(1.321,4.264,-1.119))
    local a,b,c=V(1.388,3.889,-1.129),V(2.453,5.263,-1.522),V(2.174,6.317,-1.238)
    K.line(cherry,"Trunk",a,b,.681,.655,wood)
    K.line(cherry,"Fork",b-V(0,.159,0),c,.483,.479,wood)
    K.line(cherry,"Bough",b,V(4.167,6.207,-.857),.304,.332,wood)
    K.line(cherry,"Leader",c,V(3.195,7.559,-1.671),.388,.461,wood)
    K.line(cherry,"Branch",c,V(1.416,7.065,-1.055),.326,.319,wood)
    for i,v in {
        {1.542,7.161,-1.248,1.91},{3.087,7.796,-1.66,2.619},
        {4.173,6.453,-.908,2.196},{2.648,6.836,-.075,1.814},
    } do
        local x,y,z,d=unpack(v)
        local f=C(x,y,z)*A(0,i*.528,0)
        K.box(cherry,"PetalShade",f*C(0,-.18*d,0),V(d*.75,d*.331,d*.731),rose)
        K.box(cherry,"Blossoms",f,V(d,.376*d,d*.804),pink)
        K.box(cherry,"SunlitBloom",f*C(.056*d,.257*d,-.015*d),V(d*.669,.176*d,d*.619),petal)
    end
    for i=0,2 do
        K.box(m,"Step",C(-1.07+i*.132,4.068,1.779+i*.467)*A(0,.279,0),V(.954,.132,.348),rice)
    end
    -- Three small plant clusters guide the eye along the path to the spring.
    for j,pos in {V(-2.452,4.04,1.68),V(.663,4.04,1.226),V(3.115,4.04,.408)} do
        local anchor=C(pos)*A(0,j*.48-.8,0)
        for k=-1,1 do
            local leaf=anchor*A(0,k*.85,-k*.92)
            K.box(m,"Fern",leaf*C(0,.219,0),V(.21,.586,.221),if k==0 then "1BA169" else "21CE72")
        end
        K.box(m,"Azalea",anchor*C(-.136,.55,0)*A(0,0,-.36),V(.326,.293,.268),pink)
        K.box(m,"Bud",anchor*C(.167,.369,.18)*A(0,0,.3),V(.214,.21,.195),petal)
    end
    local falls=K.group(m,"Falls",C(1.99,4.079,2.38))
    local cf=C(0,0,-.305)*A(0,.763,0)
    K.box(falls,"Spring",cf*C(0,4.079,2.739),V(1.937,.113,1.664),"16C9E9")
    for i=-1,1 do
        local w=cf*C(i*.452,0,0)
        local function f(y,z) return w*V(0,y,z) end
        local path={f(4.101,2.903),f(4.1,3.935),f(3.365,4.752),f(.412,5.417)}
        for j=2,#path do
            local t=if i==0 then "30EDF8" else "149FF7"
            K.line(falls,"Stream",path[j-1],path[j],.46,.186,t)
        end
        K.box(falls,"Foam",w*C(0,.407,5.503)*A(.24,.192*i,.15*i),V(.639,.518,.736),white)
        K.box(falls,"Drop",w*C(.141,.993+.227*i,5.804)*A(0,0,.77),V(.178,.19,.169),"C0FDFF",neon)
    end
    K.box(falls,"Pool",cf*C(0,.129,5.424),V(2.278,.258,1.346),"18DAEF")
end

return function()
    local root=K.group(nil,"Bonsai")
    shell(root)
    paddles(root)
    face(root)
    garden(root)
    return root
end
