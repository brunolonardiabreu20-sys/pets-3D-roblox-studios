"""Prism bestiary. Four rigid, angular creature studies in authoring studs."""
from math import atan2, cos, degrees, radians, sin


def _mid(a, b, t=.5):
    return tuple((1-t)*x+t*y for x,y in zip(a,b))


def _facet(m, name, a, b, c, d, colors, group="Root"):
    """Join three base vertices to a point, tinting each visible face."""
    for p,q,shade in ((a,b,0), (b,c,1), (c,a,2)):
        m.tri(name,p,q,d,colors[shade],.055,group)


def pet06(m):
    """Onyx, a hunting cat with flared temples, heavy shoulders and split sabers."""
    m.view=(1.26,.36,1)
    m.hero=.26
    ink,base,fur,cool,glint="100E21","231A39","39305A","544882","867BC3"
    red,fire,sun,cream,ivory="AC2254","FF5B21","FFD348","FFF0C0","FFFBE7"
    box,line,cut,tri=m.box,m.line,m.cut,m.tri
    # The spine slopes towards the head while the scapulae stand proud.
    cut("Ribcage",(0,1.859,-.461),(1.874,1.597,3.273),base,.347,(5,0,0))
    cut("Scapula",(0,2.133,.716),(2.132,2.148,1.538),fur,.372,(12,0,0))
    box("Chest",(0,1.456,1.384),(1.447,.842,.571),base,(14,0,0))
    box("Spine",(0,2.672,-1.082),(1.183,.248,1.686),fur,(4,0,0))
    for s in (-1,1):
        for j in range(3):
            z=-1.309+.521*j
            tri("FlankStripe",(.947*s,2.277,z),(.947*s,2.22,z+.307),
                (.947*s,1.517,z+.408),cool,.068)
        # Weight sits on the haunch and a low, forward-reaching wrist.
        cut("Haunch",(.765*s,1.877,-1.543),(1.091,1.716,1.433),fur,.264,(-11,0,0))
        box("HaunchLight",(1.317*s,2.203,-1.492),(.071,.219,.794),cool,(-23,0,0))
        hock=(.975*s,.843,-2.145+.2*s)
        heel=(1.012*s,.308,-1.744+.189*s)
        line("HindShin",(.83*s,1.648,-1.48),hock,.744,.691,base)
        line("Hock",(hock[0],hock[1]+.181,hock[2]-.114),heel,.59,.499,fur)
        wrist=(1.176*s,.408,1.473+.555*s)
        elbow=(1.024*s,1.377,.246+.251*s)
        cut("Deltoid",(.987*s,2.191,.816+.153*s),(.978,1.791,1.313),fur,.259,(14,0,0))
        line("UpperArm",(.983*s,2.387,.965+.147*s),elbow,.879,.937,base)
        line("Forearm",elbow,wrist,.774,.723,fur)
        line("WristBand",_mid(elbow,wrist,.613),_mid(elbow,wrist,.808),.848,.807,ink)
        line("WristTrim",_mid(elbow,wrist,.737),_mid(elbow,wrist,.801),.871,.821,fire)
        for k in range(2):
            z=.41+.382*k+.153*s
            tri("ShoulderSlash",(1.483*s,2.532,z),(1.483*s,2.433,z+.259),
                (1.483*s,1.959,z-.222),cool if k==0 else fire,.068)
        for joint,reach in ((heel,.9),(wrist,1.02)):
            x,_,z=joint
            box("Paw",(x,.307,z+.149),(.948*reach,.614,1.022*reach),base)
            for j in (-1,0,1):
                tx=x+j*.307*reach
                tz=z+(.638-.071*abs(j))*reach
                box("Digit",(tx,.242,tz),(.29*reach,.448,.472*reach),fur)
                tri("Claw",(tx,.32,tz+.194*reach),(tx,.108,tz+.169*reach),
                    (tx,.035,tz+.472*reach),cream,.146)
    m.joint("Tail",(0,2.191,-1.857),rot=(8,-29,0))
    path=[(0,2.19,-1.917),(.22,2.51,-2.574),(.72,2.955,-2.989),
          (1.287,3.126,-3.479),(1.606,3.011,-4.016),(1.716,2.662,-4.357)]
    for i,(a,b) in enumerate(zip(path,path[1:])):
        r=.419-.033*i
        line("TailVertebra",_mid(a,b,-.118),_mid(a,b,1.117),r,r,fur,"Tail")
        line("TailRing",_mid(a,b,.324),_mid(a,b,.631),r+.026,r+.026,
             fire if i==4 else ink,"Tail")
    # The skull can tilt without lowering either saber through the ground.
    h="Head"
    m.joint(h,(0,2.135,1.265),rot=(-4,12,-3))
    cut("Skull",(0,1.999,2.046),(2.581,2.063,1.648),fur,.397,group=h)
    box("Jaw",(0,1.306,2.903),(1.528,.436,.965),ink,group=h)
    box("Chin",(0,1.149,3.195),(1.211,.216,.515),cool,group=h)
    for s in (-1,1):
        tri("Ear",(.593*s,2.88,1.945),(1.347*s,2.622,1.945),
            (1.316*s,3.595,1.945),base,.474,h)
        tri("InnerEar",(.849*s,2.954,2.192),(1.228*s,2.84,2.192),
            (1.221*s,3.358,2.192),red,.052,h)
        tri("Temple",(.946*s,2.631,2.55),(1.733*s,2.526,2.55),
            (1.297*s,1.712,2.55),base,.541,h)
        tri("Ruff",(.913*s,2.019,2.537),(1.666*s,1.86,2.537),
            (1.047*s,1.134,2.537),cool,.553,h)
        for i in range(2):
            z=1.57+.334*i
            tri("TempleSlash",(1.298*s,2.59,z),(1.298*s,2.581,z+.234),
                (1.298*s,1.985,z-.104),glint,.071,h)
        box("Mask",(.663*s,2.222,2.914),(.949,.684,.134),ink,(0,0,12*s),h)
        box("AmberEye",(.668*s,2.206,3.001),(.724,.402,.071),fire,(0,0,12*s),h)
        box("GoldenEye",(.662*s,2.223,3.043),(.57,.321,.047),sun,(0,0,12*s),h)
        box("Slit",(.627*s,2.231,3.084),(.123,.361,.048),ink,group=h)
        box("Catchlight",(.713*s,2.308,3.119),(.105,.109,.033),ivory,group=h)
        box("Brow",(.609*s,2.547,3.028),(1.244,.24,.302),base,(0,0,18*s),h)
        tri("Whisker",(.711*s,1.859,2.923),(1.486*s,1.989,2.923),
            (1.141*s,1.579,2.923),glint,.121,h)
        cut("Muzzle",(.46*s,1.671,3.128),(.902,.657,.756),cool,.167,group=h)
        for j in range(2):
            box("Freckle",((.449+.165*j)*s,1.666-.095*j,3.52),(.083,.083,.063),base,group=h)
        # Wide saber roots become long chisel points curling back in profile.
        box("FangRoot",(.668*s,1.188,3.326),(.358,.554,.368),cream,(0,0,5*s),h)
        tri("Saber",(.519*s,.995,3.292),(.85*s,.995,3.292),
            (.746*s,.167,3.292),ivory,.294,h)
    tri("Nose",(-.398,1.941,3.527),(.398,1.941,3.527),(0,1.578,3.527),ink,.194,h)
    tri("NoseLight",(-.176,1.911,3.634),(.198,1.911,3.634),(.011,1.803,3.634),red,.051,h)
    for j in range(3):
        x=.342*(j-1)
        tri("CrownStripe",(x-.122,3.028,2.889),(x+.122,3.028,2.889),
            (x,2.584+.182*abs(j-1),2.889),base,.063,h)


