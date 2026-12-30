--!nonstrict
-- Duckling GP. Positive Z points down the track. Each wheel pivots on its axle.
local K=require(script.Parent.Craft)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local pi=math.pi
local metal=Enum.Material.Metal
local pool,petrol="05BBC1","09647D"
local coal,tyre,slate="13142C","202138","343B54"
local ivory,yolk,ochre,orange="FFF5D5","FFDA31","FFAB1A","FF6C13"
local red,berry="FF3938","AF1830"
local box,oval,rod=K.box,K.ball,K.rod

local function medal(m,f,r)
    rod(m,"Keyline",f*V(0,0,-.048),f*V(0,0,.034),2.04*r,petrol)
    rod(m,"Enamel",f*V(0,0,.032),f*V(0,0,.074),1.91*r,ivory)
    box(m,"SevenTop",f*C(0,.46*r,.09),V(1.01*r,.286*r,.05),coal)
    box(m,"SevenStem",f*C(.043*r,-.037*r,.092)*A(0,0,-.528),V(.337*r,1.179*r,.046),coal)
    box(m,"SevenDash",f*C(.042*r,-.06*r,.108),V(.745*r,.154*r,.039),coal)
end

local function wheel(parent,s,rear)
    local r=if rear then 1.26 else 1.035
    local w=if rear then 1.343 else 1.067
    local axle=V((if rear then 2.40 else 2.36)*s,r,if rear then -2.55 else 2.424)
    local rim=C(axle)*A(0,s*pi/2,0)
    local name=(if rear then "Rear" else "Front")..(if s==1 then "Right" else "Left")
    local m=K.group(parent,name,C(axle))
    local function disk(label,radius,z,depth,c,material)
        return rod(m,label,rim*V(0,0,z-depth/2),rim*V(0,0,z+depth/2),2*radius*r,c,material)
    end
    local hub=disk("Slick",.96,0,w,tyre)
    K.G.point(hub,"Axle",rim)
    for i=-1,1 do
        disk("Tread",1,i*.3*w,.258*w,tyre)
    end
    for _,k in {-1,1} do
        disk("Shoulder",.927,k*.48*w,.111*w,tyre)
        disk("Sidewall",.861,k*.505*w,.119*w,coal)
    end
    disk("RimStripe",.777,.566*w,.06,yolk)
    disk("Outboard",.708,.583*w,.075,tyre)
    disk("Bead",.604,.602*w,.086,ivory,metal)
    disk("Rim",.512,.619*w,.094,petrol,metal)
    disk("Rotor",.407,.64*w,.096,coal)
    for j=1,5 do
        local t=2*pi*j/5
        box(m,"Spoke",rim*A(0,0,t)*C(0,.339*r,.655*w)*A(0,0,.139),V(.126*r,.558*r,.106),pool,metal)
    end
    disk("Hub",.238,.68*w,.139,ochre,metal)
    disk("Nut",.151,.706*w,.198,red,metal)
    disk("Spindle",.071,.725*w,.207,ivory)
end

