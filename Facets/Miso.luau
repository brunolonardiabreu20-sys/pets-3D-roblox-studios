--!nonstrict
-- Square ramen service. +Z is forward. The five assembly pivots match the gallery poses.
local K=require(script.Parent.Craft)
local C,A,V=CFrame.new,CFrame.Angles,Vector3.new
local box,tri,cut,line=K.box,K.tri,K.cut,K.line
local red,berry,ginger,fur="EF2844","AC2236","FF8D30","F35219"
local ink,cocoa,rust="1B1029","482034","962436"
local cream,white,peach,pink="FFF1CE","FFFEF6","FFC387","FF796F"
local jade,aqua,night,gold="067B84","53E4C0","182646","FFBE3F"
local diamond=A(0,0,math.pi/4)

local function tail(root)
    local t=K.group(root,"Tail",C(.17,1.31,-1.22))
    -- Wide square bands follow a lifted hook. Adjacent stripes overlap at the bends.
    local stripes={
        {.684,1.19,-1.22,-.29,1.78,.96,rust},
        {1.786,.995,-1.372,.012,1.164,1.236,fur},
        {2.578,1.124,-1.397,.312,1.206,1.372,rust},
        {3.245,1.599,-1.296,.873,1.398,1.478,ginger},
        {3.61,2.364,-1.13,1.377,1.236,1.537,rust},
        {3.652,3.187,-.959,1.73,1.174,1.412,fur},
        {3.402,3.859,-.823,2.121,1.05,1.205,rust},
        {2.952,4.401,-.737,2.338,.954,.989,ginger},
    }
    for _,b in stripes do
        box(t,"Stripe",C(b[1],b[2],b[3])*A(0,0,b[4]),V(b[5],b[6],b[6]*.91),b[7])
    end
    tri(t,"BrushTip",V(3.19,4.626,-.738),V(2.588,4.053,-.738),V(2.175,4.997,-.738),cream,nil,.813)
end

local function headband(h)
    local f=C(0,5.454,.079)*A(0,0,-.058)
    box(h,"Silk",f,V(4.405,.594,3.221),red)
    box(h,"Fold",f*C(0,-.218,0),V(4.436,.128,3.241),berry)
    box(h,"Edge",f*C(0,.195,0),V(4.457,.067,3.249),cream)
    local medal=f*C(0,.039,1.64)*diamond
    box(h,"Badge",medal,V(.659,.659,.104),gold)
    box(h,"Cotton",medal*C(0,0,.071),V(.518,.518,.07),cream)
    box(h,"Sun",medal*C(0,0,.146),V(.293,.293,.088),red)
    local knot=K.group(h,"Knot",C(-1.92,5.53,.445))
    box(knot,"Tie",C(-2.192,5.487,.539)*A(.156,.25,-.168),V(.632,.686,.806),berry)
    for i,angle in {-.38,.647} do
        local k=C(-2.303,5.52,.539)*A(0,-.133,angle)
        box(knot,"Ribbon",k*C(-.627,0,0),V(1.465,.403,.339),red)
        box(knot,"Border",k*C(-1.12,0,0),V(.097,.428,.357),cream)
        for s=-1,1,2 do
            tri(knot,"SplitEnd",k*V(-1.326,0,0),k*V(-1.337,s*.2,0),
                k*V(-1.624,s*.2,0),if i==1 then red else berry,nil,.328)
        end
    end
end

