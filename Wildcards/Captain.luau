--!nonstrict
-- Captain Poppy. Positive Z faces the camera.
local K=require(script.Parent.Craft)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local PI=math.pi
local berry,pink,warm,salmon,cream="C11955","F74568","FF6971","FFADB1","FFF2C5"
local navy,ink,black,teal="192244","190F2B","100C26","18CEBE"
local gold,amber,lemon="FFBC31","C2631C","FFEE79"
local function oval(p,n,v,x,y,z,c,rot)
    return K.ball(p,n,C(v)*(rot or C()),V(x,y,z),c)
end
local function line(p,n,a,b,d,c) return K.rod(p,n,a,b,d,c) end
local function arm(p,route,show)
    -- Overlapping rounded links turn sharply at the tips. Suction cups face out.
    for i,v in route do
        local a,d=v[1],v[2]
        local col=if i<=2 then berry elseif i<=4 then pink else warm
        if i>1 then
            local last=route[i-1]
            local delta=a-last[1]
            K.ball(p,"Mantle",CFrame.lookAt(a-delta*.5,a),V(d+.06,d+.06,delta.Magnitude+d*.83),col)
        end
        oval(p,"Curl",a,d,d,d,col)
        if show and i>2 then
            local c=a+show*d*.445
            line(p,"Cup",c,c+show*d*.104,d*.536,if i%2==0 then cream else salmon)
            line(p,"Hollow",c+show*d*.101,c+show*d*.118,d*.285,berry)
        end
    end
end
local function hat(face)
    local base=C(0,4.294,-.102)*A(-.06,.083,-.16)
    local cap=K.group(face,"Tricorn",base)
    local function pt(x,y,z) return base*V(x,y,z) end
    K.ball(cap,"Crown",base*C(0,.56,0),V(4.544,2.835,3.857),navy)
    K.ball(cap,"Sash",base*C(0,.144,0),V(4.81,.844,4.126),teal)
    K.ball(cap,"Brim",base,V(6.552,.527,4.773),ink)
    local function profile(x)
        local u=x/3.318
        local y=1.967-1.496*math.sin(u*2.241)^2+.677*math.abs(u)^4
        return y,2.129-1.673*u*u
    end
    for i=0,25 do
        local x=-3.318+i*6.636/25
        local y,z=profile(x)
        local bx=x+.266
        local by,bz=profile(bx)
        local p,q=pt(x,y,z),pt(bx,by,bz)
        local lo,hi=pt(x,-.051,z),pt(bx,-.051,bz)
        K.quad(cap,"Felt",lo,p,q,hi,navy,nil,.19)
        line(cap,"Braid",p,q,.156,gold)
        line(cap,"Hem",lo,hi,.113,amber)
        K.ball(cap,"Stitch",C(p),V(.158,.158,.158),gold)
    end
    for _,d in {-1,1} do
        local a,b=pt(-.77,.838-d*.374,2.201),pt(.77,.838+d*.374,2.201)
        line(cap,"Bones",a,b,.103,lemon)
        for _,point in {a,b} do
            for _,h in {-1,1} do
                oval(cap,"Knuckle",point+base.UpVector*.055*h,.155,.155,.122,lemon)
            end
        end
    end
    K.ball(cap,"Jolly",base*C(0,1.002,2.279),V(1.061,.911,.336),cream)
    for _,s in {-1,1} do
        K.ball(cap,"Orbit",base*C(s*.202,.976,2.428),V(.244,.301,.06),ink)
    end
    for j=-1,1 do K.box(cap,"Teeth",base*C(.18*j,.551,2.332),V(.14,.241,.115),cream) end
    -- Tuft of two curved kingfisher plumes.
    for j=1,2 do
        local v=pt(2,.297,.538)
        local mid=pt(2.516,1.792-.372*j,.442)
        local tip=pt(2.308+.731*j,3.536-.599*j,-.354)
        K.sweep(cap,"Plume",{{v,.057},{mid,.364,.174},{tip,.019}},base.ZVector,4,{"5FFFF1",teal,"087B9A","05749E"})
        line(cap,"Shaft",v,mid,.093,lemon)
    end