def pet07(m):
    """Tourmaline. All tail links rotate about the previous link's endpoint."""
    m.view=(1.17,.435,1)
    m.hero=.32
    shadow,night,teal,mint,ice="140D31","222059","117480","17D4CA","B8FFF7"
    berry,pink,rose,pearl,gold="732263","EB3296","FF83CD","FFF0EC","FFB52A"
    box,line,cut,tri=m.box,m.line,m.cut,m.tri
    cut("Abdomen",(0,1.123,-.412),(1.926,1.237,2.477),night,.323)
    for j in range(4):
        z=-1.37+.489*j
        w=1.64+.211*min(j,2)
        cut("Carapace",(0,1.381+.026*j,z),(w,.955,.442),teal,.221)
        box("DorsalGem",(0,1.884+.026*j,z),(.304,.105,.303),mint,(0,45,0))
    cut("Cephalothorax",(0,1.304,1.066),(2.318,1.514,1.422),night,.344)
    for s,side in ((-1,"L"),(1,"R")):
        for j in range(4):
            z=-1.357+j*.545
            x=2.102+.318*sin(j*1.023)
            joint=(s*x,1.441-.098*j,z+(j-2.021)*.392)
            toe=(s*(x+.384),.142,joint[2]-.331+.154*j)
            line("Femur",(.691*s,1.015,z),joint,.313,.325,teal)
            box("Knee",joint,(.413,.393,.443),mint,(0,29*s,0))
            line("Tibia",joint,toe,.235,.286,night)
            box("Foot",toe,(.329,.284,.418),shadow)
        box("Lens",(.632*s,1.452,1.806),(.647,.594,.163),shadow,(0,0,8*s))
        box("Eye",(.614*s,1.417,1.919),(.411,.394,.098),gold,(0,0,8*s))
        box("Light",(.55*s,1.466,1.986),(.183,.217,.059),pearl)
        box("EyeRidge",(.628*s,1.807,1.899),(.94,.181,.218),mint,(0,0,16*s))
        tri("Mandible",(.078*s,1.182,1.907),(.455*s,1.194,1.907),
            (.163*s,.611,1.907),ice,.341)
        # Pincers are outboard of the full stinger sweep by construction.
        g="Claw"+side
        m.joint(g,(.839*s,1.201,.817),rot=(0,-6*s,-6*s))
        line("Arm",(.82*s,1.214,.797),(1.856*s,1.082,1.718),.543,.585,night,g)
        box("Socket",(1.669*s,1.109,1.549),(.736,.753,.739),gold,(0,28*s,0),g)
        cut("Palm",(2.323*s,1.25,2.138),(1.58,1.27,1.343),teal,.302,(0,-9*s,0),g)
        box("CrystalSeat",(2.255*s,1.887,2.169),(.785,.128,.766),berry,(0,37*s,0),g)
        _facet(m,"PalmCrystal",(1.802*s,1.936,2.169),(2.484*s,1.936,2.599),
               (2.608*s,1.936,1.782),(2.29*s,2.445,2.17),(rose,pink,berry),g)
        # Black undersides and bright bevels frame the forked negative space.
        for j,(a,b,c) in enumerate([((2.49,2.47),(3.013,2.788),(2.412,3.962)),
                                    ((1.53,2.496),(2.092,2.544),(1.727,3.727))]):
            tri("Pincer",(a[0]*s,1.337,a[1]),(b[0]*s,1.337,b[1]),
                (c[0]*s,1.337,c[1]),mint,.682,g)
            inset=_mid(_mid(a,b),c,.31)
            edge=[(x*s,1.684,z) for x,z in (_mid(p,inset,.188) for p in (a,b,c))]
            tri("Edge",*edge,ice,.046,g)
    box("Forehead",(0,1.814,1.868),(.409,.41,.188),pink,(0,0,45))
    pts=[(0,1.38,-1.45),(0,1.96,-2.27),(0,2.99,-2.56),(0,4,-2.22),
         (0,4.59,-1.39),(0,4.5,-.25)]
    parent="Root"
    for j,(a,b,angle) in enumerate(zip(pts,pts[1:],(11,13,3,-6,4)),1):
        g="Tail"+str(j)
        m.joint(g,a,(angle,0,0),parent=parent)
        width=.933-.066*j
        line("Vertebra",a,b,width,width,teal,g)
        line("Ring",_mid(a,b,.591),_mid(a,b,.802),width+.072,width+.072,mint,g)
        box("Knuckle",a,(width*.933,)*3,night,(degrees(atan2(a[1]-b[1],b[2]-a[2])),0,0),g)
        for s in (-1,1):
            x,y,z=_mid(a,b,.256)
            box("Inlay",(width*.505*s,y,z),(.078,.241,.241),gold,(45,0,0),g)
        parent=g
    cut("VenomCrystal",(0,4.457,-.235),(.976,.886,.904),berry,.242,group=parent)
    for s in (-1,1):
        tri("CrystalFacet",(s*.501,4.236,-.612),(s*.501,4.688,-.147),
            (s*.501,4.243,.188),pink,.071,parent)
    _facet(m,"Stinger",(-.392,4.329,-.115),(.392,4.329,-.115),(0,4.712,.147),
           (0,3.799,.45),(pink,rose,pearl),parent)


