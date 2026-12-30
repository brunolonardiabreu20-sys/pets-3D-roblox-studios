--!nonstrict
-- Turbo No. 7. The clipped tires, driver and helmet have independent pivots.
local K=require(script.Parent.Craft)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local pi=math.pi
local box,cut,line=K.box,K.cut,K.line
local ink,rubber,tread,steel="10152D","242640","353C57","68768D"
local aqua,deep,sky="08C4C7","056080","52F4EF"
local yolk,gold,toast,orange="FFDB38","FFAE14","C44A0B","FF7516"
local red,scarlet,cream="FF3642","A4123C","FFF6D5"

local function seven(parent,frame,scale)
    local function mark(label,x,y,z,w,h,d,col,angle)
        box(parent,label,frame*C(x*scale,y*scale,z*scale)*A(0,0,angle or 0),V(w,h,d)*scale,col)
    end
    mark("NumberBorder",0,0,0,1.64,1.82,.075,deep)
    mark("NumberPanel",0,0,.044,1.48,1.68,.07,cream)
    mark("SevenStem",.05,-.074,.094,.309,1.2,.057,ink,-.45)
    mark("SevenBar",0,.494,.115,1.004,.29,.053,ink)
    mark("SevenCross",.021,-.019,.147,.774,.151,.036,ink)
end

local function wheel(root,side,rear)
    local r=if rear then 1.26 else 1.035
    local width=if rear then 1.318 else 1.12
    local axle=V((if rear then 2.4 else 2.36)*side,r,if rear then -2.55 else 2.424)
    local hub=C(axle)*A(0,side*pi/2,0)
    local name=(if rear then "Rear" else "Front")..(if side>0 then "Right" else "Left")
    local part=K.group(root,name,C(axle))
    local tire=cut(part,"Tire",hub,V(1.91*r,1.91*r,width),rubber,.443*r)
    K.G.point(tire,"Axle",hub)
    -- Four broad tread caps set the contact plane at axle height minus radius.
    for i=0,3 do
        local edge=hub*A(0,0,i*pi/2)
        box(part,"Tread",edge*C(0,.964*r,0),V(.958*r,.056*r,width*.89),ink)
        box(part,"TreadInset",edge*C(.306*r,.965*r,0),V(.053*r,.07*r,width*.92),tread)
    end
    -- Only the inset hub rotates so the tread stays planted.
    local rim=K.group(part,"Rim",C(axle))
    local face=hub*C(0,0,width/2)
    local function stamp(n,z,size,d,c,angle)
        box(rim,n,face*C(0,0,z)*A(0,0,angle),V(size*r,size*r,d),c)
    end
    stamp("DiamondBead",.025,1.287,.085,ink,pi/4)
    stamp("GoldLine",.077,1.119,.059,gold,pi/4)
    stamp("Socket",.121,1.009,.066,deep,pi/4)
    stamp("Hub",.171,.623,.095,aqua,0)
    stamp("LockWasher",.231,.423,.075,cream,0)
    stamp("LockNut",.292,.262,.095,red,pi/4)
    return axle
end

local function goggles(head,side)
    local lens=C(.812*side,4.616,.85)
    cut(head,"GoggleSeal",lens,V(1.554,1.266,.44),ink,.179)
    box(head,"BrassBezel",lens*C(0,0,.212),V(1.389,1.114,.128),gold)
    box(head,"SmokedGlass",lens*C(0,0,.303),V(1.223,.962,.123),"0C1736")
    box(head,"SkyReflection",lens*C(.009,-.347,.379),V(1.047,.138,.04),"0B72A7")
    box(head,"Horizon",lens*C(.227,-.284,.402),V(.532,.088,.035),sky)
    box(head,"SquareGlint",lens*C(-.264,.191,.381),V(.282,.282,.051),"FFFFFF")
    box(head,"Catchlight",lens*C(.284,.026,.382),V(.128,.128,.054),"D3FFFF")
end

