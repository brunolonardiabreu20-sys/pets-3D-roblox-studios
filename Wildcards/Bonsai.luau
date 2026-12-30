--!nonstrict
-- A travelling spring garden. All parts are local to a resting pose at the origin.
local K = require(script.Parent.Craft)
local C, A, V = CFrame.new, CFrame.Angles, Vector3.new
local pi = math.pi
local neon = Enum.Material.Neon
local mint, jade, moss, shade = "67E0AB", "25B98F", "137E71", "104555"
local shell, leaf, lime = "266E68", "7BD54C", "BCE954"
local night, blue, deep = "18234B", "36539B", "20255A"
local cream, rice, honey = "FFE098", "FFF5CC", "FFAF33"
local vermilion, lacquer, russet = "F84035", "AF2437", "72283B"
local rose, pink, blush = "F94E8D", "FF87B6", "FFC6DB"
local pool, river, foam = "26E4E8", "12A9E1", "C9FFFF"

local function turtle(root)
    local body = K.group(root, "Carapace", C(0,1.68,0))
    local belly = K.ball(body,"Belly",C(0,1.25,-.25),V(7.98,2.5,8.28),cream)
    K.G.point(belly,"Follow",C(0,0,0))
    K.ball(body,"Underlip",C(0,1.76,-.24),V(8.91,1.67,9.06),honey)
    K.ball(body,"Shell",C(0,2.07,-.24),V(8.918,4.14,9.12),shade)
    K.ball(body,"Tail",C(0,1.24,-4.43)*A(.18,0,0),V(.9,.64,1.97),jade)
    for i=0,15 do
        local m=C(0,0,-.24)*A(0,i*pi/8,0)
        local c=m*C(0,2.85,3.672)*A(-.47,0,0)
        K.ball(body,"Scute",c,V(1.606,1.90,1.094),if i%2==0 then shell else moss)
        K.box(body,"Lozenge",c*C(0,.025,.502)*A(0,0,pi/4),V(.48,.48,.123),jade)
        K.box(body,"Amber",c*C(0,.025,.58)*A(0,0,pi/4),V(.26,.26,.089),cream)
        K.ball(body,"Rim",m*C(0,1.998,4.196),V(1.843,.684,.862),if i%2==0 then honey else cream)
    end
    -- Broad, flattened front fins and shorter paddles at the back.
    for s=-1,1,2 do
        for k=0,1 do
            local back=k==1
            local center=C(s*2.96,1.224,if back then -2.116 else 1.764)
            local fin=K.group(root,(if back then "Rear" else "Front")..(if s==1 then "East" else "West"),center)
            local f=center*A(0,if back then s*2.206 else s*1.163,0)*A(.133,0,0)
            local l=if back then 3.058 else 4.75
            local w=if back then 1.739 else 2.292
            K.ball(fin,"Sole",f*C(0,-.165,l*.326),V(w*.96,.636,l*.955),cream)
            K.ball(fin,"Paddle",f*C(0,.018,l*.33),V(w,.733,l),jade)
            for j=-1,1 do
                local p=f*C(j*w*.194,.296,l*(.562-math.abs(j)*.091))*A(0,j*.268,0)
                K.ball(fin,"Spot",p,V(w*.207,.139,l*.148),mint)
            end
        end
    end
    local head=K.group(root,"Head",C(0,1.79,3.166))
    local f=C(0,1.79,3.166)*A(0,.123,0)*C(0,.424,1.09)
    K.ball(head,"Neck",f*C(0,-.338,-1.243),V(2.621,1.895,2.86),jade)
    K.ball(head,"Chin",f*C(0,-.585,.157),V(3.843,1.856,3.524),rice)
    K.ball(head,"Crown",f,V(4.10,3.102,3.88),mint)
    K.ball(head,"Muzzle",f*C(0,-.365,.694),V(3.716,1.768,2.764),mint)
    for s=-1,1,2 do
        local e=f*C(s*1.251,.177,1.51)*A(-.069,s*.635,0)
        K.ball(head,"EyeRim",e,V(.862,1.078,.256),shade)
        K.ball(head,"Eye",e*C(0,.009,.073),V(.788,1.012,.297),"111939")
        K.ball(head,"Iris",e*C(0,-.247,.174),V(.562,.347,.103),"126286")
        K.ball(head,"Glimmer",e*C(-.104,.208,.196),V(.251,.265,.108),"FFFFFF")
        K.ball(head,"Pinprick",e*C(.155,-.142,.201),V(.116,.116,.078),foam)
        K.ball(head,"Blush",e*C(.11*s,-.599,-.016),V(.531,.192,.111),"FF9483")
        K.ball(head,"Nostril",f*C(.18*s,-.079,2.002),V(.106,.12,.132),moss)
        K.ball(head,"Brow",f*C(.952*s,.93,1.297)*A(-.516,.514*s,.117*s),V(.412,.223,.157),jade)
        for j=1,3 do
            local a=.972+j*.195
            K.ball(head,"Temple",f*C(s*1.965*math.sin(a),.38-.215*j,1.864*math.cos(a))*A(0,s*a,0),
                V(.22,.214,.212),moss)
        end
    end
    local prev=nil
    for j=-4,4 do
        local t=j/4
        local here=f*V(.593*t,-.571+.225*t*t,2.069-.063*t*t)
        if prev then K.rod(head,"Smile",prev,here,.077,night) end
        if math.abs(j)==4 then K.ball(head,"Dimple",C(here),V(.118,.118,.118),night) end
        prev=here
    end
    for _,a in {{0,1.394,.742,.8},{-.56,1.416,.405,.42},{.56,1.416,.405,.42}} do
        K.ball(head,"CrownSpot",f*C(a[1],a[2],a[3])*A(-.344,a[1]*.5,0),V(a[4],.122,a[4]*.874),jade)
    end