end
return function()
    local m=K.group(nil,"Captain")
    local arms=K.group(m,"Arms")
    for s=-1,1,2 do
        local function p(x,y,z) return V(x*s,y,z) end
        arm(arms,{{p(.64,1.53,-.62),1.4},{p(1.36,.817,-1.187),1.234},{p(2.2,.51,-1.72),1.02},{p(2.834,.414,-2.14),.828},{p(3.22,.614,-2.56),.612},{p(3.182,1.01,-2.816),.444}},nil)
        arm(arms,{{p(1,1.084,-.352),1.4},{p(1.86,.64,-.54),1.28},{p(2.722,.522,-.482),1.04},{p(3.48,.384,-.184),.768},{p(3.97,.544,.214),.597},{p(4.128,.86,.455),.393}},V(0,.46,.888))
        arm(arms,{{p(.553,1.066,.884),1.32},{p(.726,.626,1.614),1.249},{p(.89,.541,2.422),1.082},{p(1.324,.432,2.988),.864},{p(1.937,.343,3.084),.686},{p(2.366,.499,2.799),.49},{p(2.491,.802,2.653),.329}},V(0,.46,.888))
    end
    local left=K.group(m,"Spyglass",C(-1.5,1.41,.842))
    arm(left,{{V(-1.285,1.44,.363),1.176},{V(-2.178,1.073,.792),1.111},{V(-2.962,1.311,1.108),.972},{V(-3.53,1.932,1.22),.839},{V(-3.349,2.538,1.14),.639},{V(-2.765,2.604,1.179),.49}},V(0,0,1))
    local glass=C(-3.17,2.387,1.272)*A(-.607,-.473,0)
    local function barrel(z,l,d,c)
        return line(left,"Scope",glass*V(0,0,z),glass*V(0,0,z+l),d,c)
    end
    barrel(-1.47,2.738,.536,amber)
    barrel(-1.557,.174,.733,gold)
    barrel(-1.081,1.75,.674,ink)
    barrel(.564,.849,.868,navy)
    for _,v in {{-.98,.77},{-.617,.77},{.356,.79},{.598,.996},{1.292,1.152}} do barrel(v[1],.14,v[2],gold) end
    barrel(1.431,.068,.932,ink)
    barrel(1.484,.04,.77,"008CAD")
    K.ball(left,"Lens",glass*C(0,0,1.516),V(.647,.647,.24),teal)
    K.ball(left,"Glint",glass*C(-.101,.12,1.622),V(.2,.12,.048),cream)
    local right=K.group(m,"Wave",C(1.475,1.398,.733))
    arm(right,{{V(1.388,1.302,.461),1.384},{V(2.316,.973,.818),1.027},{V(3.031,1.155,1.108),.931},{V(3.483,1.79,1.191),.812},{V(3.473,2.59,1.141),.663},{V(3.854,3.098,.853),.542},{V(4.349,3.29,.768),.439},{V(4.676,2.941,.681),.324},{V(4.559,2.648,.677),.196}},V(.055,0,.998))
    local face=K.group(m,"Head",C(0,2.259,0))
    local b=oval(face,"Mantle",V(0,2.836,0),5.061,4.612,4.012,pink)
    K.G.point(b,"Bubble",C(0,2.317,2.482))
    K.ball(face,"Collar",C(0,1.437,.148),V(4.208,1.268,3.829),navy)
    K.loop(face,"CollarBraid",C(0,1.515,.16)*A(-PI/2,0,0),2.02,.131,gold,26)
    for s=-1,1,2 do
        oval(face,"Blush",V(1.516*s,2.569,1.565),.79,.393,.232,"FF9184",A(0,.479*s,0))
        for i=1,3 do oval(face,"Freckle",V(s*(1.248+.133*i),2.501+math.sin(i)*.084,1.74-.072*(i-1)),.087,.087,.07,cream) end
    end
    local eye=C(-.99,3.124,1.867)*A(0,-.352,0)
    local function pupil(n,x,y,z,w,h,t,c) K.ball(face,n,eye*C(x,y,z),V(w,h,t),c) end
    pupil("Eye",0,0,0,1.134,1.311,.398,ink)
    pupil("Iris",0,-.245,.107,.851,.652,.22,teal)
    pupil("Pupil",0,.107,.137,.879,.94,.192,black)
    pupil("Gleam",-.18,.191,.243,.351,.351,.097,"FFFFFF")
    pupil("Glint",.216,-.143,.214,.129,.129,.067,cream)
    local patch=C(.999,3.129,1.88)*A(0,.397,-.129)
    for _,o in {{0,1.359,1.304,ink},{.087,1.194,1.136,navy}} do
        K.ball(face,"Eyepatch",patch*C(0,0,o[1]),V(o[2],o[3],.402),o[4])
    end
    for s=-1,1,2 do
        line(face,"Thread",patch*V(-.224,-s*.242,.295),patch*V(.224,s*.242,.295),.126,gold)
    end
    for i=0,23 do
        local function v(k)
            local t=k*PI/12
            local y=3.56-.542*math.sin(t)
            local r=math.sqrt(1-((y-2.836)/2.306)^2)
            return V(2.54*r*math.sin(t),y,2.024*r*math.cos(t))
        end
        line(face,"Strap",v(i),v(i+1),.197,ink)
    end
    local lip=C(0,2.451,2.036)*A(.16,0,0)
    K.ball(face,"Mouth",lip,V(.846,.77,.681),"FF756F")
    K.ball(face,"O",lip*C(0,0,.306),V(.541,.507,.116),berry)
    K.ball(face,"Pout",lip*C(0,0,.346),V(.394,.371,.072),ink)
    K.loop(face,"Earring",C(2.439,2.64,.723),.382,.143,gold,14)
    local charm=K.ball(face,"Medal",C(0,1.435,2.118),V(.743,.747,.236),gold)
    K.G.point(charm,"Coin",C(0,1.437,2.273))
    K.box(face,"Aqua",C(0,1.438,2.245)*A(0,0,.785),V(.341,.341,.091),teal)
    hat(face)
    return m
end