local function driver(root)
    local m=K.group(root,"Driver",C(0,2.033,-.76))
    box(m,"RaceSuit",C(0,2.486,-.61),V(2.117,1.42,1.784),cream)
    box(m,"Collar",C(0,3.018,-.687),V(2.653,.466,2.214),scarlet)
    box(m,"Bandana",C(0,3.197,-.706)*A(0,0,-.059),V(2.893,.434,2.307),red)
    box(m,"Knot",C(1.369,3.145,-1.564)*A(.17,.28,.223),V(.68,.684,.723),scarlet)
    local tie=V(1.44,3.225,-1.727)
    for k=0,1 do
        local bend=V(2.015-.117*k,3.84-.376*k,-2.64)
        local tip=V(2.82-.245*k,4.42-.917*k,-4.074)
        line(m,"ScarfFold",tie,bend,.183,.491,if k==0 then red else scarlet)
        line(m,"Ribbon",bend:Lerp(tie,.065),tip,.18,.488,red)
        line(m,"RacingStitch",bend:Lerp(tip,.677),bend:Lerp(tip,.802),.204,.495,cream)
    end
    local wheel=C(0,2.599,.952)*A(-.395,0,0)
    line(m,"SteeringColumn",V(0,1.674,1.339),wheel.Position,.203,.223,steel)
    box(m,"SteeringYoke",wheel,V(1.875,.215,.193),ink)
    box(m,"Horn",wheel*C(0,.016,.127),V(.425,.326,.097),gold)

    local h=K.group(m,"Helmet",C(0,3.393,-.763))
    cut(h,"Duck",C(0,4.345,-.641),V(3.477,2.26,2.939),yolk,.278)
    box(h,"GoggleBridge",C(0,4.629,.987),V(.558,.253,.321),ink)
    box(h,"Clasp",C(0,4.621,1.112),V(.209,.191,.117),orange)
    box(h,"LowerBill",C(0,3.574,1.301),V(1.476,.194,1.111),orange)
    box(h,"Grin",C(0,3.684,1.364),V(1.557,.077,1.122),"962936")
    cut(h,"UpperBill",C(0,3.856,1.424)*A(pi/2+.051,0,0),V(1.853,1.443,.274),gold,.198)
    box(h,"HelmetLining",C(0,5.179,-.836),V(3.794,.26,3.492),ink)
    -- Two tall triangular cuts along the roof create a square racing helmet.
    cut(h,"CrashShell",C(0,5.879,-.817),V(3.929,1.408,3.557),aqua,.374)
    box(h,"TeamStripe",C(0,6.588,-.817),V(.806,.077,3.575),cream)
    box(h,"RedStripe",C(0,6.627,-.813),V(.282,.046,3.587),red)
    for s=-1,1,2 do
        box(h,"StripeReturn",C(0,5.894,-.817+s*1.79),V(.808,1.393,.052),cream)
        box(h,"RedReturn",C(0,5.924,-.817+s*1.822),V(.282,1.401,.04),red)
    end
    local peak=C(0,5.368,1.136)*A(-.084,0,0)
    box(h,"Visor",peak,V(3.636,.188,1.187),deep)
    box(h,"VisorTop",peak*C(0,.083,.041),V(3.598,.113,1.168),aqua)
    box(h,"VisorEdge",peak*C(0,.083,.641),V(3.607,.109,.047),sky)
    for s=-1,1,2 do
        local function p(x,y,z) return V(x*s,y,z) end
        line(m,"Sleeve",p(1.053,2.361,-.476),p(1.047,2.638,.674),.779,.656,deep)
        box(m,"Glove",C(p(.923,2.654,.916))*A(-.153,0,s*.091),V(.62,.586,.663),yolk)
        box(m,"Thumb",C(p(.676,2.709,1.13)),V(.242,.314,.272),gold)
        box(h,"Nostril",C(p(.324,3.984,1.591))*A(.051,0,0),V(.141,.06,.208),toast)
        box(h,"Blush",C(p(1.281,3.836,.84)),V(.453,.172,.061),"FF9261")
        box(h,"Headstrap",C(p(1.743,4.607,-.632)),V(.119,.381,2.94),ink)
        box(h,"EarProtection",C(p(1.865,4.537,-.88)),V(.364,1.213,1.142),ink)
        box(h,"Comms",C(p(2.063,4.537,-.88)),V(.121,.932,.886),gold)
        box(h,"EarDiamond",C(p(2.14,4.537,-.88))*A(pi/4,0,0),V(.108,.475,.475),cream)
        goggles(h,s)
    end