def pet08(m):
    """Tempo. Fan blades fold aft about fixed, concentric escapement pins."""
    m.view=(.66,.235,1)
    m.hero=.012
    ink,indigo,blue,sea,turq,sky="121331","292957","125588","138F9C","20DDD0","ADFFEA"
    copper,brass,gold,white,ruby="954230","DB8127","FFD253","FFF9DF","EB2951"
    box,line,cut,tri=m.box,m.line,m.cut,m.tri
    cut("Hull",(0,2.074,-.201),(1.712,2.054,1.771),blue,.47,(-20,0,0))
    cut("Gorget",(0,2.964,.413),(1.568,1.106,1.252),sea,.245,(-14,0,0))
    cut("HeadCasing",(0,3.617,.837),(1.949,1.665,1.566),turq,.424)
    # Two brass feet and the swept tail balance the large upper silhouette.
    for s in (-1,1):
        line("Ankle",(.43*s,1.678,-.429),(.387*s,.713,-.361),.239,.258,copper)
        line("Instep",(.387*s,.713,-.361),(.382*s,.214,.032),.192,.167,gold)
        box("Joint",(.387*s,.713,-.361),(.355,.338,.347),brass,(24,0,0))
        box("Foot",(.385*s,.133,.026),(.383,.266,.721),copper)
        for j in (-1,1):
            line("Toe",(.385*s+.092*j,.107,.214),(.385*s+.216*j,.107,.775),.145,.178,gold)
        # Tail vanes and crown sweep in opposite directions.
        tri("Rudder",(.161*s,1.697,-.688),(.761*s,1.915,-.821),
            (1.199*s,.517,-2.958),sea,.183)
        line("Quill",(.528*s,1.832,-.772),(1.199*s,.517,-2.958),.094,.232,gold)
        tri("Crest",(.44*s,4.153,1.254),(.44*s,4.265,-.046),(.44*s,4.788,-.517),blue,.38)
        line("CrownEdge",(.44*s,4.226,1.232),(.44*s,4.813,-.512),.146,.089,gold)
    tri("TailFin",(-.57,1.79,-.808),(.57,1.79,-.808),(0,.354,-3.346),indigo,.194)
    line("TailNeedle",(0,1.577,-1.064),(0,.354,-3.346),.164,.244,turq)
    for s,side in ((-1,"L"),(1,"R")):
        box("EyeSurround",(.582*s,3.622,1.639),(.669,.787,.132),ink,(0,0,9*s))
        box("Lens",(.582*s,3.581,1.73),(.395,.351,.093),blue,(0,0,9*s))
        box("Spark",(.493*s,3.78,1.764),(.231,.235,.081),white)
        box("Shine",(.682*s,3.504,1.806),(.109,.109,.061),sky)
        box("Brow",(.612*s,4.081,1.627),(.747,.128,.172),blue,(0,0,11*s))
        box("Cheek",(.607*s,3.127,1.629),(.437,.119,.084),gold)
        box("Temple",(.979*s,3.645,.719),(.111,.79,.801),blue,(45,0,0))
        box("Winder", (1.064*s,3.645,.719),(.183,.569,.562),brass,(45,0,0))
        box("Screw",(1.166*s,3.645,.719),(.112,.284,.303),gold)
        # Each feather is a separate three-dimensional blade of the fan.
        g="Wing"+side
        pivot=(s*1.032,2.773,-.013)
        m.joint(g,pivot,rot=(0,s*76,-s*43))
        box("Bearing",(.89*s,2.773,-.013),(.597,.641,.548),copper,(0,0,45))
        box("Dovetail",pivot,(.615,.635,.67),gold,(0,0,45),g)
        def pt(dx,dy,dz):
            return (s*(1.032+dx),2.773+dy,-.013+dz)
        tips=[(3.342,2.203),(3.268,1.266),(3.07,.372),(2.752,-.431),(2.182,-1.04)]
        sockets=[(.15,.19),(.46,.12),(.664,0),(.658,-.191),(.453,-.328),(.121,-.255)]
        for j,(x,y) in enumerate(tips):
            d=.135-.046*j
            root=(.359,.099-.076*j)
            # A wide step below each tip keeps the blades legible at distance.
            a=pt(*sockets[j],d)
            b=pt(x,y,d)
            c=pt(x-.712,y-.626+j*.061,d)
            e=pt(*sockets[j+1],d)
            tri("Vane",a,b,c,[sea,blue,sea,blue,indigo][j],.188,g)
            tri("Heel",a,c,e,indigo,.185,g)
            line("LeadingEdge",pt(*root,d+.064),b,.098,.118,gold if j==0 else brass,g)
            tri("Tip",b,c,pt(x-.973,y-.411+j*.107,d+.116),
                sky if j%2==0 else turq,.065,g)
        line("Spar",pt(.058,.044,.245),pt(1.703,1.123,.245),.156,.182,gold,g)
        box("Crank",pt(.741,.497,.262),(.461,.462,.224),copper,(0,0,45),g)
        box("Rivet",pt(.741,.497,.401),(.245,.247,.104),gold,(0,0,45),g)
        box("Hinge",pt(0,0,.372),(.483,.48,.132),ink,(0,0,45),g)
        box("Pin",pt(0,0,.48),(.244,.25,.121),ruby,(0,0,45),g)
    # The long bill and clock face stay readable against both open and shut wings.
    _facet(m,"Bill",(-.26,3.571,1.596),(.26,3.571,1.596),(0,3.293,1.67),
           (0,2.943,4.181),(gold,brass,copper))
    box("ForeheadGem",(0,4.117,1.679),(.306,.307,.203),ruby,(0,0,45))
    cut("WatchCase",(0,2.024,.964),(1.581,1.583,.252),brass,.414)
    cut("Dial",(0,2.024,1.102),(1.34,1.343,.155),indigo,.371)
    for k in range(12):
        a=radians(k*30)
        box("Tick",(.537*sin(a),2.024+.537*cos(a),1.203),(.075,.164 if k%3==0 else .1,.071),
            gold if k%3==0 else sky,(0,0,-30*k))
    for x,y,z in ((.323,2.285,1.244),(-.218,2.185,1.267)):
        line("ClockHand",(0,2.024,z),(x,y,z),.078,.095,white)
    box("DialJewel",(0,2.024,1.288),(.222,.233,.142),ruby,(0,0,45))