end

local function temple(parent)
    local v=C(-1.014,4.364,-.076)*A(0,.31,0)
    local m=K.group(parent,"LanternHouse",v)
    local function box(n,x,y,z,w,h,d,t,mat)
        return K.box(m,n,v*C(x,y,z),V(w,h,d),t,mat)
    end
    box("Floor",0,.075,0,2.968,.268,2.53,russet)
    box("Gilt",0,.222,0,2.996,.075,2.566,honey)
    for tier=0,1 do
        local k=if tier==0 then 1 else .668
        local base=if tier==0 then .228 else 2.566
        local h=1.557*k
        local eave=base+h
        box("Glow",0,base+h*.5,0,2.199*k,h,1.684*k,"FFCE69",neon)
        for s=-1,1,2 do
            for z=-1,1,2 do
                local x0,z0=s*1.121*k,z*.858*k
                box("Post",x0,base+h*.5,z0,.237*k,h,.237*k,vermilion)
                box("Foot",x0,base+.129*k,z0,.283*k,.248*k,.283*k,lacquer)
                box("Corner",x0,eave-.168*k,z0,.349*k,.217*k,.349*k,honey)
                box("Lattice",s*.472*k,base+h*.5,z*.861*k,.074*k,h,.096*k,russet)
            end
            for y=1,2 do
                box("Crossbar",0,base+h*y/3,s*.868*k,2.221*k,.061*k,.1*k,russet)
                box("SideRail",s*1.106*k,base+h*y/3,0,.1*k,.061*k,1.735*k,russet)
            end
            box("SidePost",s*1.125*k,base+h*.5,0,.11*k,h,.12*k,vermilion)
        end
        box("Beam",0,eave,0,3.17*k,.223*k,2.62*k,lacquer)
        box("Accent",0,eave+.134*k,0,3.7*k,.139*k,3.187*k,honey)
        box("Eave",0,eave+.26*k,0,3.939*k,.233*k,3.357*k,night)
        for j=1,4 do
            box("Tile",0,eave+(.308+.149*j)*k,0,(3.85-.442*j)*k,.239*k,(3.304-.431*j)*k,if j%2==0 then deep else blue)
        end
        for s=-1,1,2 do
            for z=-1,1,2 do
                local cf=v*C(s*1.783*k,eave+.391*k,z*1.383*k)*A(-.365*z,0,.337*s)
                K.box(m,"Upturn",cf,V(.754*k,.232*k,.81*k),night)
                K.ball(m,"GiltTip",cf*C(.281*s*k,.107*k,.296*z*k),V(.191,.19,.191),honey)
            end
            if tier==0 then
                K.rod(m,"String",v*V(1.452*s,eave,1.113),v*V(1.452*s,eave-.496,1.113),.066,russet)
                K.ball(m,"Lantern",v*C(1.452*s,eave-.643,1.113),V(.361,.48,.361),vermilion,neon)
                box("Tassel",1.452*s,eave-.96,1.113,.102,.283,.107,honey)
            end
        end
    end
    K.rod(m,"Spire",v*V(0,4.146,0),v*V(0,4.909,0),.096,honey)
    for i=1,3 do
        local d=.51-i*.097
        K.ball(m,"Finial",v*C(0,4.165+i*.236,0),V(d,.214,d),honey)
    end