local function face(root)
    local h=K.group(root,"Head",C(0,3.029,.054))
    cut(h,"Ginger",C(0,4.334,.081),V(4.301,3.207,3.064),fur,.395)
    for s=-1,1,2 do
        local function p(x,y,z) return V(s*x,y,z) end
        -- The outer ear has a deep base and progressively inset planes of color.
        tri(h,"Ear",p(.745,5.544,-.2),p(2.294,5.435,-.2),p(2.133,6.943,-.2),rust,nil,.944)
        tri(h,"Fleece",p(.78,5.579,.243),p(2.297,5.46,.243),p(2.135,6.952,.243),cream,nil,.338)
        tri(h,"EarShadow",p(1.101,5.657,.43),p(2.084,5.571,.43),p(1.993,6.532,.43),cocoa,nil,.095)
        tri(h,"InnerEar",p(1.372,5.69,.484),p(1.974,5.638,.484),p(1.91,6.169,.484),pink,nil,.05)
        tri(h,"Sideburn",p(1.88,4.687,.704),p(1.78,3.422,.704),p(2.685,4.157,.704),ginger,nil,1.723)
        tri(h,"Tuft",p(1.65,4.144,1.122),p(1.55,2.995,1.122),p(2.811,4.042,1.122),cream,nil,1.102)
        tri(h,"Fringe",p(1.286,3.89,1.144),p(1.645,2.793,1.144),p(2.563,3.429,1.144),peach,nil,.916)
        tri(h,"Cheek",p(.425,3.094,1.656),p(1.766,4.179,1.656),p(2.121,3.257,1.656),cream,nil,.096)
        local eye=C(1.029*s,4.299,1.724)
        box(h,"Mark",eye*A(0,0,s*.156),V(1.134,1.297,.137),rust)
        tri(h,"Tear",p(.663,3.959,1.738),p(1.523,3.995,1.738),p(1.494,3.108,1.738),rust,nil,.137)
        box(h,"Lash",eye*C(0,.02,.104),V(.864,1.002,.167),ink)
        box(h,"Iris",eye*C(0,-.271,.196),V(.702,.277,.056),"CF6321")
        box(h,"Pupil",eye*C(0,-.136,.206),V(.489,.224,.062),ink)
        box(h,"Catchlight",eye*C(-.161,.225,.211),V(.293,.293,.077),white)
        box(h,"Glint",eye*C(.195,-.167,.248),V(.113,.113,.046),cream)
        box(h,"Brow",eye*C(.052*s,.686,-.08)*A(0,0,.181*s),V(.66,.183,.112),cream)
        box(h,"Blush",C(1.833*s,3.879,1.725)*A(0,0,.134*s),V(.426,.182,.093),pink)
        box(h,"Whisker",C(1.916*s,3.668,1.743)*A(0,0,.125*s),V(.243,.068,.071),peach)
        tri(h,"CrownTuft",p(.338,5.837,-.087),p(1.171,5.795,-.087),p(.734,6.155,-.087),ginger,nil,1.247)
    end
    cut(h,"Muzzle",C(0,3.642,1.809),V(1.634,1.014,.539),cream,.215)
    box(h,"Nose",C(0,4.044,2.11),V(.611,.252,.249),ink)
    tri(h,"NoseTip",V(-.29,3.959,2.119),V(.29,3.959,2.119),V(0,3.765,2.119),ink,nil,.192)
    box(h,"Shine",C(-.133,4.096,2.247),V(.148,.074,.037),white)
    box(h,"Smile",C(0,3.581,2.096),V(.497,.321,.088),cocoa)
    box(h,"Tongue",C(0,3.457,2.133),V(.327,.148,.084),pink)
    headband(h)
end