end

return function()
    local root=K.group(nil,"Turbo")
    local m=K.group(root,"Tub")
    box(m,"Floor",C(0,.616,-.362),V(3.228,.352,5.936),ink)
    box(m,"Chassis",C(0,1.253,-.608),V(3.164,1.184,4.963),deep)
    box(m,"Seat",C(0,1.921,-.721),V(3.093,.368,3.75),ink)
    box(m,"SeatBack",C(0,2.374,-1.966)*A(-.211,0,0),V(2.918,1.525,.532),rubber)
    local hood=C(0,1.506,2.249)*A(.344,0,0)
    box(m,"Keel",C(0,.911,1.962),V(2.062,.621,4.024),deep)
    box(m,"Nose",hood,V(2.217,.933,3.741),aqua)
    box(m,"SpeedStripe",hood*C(0,.466,0),V(.435,.062,3.733),cream)
    seven(m,hood*C(0,.503,.366)*A(-pi/2,0,0),.922)
    box(m,"GrilleSurround",C(0,1.029,4.055),V(2.319,.708,.322),deep)
    box(m,"Intake",C(0,1.05,4.23),V(1.173,.401,.122),ink)
    for j=-2,2 do
        box(m,"GrilleFin",C(.213*j,1.046,4.306),V(.078,.361,.058),tread)
    end
    local splitter=C(0,.497,4.174)*A(.16,0,0)
    box(m,"Splitter",C(0,.296,4.19),V(5.977,.157,.994),ink)
    box(m,"FrontWing",splitter,V(5.819,.206,.924),aqua)
    local wing=K.group(root,"Wing",C(0,3.022,-3.781))
    box(wing,"RearWing",C(0,3.003,-3.783)*A(.139,0,0),V(5.973,.276,1.211),deep)
    box(wing,"LeadingEdge",C(0,2.949,-3.197),V(5.977,.252,.209),cream)
    box(wing,"RearLip",C(0,3.142,-4.39),V(5.951,.211,.183),red)
    for s=-1,1,2 do
        local function p(x,y,z) return V(x*s,y,z) end
        for _,rear in {false,true} do
            local axle=wheel(root,s,rear)
            line(m,"Halfshaft",p(.814,axle.Y,axle.Z),axle,.318,.321,steel)
            for k=-1,1,2 do
                line(m,"Wishbone",p(.917,axle.Y+.332,axle.Z+.677*k),axle,.108,.115,cream)
            end
        end
        box(m,"Sill",C(p(1.842,.676,0)),V(1.183,.359,2.232),ink)
        box(m,"RadiatorPod",C(p(1.853,1.367,-.041)),V(1.082,1.157,2.247),aqua)
        box(m,"AirIntake",C(p(1.85,1.415,1.112)),V(.849,.643,.1),deep)
        box(m,"Louvre",C(p(1.856,1.428,1.18)),V(.628,.378,.064),ink)
        seven(m,C(p(2.394,1.389,-.09))*A(0,s*pi/2,0),.558)
        box(m,"Piping",hood*C(1.111*s,.279,.061),V(.065,.123,3.548),cream)
        box(m,"Headlamp",C(p(.849,1.112,4.237)),V(.41,.31,.138),"FFEEA2",Enum.Material.Neon)
        box(m,"WingStripe",splitter*C(2.476*s,.104,0),V(.289,.047,.926),cream)
        box(m,"EndPlate",splitter*C(2.894*s,.117,0),V(.167,.541,1.023),gold)
        line(wing,"Support",p(.908,1.203,-2.433),p(.908,3.041,-3.767),.21,.427,steel)
        box(wing,"Winglet",C(p(2.97,3.037,-3.784))*A(.142,0,0),V(.173,.731,1.463),aqua)
        box(wing,"Flag",C(p(3.052,3.04,-3.782))*A(.142,0,0),V(.07,.171,1.477),gold)
        box(m,"Exhaust",C(p(.749,1.261,-3.412)),V(.518,.497,1.697),tread)
        box(m,"Outlet",C(p(.749,1.261,-4.275)),V(.352,.344,.079),ink)
    end
    driver(root)
    return root
end