end

local function garden(root)
    local land=K.group(root,"SpringGarden",C(0,3.49,-.24))
    K.ball(land,"Turf",C(0,3.785,-.29),V(7.486,1.148,7.073),leaf)
    K.disc(land,"Terrace",C(0,4.084,-.279),6.088,.439,lime)
    K.disc(land,"Lawn",C(0,4.288,-.279),5.936,.157,leaf)
    temple(land)
    local tree=K.group(land,"Cherry",C(1.321,4.264,-1.119))
    local wood="612640"
    local function branch(a,b,t)
        K.rod(tree,"Bough",V(unpack(a)),V(unpack(b)),t,wood)
        K.ball(tree,"Fork",C(unpack(b)),V(t,t,t),wood)
    end
    local a,b,c={1.36,4.128,-1.119},{1.982,5.227,-1.189},{1.64,6.38,-.715}
    branch(a,b,.631)
    branch(b,c,.51)
    branch(c,{2.662,7.654,-.487},.351)
    branch(c,{.918,7.384,-1.093},.283)
    branch(b,{3.24,5.895,-.745},.351)
    branch({3.24,5.895,-.745},{3.689,6.61,-.395},.239)
    branch(c,{1.948,6.879,.371},.261)
    for i,t in {
        {.982,7.55,-1.378,2.306},{2.58,7.958,-.784,3.104},
        {3.816,6.676,-.488,2.711},{1.978,7.049,.216,2.272},{4.648,6.483,-.057,1.371}
    } do
        local x,y,z,d=unpack(t)
        local f=C(x,y,z)*A(0,.72*i,0)
        for j=1,5 do
            local cf=f*A(0,j*pi*.4,0)*C(0,0,d*.251)
            K.ball(tree,"Cluster",cf,V(.565*d,.405*d,.589*d),if j%2==0 then rose else pink)
        end
        K.ball(tree,"PetalCloud",f*C(0,.148*d,0),V(.85*d,.431*d,.783*d),pink)
        K.ball(tree,"SunlitPetals",f*C(.079*d,.263*d,.088*d),V(.585*d,.248*d,.58*d),blush)
    end
    for j=1,18 do
        local cf=C(0,4.305,-.279)*A(0,j*2.4,0)*C(0,-.154,2.806)
        local p=cf.Position
        if not (p.X>.938 and p.Z>.566) then
            local r=.485+(j%3)*.175
            K.ball(land,"Bush",cf,V(r*1.46,r,r),if j%2==0 then moss else jade)
            K.ball(land,"Bloom",cf*C(0,.401*r,.199),V(.255,.237,.225),if j%3==0 then cream else blush)
        end
    end
    for i=1,3 do
        K.box(land,"SteppingStone",C(-.56+i*.168,4.388-.116*(i-1),1.291+i*.407)*A(0,.24,0),V(1.063,.163,.413),cream)
    end
    local falls=K.group(land,"Falls",C(1.99,4.079,2.38))
    local cf=C(0,0,-.24)*A(0,.647,0)
    K.ball(falls,"Spring",cf*C(0,4.39,2.321),V(2.156,.268,2.255),river)
    K.ball(falls,"Pool",cf*C(0,4.426,2.361),V(1.884,.231,2.152),pool)
    for i=-2,2 do
        local w=cf*C(i*.294,0,0)
        local function f(y,z) return w*V(0,y,z) end
        local points={f(4.442,2.58),f(4.209,3.496),f(3.442,4.374),f(2.067,5.051),f(.332,5.543)}
        for j=2,#points do
            local t=if i%2==0 then river else pool
            K.line(falls,"Cascade",points[j-1],points[j],.349,.244,t)
            if i%2==1 then
                local side=cf:VectorToWorldSpace(V(.084,.072,.132))
                K.rod(falls,"Sparkle",points[j-1]+side,points[j]+side,.076,foam,neon)
            end
        end
        K.ball(falls,"Splash",w*C(0,.364,5.557),V(.758,.704,1.07),foam)
        K.ball(falls,"Drop",w*C(.058,.95+(i%3)*.314,5.883),V(.138,.196,.141),foam)
    end
    K.ball(falls,"Puddle",cf*C(0,.112,5.721),V(3.301,.222,1.834),pool)
end

return function()
    local root=K.group(nil,"Bonsai")
    turtle(root)
    garden(root)
    return root
end