local function bowl(tray)
    local f=C(0,1.948,2.339)*A(.201,0,0)
    local soup=K.group(tray,"Ramen",f)
    local function slab(n,height,x,y,z,t)
        return box(soup,n,f*C(0,height,0),V(x,y,z),t)
    end
    slab("Foot",-.862,1.892,.18,1.373,jade)
    slab("Base",-.674,2.285,.241,1.678,night)
    slab("GoldLine",-.518,2.615,.113,1.913,gold)
    slab("Glaze",-.284,2.967,.398,2.116,night)
    slab("Rim",-.021,3.293,.182,2.358,aqua)
    slab("Porcelain",.086,3.157,.102,2.244,cream)
    local broth=slab("Broth",.147,2.936,.061,2.042,"E86C23")
    K.G.point(broth,"SteamOrigin",f*C(0,.233,0))
    for j=-3,3 do
        box(soup,"Enamel",f*C(j*.412,-.301,1.067)*diamond,V(.177,.177,.047),if j%2==0 then gold else cream)
    end
    for j=0,2 do
        local function noodle(x,z) return f*V(x,.203+j*.012,z+j*.201) end
        line(soup,"Noodle",noodle(-1.305,-.475),noodle(-.322,-.613),.11,.086,"FFDA71")
        line(soup,"Noodle",noodle(-.322,-.613),noodle(.285,-.202),.11,.086,"FFDA71")
        line(soup,"Noodle",noodle(.285,-.202),noodle(1.263,-.485),.11,.086,"FFDA71")
    end
    local egg=f*C(-.757,.296,.314)*A(.35,.213,0)
    cut(soup,"Egg",egg*A(math.pi/2,0,0),V(1.083,1.142,.278),white,.187)
    box(soup,"Yolk",egg*C(0,.197,0),V(.623,.223,.619),gold)
    local cake=f*C(.461,.264,.344)*A(.382,-.154,0)
    box(soup,"FishCake",cake,V(.814,.233,.816),cream)
    local path={{0,0},{-.143,0},{-.143,-.179},{.203,-.179},{.203,.203},{-.231,.203}}
    for i=2,#path do
        local a,b=path[i-1],path[i]
        line(soup,"Spiral",cake*V(a[1],.142,a[2]),cake*V(b[1],.142,b[2]),.091,.061,"F54773")
    end
    for j=1,2 do
        local leaf=f*C(-1.124+.407*(j-1),.452,-.727)*A(-.24,.112,.568-j*.224)
        box(soup,"Nori",leaf,V(.464,.862,.103),"133F48")
        box(soup,"Fold",leaf*C(-.107,.056,.053),V(.062,.665,.051),"307A6A")
    end
    for i,v in {{-.222,.783},{.119,.825},{.734,.819},{1.161,.458},{1.217,.116},{-.245,-.467}} do
        box(soup,"Scallion",f*C(v[1],.25,v[2])*A(0,i*.724,0),V(.194,.173,.22),if i%2==0 then "44B95D" else "8EE25F")
    end
    for j=0,1 do
        local a=f*V(.652+.275*j,.185,-.316+.194*j)
        local b=V(2.847+.441*j,3.491-.298*j,2.873+.131*j)
        line(soup,"Chopstick",a,b,.122,.122,gold)
        line(soup,"Lacquer",a:Lerp(b,.683),b,.145,.145,red)
        line(soup,"IvoryBand",a:Lerp(b,.809),a:Lerp(b,.861),.154,.154,cream)
    end
    local steam=K.group(soup,"Steam",f*C(-1,.36,.074))
    for j=0,1 do
        local x=-1.206-.298*j
        for i=1,4 do
            local function curl(k)
                return V(x-.103*k+.133*(k%2),2.244+k*(.257-.05*j),2.764-.24*j)
            end
            local w=line(steam,"Vapor",curl(i-1),curl(i),.114-.008*i,.084,white)
            w.Transparency=.253+.109*i
            w.CastShadow=false
        end
    end
end

return function()
    local root=K.group(nil,"Miso")
    local coat=K.group(root,"Coat")
    local jacket=box(coat,"Jacket",C(0,1.897,-.048),V(2.773,2.419,2.219),night)
    K.G.point(jacket,"Follow",C(0,.11,-.7))
    box(coat,"Apron",C(0,1.606,1.044),V(2.198,1.667,.239),cream)
    local tray=K.group(root,"Serving",C(0,2.207,.264))
    for s=-1,1,2 do
        local foot=C(s*.803,.417,.219)*A(0,s*.184,0)
        box(coat,"Boot",foot,V(1.143,.834,1.684),cocoa)
        box(coat,"Sole",foot*C(0,-.267,.105),V(1.178,.265,1.615),ink)
        for j=-1,1 do
            box(coat,"Toe",foot*C(.331*j,-.038,.684),V(.287,.451,.569),ink)
        end
        box(coat,"Lapel",C(.407*s,2.514,1.175)*A(0,0,-.742*s),V(.324,1.218,.13),jade)
        box(tray,"Sleeve",C(s*1.439,1.918,.581)*A(.238,.108*s,0),V(1.145,1.075,1.924),jade)
        box(tray,"Cuff",C(s*1.601,1.646,1.445)*A(.218,.076*s,0),V(1.066,.948,.552),aqua)
        box(tray,"Paw",C(s*1.681,1.529,2.014),V(.791,.858,1.272),cocoa)
        for j=-1,1 do
            box(tray,"Finger",C(s*1.747,1.483+.217*j,2.635),V(.543,.179,.436),ink)
        end
    end
    tail(root)
    face(root)
    bowl(tray)
    return root
end
