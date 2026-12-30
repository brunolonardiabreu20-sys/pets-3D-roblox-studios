--!nonstrict
-- Miso, a red panda with a porcelain bowl. All geometry is in studs.
local K = require(script.Parent.Craft)
local C,A,V = CFrame.new,CFrame.Angles,Vector3.new
local pi,sin,cos = math.pi,math.sin,math.cos
local fur,russet,ginger = "EB531E","A32420","FF9436"
local ink,chocolate,mask = "1C1023","432034","832837"
local rice,honey,white = "FFF1CB","FFBB3E","FFFDF4"
local indigo,sea,mint = "15294A","067887","48D9BD"
local red,pink = "EA2337","FF8179"

local function tail(root)
    local brush=K.group(root,"Tail",C(.17,1.31,-1.22))
    -- The stripes turn with the arc so the curled tip remains visible in profile.
    local path={
        {.13,1.33,-1.04,1.14,russet},{1.03,1.01,-1.43,1.34,fur},
        {1.89,.93,-1.58,1.46,russet},{2.71,1.11,-1.51,1.58,ginger},
        {3.36,1.64,-1.32,1.67,russet},{3.68,2.45,-1.11,1.72,fur},
        {3.63,3.25,-.98,1.54,russet},{3.27,3.84,-.81,1.36,ginger},
        {2.86,4.19,-.66,1.04,rice},
    }
    local function point(i)
        local p=path[math.clamp(i,1,#path)]
        return V(p[1],p[2],p[3])
    end
    for i,p in path do
        local cf=CFrame.lookAt(point(i),point(i)+(point(i+1)-point(i-1)).Unit,Vector3.zAxis)
        K.ball(brush,"BrushStripe",cf,V(p[4],p[4]*.93,if i==#path then 1.32 else 1.47),p[5])
    end
end

local function headband(head)
    local knot=K.group(head,"Knot",C(-1.92,5.53,.445))
    local f=C(0,5.47,.13)*A(.014,0,-.067)
    for i=0,25 do
        local r=i*2*pi/26
        local p=f*C(sin(r)*1.911,0,cos(r)*1.502)*A(0,math.atan2(1.502*sin(r),1.911*cos(r)),0)*A(-.49,0,0)
        K.box(head,"Cotton",p,V(.502,.636,.201),rice)
        K.box(head,"WovenEdge",p*C(0,-.216,.087),V(.516,.063,.063),red)
    end
    local center=f*C(0,.017,1.623)*A(-.49,0,0)
    K.ball(head,"RisingSun",center,V(.514,.514,.113),red)
    K.ball(knot,"Knot",C(-1.928,5.533,.654),V(.74,.74,.76),rice)
    for i,v in {{-2.686,5.789,.481,.34},{-2.745,5.121,.367,-.646}} do
        local base=C(v[1],v[2],v[3])*A(0,-.167,-v[4])
        K.ball(knot,"Tie",base,V(1.656,.495,.355),rice)
        K.box(knot,"DyedTip",base*C(-.514,0,0),V(.125,.426,.322),red)
    end
end

local function face(root)
    local head=K.group(root,"Head",C(0,3.029,.054))
    K.ball(head,"Sienna",C(0,4.327,.13),V(4.71,3.715,3.653),fur)
    for s=-1,1,2 do
        local ear=C(1.725*s,5.748,-.042)*A(-.1,s*.205,-s*.713)
        K.ball(head,"EarGuard",ear,V(1.588,2.03,.934),russet)
        K.ball(head,"EarTuft",ear*C(0,.086,.129),V(1.54,1.931,.912),rice)
        K.ball(head,"InnerEar",ear*C(0,.131,.355),V(1.127,1.471,.639),chocolate)
        K.ball(head,"Velvet",ear*C(0,-.056,.525),V(.867,.969,.475),"EB7871")
        local cheek=C(1.533*s,3.82,1.202)*A(0,s*.536,-s*.145)
        K.ball(head,"RuffRoot",C(1.78*s,3.845,.415),V(1.591,1.539,1.837),fur)
        K.ball(head,"CreamRuff",cheek,V(1.733,1.262,.833),rice)
        for j=1,2 do
            local y=4.56-.437*j
            K.ball(head,"RuffTip",C(s*(2.016-.084*j),y,.841)*A(0,.228*s,.485*s),V(1.304,.601,.784),rice)
        end
        local socket=C(s*.967,4.296,1.787)*A(0,s*.334,0)
        local function spot(n,x,y,z,w,h,d,c,tilt)
            local b=K.ball(head,n,socket*C(x*s,y,z)*A(0,0,(tilt or 0)*s),V(w,h,d),c)
            b.CastShadow=false
        end
        spot("TearMark",.034,-.134,-.078,1.226,1.519,.417,mask,.233)
        spot("TearTip",.307,-.571,-.092,.537,.985,.374,mask,.47)
        spot("Eye",0,.026,.052,.902,1.09,.427,ink)
        spot("Iris",0,-.169,.15,.774,.598,.236,"C86424")
        spot("Pupil",0,.083,.187,.736,.835,.231,ink)
        spot("Spark",-.14*s,.262,.301,.277,.277,.081,white)
        spot("Reflection",.136*s,-.188,.295,.137,.137,.068,rice)
        spot("RiceBrow",.023,.797,-.127,.646,.321,.239,rice,.237)
        spot("Blush",.674,-.394,-.092,.461,.215,.232,pink,-.197)
        K.ball(head,"Muzzle",C(.339*s,3.767,1.836)*A(0,.171*s,0),V(1.071,.809,.841),rice)
    end
    K.ball(head,"Chin",C(0,3.402,1.561),V(1.44,.702,1.005),rice)
    K.ball(head,"Smile",C(0,3.548,2.182),V(.525,.399,.124),chocolate)
    K.ball(head,"Tongue",C(0,3.449,2.231),V(.337,.184,.081),pink)
    K.ball(head,"Nose",C(0,3.977,2.191),V(.571,.34,.342),ink)
    K.ball(head,"Glint",C(-.103,4.05,2.332),V(.159,.074,.046),white)
    headband(head)
end

local function ramen(tray)
    local frame=C(0,2.063,2.18)*A(.225,0,0)
    local soup=K.group(tray,"Ramen",frame)
    local function ring(n,y,w,h,c)
        return K.disc(soup,n,frame*C(0,y,0),w,h,c)
    end
    ring("Foot",-.948,1.572,.171,indigo)
    ring("BaseGlaze",-.879,1.709,.093,mint)
    for j=0,7 do
        local r=j/7
        ring("Porcelain",-.815+r*.726,1.894+1.258*math.sqrt(r),.112,if j<4 then sea else indigo)
    end
    ring("PaintedLine",-.405,2.861,.068,honey)
    ring("Lip",.038,3.327,.197,mint)
    ring("InnerLip",.099,3.211,.134,rice)
    local broth=ring("Broth",.148,3.041,.048,"F68B2D")
    K.G.point(broth,"SteamOrigin",frame*C(0,.233,0))
    for j=-3,3 do
        local a=j*.389
        K.box(soup,"Diamond",frame*A(0,a,0)*C(0,-.213,1.518)*A(-.378,0,0)*A(0,0,pi/4),V(.168,.168,.088),rice)
    end
    for i=0,3 do
        K.loop(soup,"Noodles",frame*C(-.04,.177+.018*i,.039)*A(pi/2,0,0),.518+.205*i,.096,"FFDF77",13,nil,-2.18+.27*i,2.19+.34*i)
    end
    local egg=frame*C(-.641,.293,.393)*A(.36,.306,.18)
    K.ball(soup,"EggWhite",egg,V(1.124,.469,1.41),white)
    K.ball(soup,"Yolk",egg*C(.052,.192,.061),V(.714,.343,.759),honey)
    for j=1,2 do
        local cf=frame*C(-.933+.396*(j-1),.49,-.614)*A(-.36,.117,.603-.404*j)
        K.box(soup,"Nori",cf,V(.528,.918,.09),"164349")
        K.box(soup,"NoriRidge",cf*C(.132,.023,.057),V(.076,.747,.043),"2C675D")
    end
    local cake=frame*C(.557,.305,.215)*A(.369,-.076,.04)
    K.disc(soup,"FishCake",cake,.863,.257,rice)
    for i=1,10 do
        local function v(j)
            local r=.027+.03*j
            return cake*V(cos(.749*j)*r,.436-.283,sin(.749*j)*r)
        end
        K.rod(soup,"Swirl",v(i-1),v(i),.093,"F74C77")
    end
    for _,v in {{.157,.896},{.528,.971},{.826,.756},{1.109,.454},{-.243,-.555},{.151,-.738}} do
        local cf=frame*C(v[1],.289,v[2])*A(.077,v[1],.188)
        K.disc(soup,"Scallion",cf,.211,.175,"31B559")
        K.disc(soup,"Pith",cf*C(0,.09,0),.128,.031,"CAF486")
    end
    for j=0,1 do
        local a=frame*V(.473+.154*j,.135,-.431+.167*j)
        local b=V(2.853+.508*j,4.139-.273*j,2.239+.263*j)
        K.rod(soup,"Bamboo",a,b,.119,honey)
        K.rod(soup,"Lacquer",a:Lerp(b,.681),b,.137,red)
        K.rod(soup,"GoldBand",a:Lerp(b,.81),a:Lerp(b,.851),.146,rice)
    end
    local steam=K.group(soup,"Steam",frame*C(-1,.36,.074))
    for j=1,2 do
        local function curl(i)
            local u=i/7
            return V(-1.011-.28*j-.124*sin(6.01*u+j)-.14*u,2.328+u*(1.317-.226*j),2.481-.126*j)
        end
        for i=1,7 do
            local vapor=K.rod(steam,"Wisp",curl(i-1),curl(i),.129-.01*i,white)
            vapor.Transparency=.28+.058*i
            vapor.CastShadow=false
        end
    end
end

return function()
    local root=K.group(nil,"Miso")
    local body=K.group(root,"Coat")
    local coat=K.ball(body,"Jacket",C(0,1.897,-.048),V(3.11,2.841,2.626),indigo)
    K.G.point(coat,"Follow",C(0,.11,-.7))
    K.ball(body,"Apron",C(0,1.523,.679),V(2.462,1.811,1.593),rice)
    local tray=K.group(root,"Serving",C(0,2.207,.264))
    for s=-1,1,2 do
        local foot=C(s*.847,.455,.146)*A(0,s*.252,0)
        K.ball(body,"Boot",foot,V(1.298,.91,1.685),chocolate)
        for i=-1,1 do
            K.ball(body,"Toe",foot*C(.315*i,-.109,.584),V(.422,.526,.567),ink)
        end
        K.ball(tray,"Sleeve",C(s*1.376,1.99,.676)*A(.209,s*.235,.066),V(1.2,1.345,1.817),sea)
        K.ball(tray,"Cuff",C(1.521*s,1.939,1.265)*A(.147,s*.136,0),V(1.059,1.087,.813),mint)
        K.ball(tray,"Paw",C(1.551*s,1.737,1.84),V(.968,1.022,1.343),chocolate)
        for j=-1,1 do
            K.ball(tray,"Finger",C(s*(1.561-.033*j),1.718+.222*j,2.371),V(.569,.358,.465),ink)
        end
    end
    tail(root)
    face(root)
    ramen(tray)
    return root
end