def pet10(m):
    """Rime. The removable mantle stops behind the neck and leaves a complete rhino."""
    m.view=(1.524,.462,1)
    m.hero=.28
    dark,basalt,stone,ridge,lip="162138","36415B","5D7393","849BB4","AFC0CB"
    blue,deep,ice,frost,white,gold="2187BA","114B89","51E8FC","ADF9FF","F7F9E2","FFC754"
    box,line,cut,tri=m.box,m.line,m.cut,m.tri
    cut("Barrel",(0,1.981,-.517),(2.731,2.16,3.752),stone,.462)
    cut("Withers",(0,2.432,.371),(2.809,1.909,1.834),stone,.433,(-4,0,0))
    cut("Neck",(0,2.037,1.39),(1.928,1.617,1.584),basalt,.332)
    cut("Rump",(0,1.97,-1.941),(2.566,1.978,1.273),stone,.462)
    line("Tail",(0,2.173,-2.452),(.242,1.001,-2.888),.178,.143,basalt)
    tri("Tuft",(.133,1.296,-2.821),(.105,.665,-2.807),(.479,.798,-2.807),dark,.311)
    for s in (-1,1):
        for k,z in enumerate((-1.77,.818)):
            x=(.906+.1*k)*s
            z+=.106*s
            cut("Leg",(x,1.215,z),(1.132,2.1,1.156),stone,.18)
            box("Knee",(x,.808,z+.072),(1.19,.404,1.162),ridge)
            cut("Foot",(x,.365,z+.08),(1.22,.73,1.36),basalt,.184)
            for j in (-1,0,1):
                box("Toenail",(x+.349*j,.213,z+.761-.067*abs(j)),(.283,.388,.348),lip)
        tri("HipFold",(1.379*s,1.662,-1.531),(1.379*s,2.54,-1.573),
            (1.379*s,1.937,-1.137),basalt,.083)
        box("ShoulderFold",(1.429*s,2.361,.518),(.096,.748,.197),basalt,(-26,0,0))
    # A broad upper horn and a secondary horn share their roots with the snout.
    h="Head"
    m.joint(h,(0,2.075,1.513),rot=(0,23,0))
    cut("Cheeks",(0,2.029,2.345),(2.286,1.784,1.362),stone,.376,group=h)
    cut("Jaw",(0,1.219,2.922),(1.91,1.015,1.898),basalt,.212,group=h)
    cut("Muzzle",(0,1.609,3.285),(2.156,1.038,1.573),ridge,.227,group=h)
    box("Chin",(0,.894,3.687),(1.479,.296,.631),lip,group=h)
    box("Lip",(0,1.101,4.03),(1.624,.12,.115),dark,group=h)
    for s in (-1,1):
        tri("Ear",(.63*s,2.609,2.078),(1.012*s,2.406,2.078),
            (1.654*s,3.484,2.078),basalt,.432,h)
        tri("InnerEar",(.859*s,2.674,2.309),(.996*s,2.573,2.309),
            (1.432*s,3.235,2.309),lip,.062,h)
        box("EyeSocket",(.822*s,2.385,3.016),(.599,.493,.197),dark,(0,0,9*s),h)
        box("Iris",(.844*s,2.354,3.129),(.301,.266,.089),gold,group=h)
        box("Pupil",(.84*s,2.37,3.172),(.12,.229,.072),basalt,group=h)
        box("Glint",(.783*s,2.451,3.232),(.097,.112,.061),white,group=h)
        box("Eyebrow",(.844*s,2.689,3.122),(.735,.21,.339),basalt,(0,0,17*s),h)
        box("Nostril",(.597*s,1.667,4.096),(.376,.268,.126),dark,(0,0,22*s),h)
        box("Cheekbone",(1.121*s,1.984,2.535),(.187,.317,.719),ridge,(16,0,0),h)
    for y,z,w,height,sweep in ((2.075,3.547,.554,1.535,.745),(2.794,2.787,.329,.689,.169)):
        apex=(0,y+height,z+sweep)
        base=[(-w,y,z),(0,y,z-w),(w,y,z),(0,y,z+w)]
        for i in range(4):
            tri("Horn",base[i],base[(i+1)%4],apex,(lip,lip,white,"DEDCBE")[i],.074,h)
    # All crystal plating lives in one removable assembly.
    g="Armor"
    m.joint(g,(0,2.622,-.572))
    for j,(z,y,w,d) in enumerate(((.353,3.362,3.126,1.242),(-.743,3.149,3.039,.893),
                                  (-1.732,3.087,2.908,.984))):
        cut("Mantle",(0,y,z),(w,.462,d),deep,.181,group=g)
        box("IcePlate",(0,y+.242,z),(w-.495,.223,d-.061),blue,group=g)
        box("Ridge",(0,y+.373,z),(.984,.115,d-.042),ice,group=g)
        for s in (-1,1):
            x=1.509+.069*(j==0)
            # Long shield facets sit high enough to clear the forefeet.
            tri("Shield",(s*x,y+.092,z-.523*d),(s*x,y+.11,z+.485*d),
                (s*x,y-1.366+.187*j,z-.201),blue,.295,g)
            tri("ShieldTrim",(s*(x+.155),y+.085,z-.511*d),(s*(x+.155),y+.103,z+.479*d),
                (s*(x+.155),y-1.292+.185*j,z-.196),ice,.069,g)
            tri("ShieldGem",(s*(x+.205),y-.097,z-.321*d),(s*(x+.205),y-.097,z+.221*d),
                (s*(x+.205),y-.966+.12*j,z-.169),frost,.063,g)
            box("Stud",(s*(x+.242),y-.064,z),(.109,.185,.19),gold,(45,0,0),g)
        # The dorsal cluster leans back from the neck.
        w=.417-.043*j
        y+=.347
        _facet(m,"Spire",(-w,y,z+.336),(w,y,z+.336),(0,y,z-.32),
               (0,y+1.186-.254*j,z-.536),(frost,ice,blue),g)
    for s in (-1,1):
        _facet(m,"Pauldron",(.657*s,3.624,.864),(1.252*s,3.459,.836),
               (1.186*s,3.672,-.138),(1.996*s,4.572,-.181),(ice,frost,blue),g)