local function pilot(root)
    local m=K.group(root,"Driver",C(0,2.033,-.76))
    oval(m,"Jacket",C(0,2.447,-.715),V(2.453,2.12,2.415),ivory)
    oval(m,"Bandana",C(0,3.082,-.775),V(2.73,.789,2.664),red)
    oval(m,"Collar",C(0,2.979,-.72),V(2.74,.47,2.69),berry)
    oval(m,"Knot",C(1.195,3.168,-1.608),V(.715,.718,.745),red)
    for k=0,1 do
        local a,b,c=V(1.26,3.16,-1.67),V(1.99-.46*k,3.5+.255*k,-2.64),V(2.716-.727*k,3.413+.798*k,-3.86)
        K.line(m,"Silk",a,b,.168,.48,red)
        K.line(m,"Ribbon",b,c,.168,.48,if k==0 then red else berry)
        K.line(m,"Stitch",b:Lerp(c,.703),b:Lerp(c,.801),.192,.488,ivory)
    end
    local wheel=C(0,2.496,.91)*A(-.628,0,0)
    rod(m,"Column",V(0,1.47,1.65),wheel.Position,.224,slate,metal)
    K.loop(m,"Steering",wheel,.815,.168,coal,12)
    for i=1,3 do
        local u=2*pi*i/3
        rod(m,"Cross",wheel.Position,wheel*V(math.sin(u)*.787,-math.cos(u)*.787,0),.109,slate,metal)
    end
    oval(m,"Horn",wheel,V(.37,.37,.212),ochre)
    local head=K.group(m,"Helmet",C(0,3.393,-.763))
    oval(head,"Cheeks",C(0,4.343,-.671),V(3.544,3.079,3.038),yolk)
    oval(head,"Leather",C(0,4.921,-.914),V(3.847,3.118,3.428),coal)
    oval(head,"Shell",C(0,5.093,-.944),V(3.916,2.99,3.469),pool)
    oval(head,"CrownStripe",C(0,5.133,-.944),V(1.052,3.014,3.512),ivory)
    oval(head,"CrownPiping",C(0,5.16,-.944),V(.33,3.006,3.531),red)
    oval(head,"Visor",C(0,5.247,.493)*A(.124,0,0),V(3.415,.255,1.657),petrol)
    oval(head,"Peak",C(0,5.322,.495)*A(.124,0,0),V(3.366,.216,1.646),pool)
    rod(head,"Bridge",V(-.44,4.586,.933),V(.44,4.586,.933),.186,orange)
    oval(head,"LowerBill",C(0,3.666,.969),V(1.469,.34,1.044),orange)
    oval(head,"Smile",C(0,3.772,1.002),V(1.554,.225,1.179),"7E2524")
    oval(head,"Bill",C(0,3.876,1.039),V(1.818,.34,1.363),ochre)
    for _,s in {-1,1} do
        local function p(x,y,z) return V(s*x,y,z) end
        oval(m,"Sleeve",C(p(1.115,2.432,-.051))*A(-.32,0,s*.202),V(.754,.842,1.576),petrol)
        oval(m,"Glove",C(p(.862,2.608,.743)),V(.73,.718,.827),yolk)
        oval(head,"Dimple",C(p(1.267,3.978,.306))*A(0,.822*s,0),V(.444,.178,.158),"FF9350")
        oval(head,"Nostril",C(p(.237,4.026,1.192)),V(.113,.061,.171),"C3510D")
        rod(head,"EarPad",p(1.601,4.529,-.932),p(1.94,4.529,-.932),1.166,coal)
        rod(head,"Comms",p(1.929,4.529,-.932),p(2.006,4.529,-.932),.904,ochre,metal)
        rod(head,"Cap",p(2.003,4.529,-.932),p(2.071,4.529,-.932),.659,ivory)
        rod(head,"Strap",p(1.914,4.55,-.951),p(1.424,4.55,.379),.338,coal)
        local f=C(p(.776,4.582,.747))*A(0,.33*s,0)
        local function lens(name,diameter,z,depth,color,mat)
            rod(head,name,f*V(0,0,z),f*V(0,0,z+depth),diameter,color,mat)
        end
        lens("Gasket",1.49,-.342,.462,coal)
        lens("Bronze",1.406,.117,.145,ochre,metal)
        lens("Bezel",1.237,.255,.064,ivory)
        lens("Seal",1.141,.317,.05,petrol)
        oval(head,"Lens",f*C(0,0,.339),V(1.119,1.119,.357),"101936")
        oval(head,"Horizon",f*C(.018,-.312,.465),V(.689,.172,.07),"0989AB")
        oval(head,"Glare",f*C(-.197,.216,.509)*A(0,0,.689),V(.202,.364,.059),"E0FFFF")
        oval(head,"Glimmer",f*C(.272,-.14,.501),V(.135,.134,.042),"FFFFFF")
    end
end

return function()
    local root=K.group(nil,"Turbo")
    local m=K.group(root,"Tub")
    box(m,"Undertray",C(0,.626,-.49),V(3.426,.433,5.526),coal)
    box(m,"Cockpit",C(0,1.235,-.512),V(2.942,1.112,4.78),petrol)
    oval(m,"Tub",C(0,1.652,-.784),V(3.87,1.417,5.05),pool)
    oval(m,"Seat",C(0,2.055,-.918),V(3.32,.865,3.802),coal)
    local cow=C(0,1.592,2.148)*A(.33,0,0)
    box(m,"Bonnet",cow,V(2.315,1.024,3.874),pool)
    box(m,"Belly",C(0,.811,2.042),V(2.271,.496,3.673),petrol)
    box(m,"SpeedStripe",cow*C(0,.517,0),V(.476,.027,3.841),ivory)
    medal(m,cow*C(0,.547,.33)*A(-pi/2,0,0),.865)
    oval(m,"Cowl",C(0,1.026,3.873),V(2.489,1.119,1.139),pool)
    oval(m,"Intake",C(0,1.077,4.259),V(1.583,.645,.384),coal)
    for i=-2,2 do box(m,"Grille",C(i*.208,1.066,4.437-.02*math.abs(i)),V(.07,.383,.071),slate,metal) end
    box(m,"Splitter",C(0,.362,4.097),V(5.778,.144,1.015),coal)
    box(m,"FrontWing",C(0,.51,4.104)*A(.196,0,0),V(5.612,.218,.902),pool)
    local wing=K.group(root,"Wing",C(0,3.022,-3.781))
    box(wing,"Airfoil",C(0,3.004,-3.784)*A(.183,0,0),V(5.732,.24,1.311),petrol)
    box(wing,"LeadingEdge",C(0,2.971,-3.255)*A(.183,0,0),V(5.795,.226,.336),ivory)
    box(wing,"Lip",C(0,3.238,-4.391),V(5.814,.162,.207),red)
    for _,s in {-1,1} do
        local function p(x,y,z) return V(x*s,y,z) end
        for _,rear in {false,true} do
            wheel(root,s,rear)
            local y,z=if rear then 1.26 else 1.035,if rear then -2.55 else 2.424
            rod(m,"Halfshaft",p(.932,y,z),p(2.236,y,z),.3,slate,metal)
            for _,k in {-1,1} do rod(m,"Wishbone",p(1.012,y+.462,z+.654*k),p(2.043,y,z),.124,ivory) end
        end
        box(m,"Sill",C(p(1.784,.697,-.191)),V(1.174,.342,2.646),coal)
        box(m,"Pod",C(p(1.806,1.358,-.142)),V(1.013,1.143,2.419),pool)
        oval(m,"Shoulder",C(p(1.74,1.871,-.125)),V(1.127,.552,2.481),pool)
        box(m,"Scoop",C(p(1.821,1.392,1.088)),V(.809,.691,.1),petrol)
        box(m,"Radiator",C(p(1.833,1.38,1.152)),V(.689,.498,.061),coal)
        for j=1,2 do box(m,"Fin",C(p(1.833,1.177+.138*j,1.186)),V(.693,.047,.039),slate) end
        medal(m,C(p(2.328,1.37,-.076))*A(0,s*pi/2,0),.571)
        box(m,"Endplate",C(p(2.815,.611,4.07))*A(.202,0,0),V(.148,.557,1.095),yolk)
        box(m,"WingStripe",C(p(2.44,.619,4.104))*A(.196,0,0),V(.25,.067,.909),ivory)
        rod(m,"LampHousing",p(.883,1.166,3.904),p(.883,1.166,4.312),.585,petrol)
        rod(m,"Glass",p(.883,1.166,4.307),p(.883,1.166,4.389),.442,ivory)
        rod(m,"Headlamp",p(.883,1.166,4.387),p(.883,1.166,4.438),.308,"FFE796",Enum.Material.Neon)
        box(m,"Coachline",cow*C(s*1.162,.047,0),V(.057,.141,3.814),ivory)
        K.line(wing,"Stanchion",p(.917,1.185,-2.557),p(.917,3.026,-3.88),.22,.513,slate,metal)
        box(wing,"Winglet",C(p(2.865,3.095,-3.791))*A(.177,0,0),V(.193,.763,1.49),pool)
        box(wing,"Tab",C(p(2.966,3.08,-3.791))*A(.177,0,0),V(.051,.211,1.456),yolk)
        rod(m,"Tailpipe",p(.729,1.051,-2.581),p(.729,1.286,-4.34),.479,ivory,metal)
        rod(m,"Outlet",p(.729,1.281,-4.312),p(.729,1.291,-4.409),.362,coal)
    end
    pilot(root)
    return root
end
