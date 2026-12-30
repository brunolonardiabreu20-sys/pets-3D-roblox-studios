"""Prism collection: four articulated guardians, in world-space studs."""
from math import cos, radians, sin


def pet11(m):
    """Three different weather crests over a shared shield and six talons."""
    m.view = (.134, .175, 1)
    m.hero = .25
    ink, indigo, hide, blue = "100F30", "282055", "393483", "504DB4"
    scales, sky, frost = "7173DC", "74DCFF", "DEFEFF"
    gold, white = "FFB91B", "FFF7CB"
    b, c, t = m.box, m.cut, m.tri
    c("Haunches", (0, 1.63, -.38), (3.97, 2.62, 3.38), indigo, .67)
    c("Ruff", (0, 2.12, .41), (4.01, 2.17, 2.42), hide, .66)
    c("Shield", (0, 1.637, 1.58), (2.02, 2.2, .49), blue, .51)
    for k in range(3):
        b("BreastScale", (0, 1.018 + .514*k, 1.79 + .026*k),
          (1.54 + .218*k, .439, .258), scales if k < 2 else sky)
    b("GoldSetting", (0, 1.89, 1.99), (.933, .933, .213), gold, (0, 0, 45))
    b("Gem", (0, 1.89, 2.108), (.709, .709, .154), ink, (0, 0, 45))
    t("ShieldBolt", (-.075, 2.26, 2.21), (.25, 1.848, 2.21), (-.248, 1.883, 2.21), frost, .084)
    t("ShieldBolt", (.247, 1.897, 2.214), (.101, 1.506, 2.214), (-.109, 1.914, 2.214), sky, .086)

    for s in (-1, 1):
        for f in (-1, 1):
            x, z = s*(1.56 if f == 1 else 1.79), f*1.306
            b("Hock", (x, 1.062, z), (1.044, 1.54, 1.147), hide, (f*13, 0, -s*9))
            b("Anklet", (x + .075*s, .77, z), (1.126, .338, 1.248), gold)
            c("Paw", (x + .067*s, .36, z + .201), (1.36, .72, 1.58), indigo, .21)
            for toe in range(-1, 2):
                b("Claw", (x + .067*s + toe*.389, .214, z + 1.013 - abs(toe)*.072),
                  (.297, .401, .58), white)
        c("Shoulder", (s*1.65, 2.004, .712), (1.377, 1.491, 1.832), blue, .306)
        for j in (0, 1):
            t("ShoulderSpike", (s*1.795, 2.626-.626*j, 1.217),
              (s*2.144, 1.943-.532*j, 1.217), (s*(2.84-.11*j), 2.655-.494*j, 1.217),
              sky if j == 0 else scales, .746)
    m.joint("ThunderTail", (0, 1.75, -1.312), rot=(-5, -14, 0))
    for j in range(5):
        b("TailRing", (.29*j, 1.546+.107*j*j, -1.96-.645*j),
          (1.39-.182*j, 1.26-.149*j, 1.13), hide if j%2 else blue, (10*j, -24, 0), "ThunderTail")
    t("TailPoint", (1.21, 3.04, -4.401), (1.31, 3.46, -5.158), (1.71, 4.168, -4.941),
      sky, .387, "ThunderTail")

    for s, name, trim, tip in [(-1, "Bolt", "FF9A25", "FFE852"),
                               (0, "Crown", "00CCFC", "A8FFFF"),
                               (1, "Antler", "B266FF", "FFABF6")]:
        x, y, z = 2.778*s, (4.109 if s else 5.612), (1.21 if s else 1.4)
        base = (1.24*s, 2.293, .474)
        m.joint(name, base, rot=(3 if s else -4, 6*s-3, -6*s), arc=(0, .083, 0))
        m.line("Neck", base, (x, y, z), 1.32, 1.213, hide, name)
        for j in range(3):
            u = (.119+.17*j) if s else (.127+.173*j)
            center = tuple(a+(e-a)*u for a,e in zip(base, (x, y, z)))
            b("Gorget", (center[0], center[1], center[2]+.452), (1.286, .438, .534),
              blue if j != 1 else trim, (0, 0, -37*s), name)
        def p(a,h,d):
            return x+a, y+h, z+d
        def block(label,a,h,d,w,v,l,color,rz=0):
            b(label, p(a,h,d), (w,v,l), color, (0,0,rz), name)
        def fin(label,a,e,f,color,d):
            t(label,p(*a),p(*e),p(*f),color,d,name)
        c("Skull", p(0,0,0), (2.27,1.88,1.836), blue, .373, group=name)
        c("Chin", p(0,-.688,.796), (1.571,.561,1.157), indigo, .178, group=name)
        block("Mouth",0,-.639,1.365,1.309,.441,.109,ink)
        block("Tongue",0,-.772,1.429,.62,.114,.043,"FF5489")
        c("Nose",p(0,-.316,1.224),(1.59,.627,.815),scales,.164,group=name)
        for k in (-1,1):
            fin("CheekFin",(k*.879,.11,.12),(k*.904,.697,.12),
                (k*1.525,.903,.12),trim,.53)
            fin("Scale",(k*.931,-.36,.824),(k*.83,.125,.824),
                (k*1.321,-.133,.824),hide,.196)
            block("Eye",k*.604,.215,.925,.557,.601,.194,ink)
            block("Iris",k*.573,.156,1.03,.32,.404,.079,trim)
            block("Pupil",k*.512,.218,1.083,.178,.369,.061,ink)
            block("Spark",k*.691,.314,1.106,.143,.143,.059,frost)
            block("Brow",k*.572,.574,1.055,.985,.245,.256,indigo,k*(17+5*s))
            block("Nostril",k*.448,-.276,1.649,.204,.125,.071,indigo,k*12)
            fin("Fang",(k*.665,-.551,1.502),(k*.394,-.551,1.502),
                (k*.476,-.935,1.502),white,.137)
            if s == -1:
                fin("ThunderFork",(k*.43,.776,.082),(k*.89,.694,.082),
                    (k*1.238,1.478,.082),trim,.461)
                fin("ThunderProng",(k*1.234,1.47,.09),(k*.698,1.207,.09),
                    (k*.744,1.837,.09),tip,.299)
            elif s == 0:
                fin("IceSpear",(k*.445,.757,.024),(k*.93,.698,.024),
                    (k*1.265,1.986,.024),trim,.502)
                fin("FrostEdge",(k*.564,.818,.303),(k*.855,.94,.303),
                    (k*1.264,1.986,.303),tip,.09)
                block("Diadem",k*.346,.946,.58+k*.019,.833,.177,.336,gold,24*k)
            else:
                block("AntlerBase",k*.801,1.083,-.02,.248,.971,.396,trim,-22*k)
                block("AntlerTip",k*.847,1.683,-.021,.205,.556,.311,tip,26*k)
                fin("AntlerTine",(k*.706,1.129,-.069),(k*1.031,1.45,-.069),
                    (k*1.464,1.521,-.069),tip,.221)
        if s == 0:
            fin("RoyalHorn",(-.298,.877,.179),(.298,.877,.179),(0,1.746,.179),gold,.474)
        block("Crest",0,.605,.97,.393,.393,.207,trim,45)
        block("CrestLight",0,.614,1.08,.217,.217,.063,tip,45)


def pet12(m):
    """The counter-rotating arm rig gives both fists flat contact at full lean."""
    m.view = (.322, .198, 1)
    m.hero = .98
    ink, pelt, charcoal, ash = "160E25", "30223F", "4A3B5F", "695979"
    lava, magma, fire, heat, ivory = "AD1331","FB3921","FF9019","FFEF61","FFF3C8"
    b, c, t = m.box, m.cut, m.tri
    hip, shoulder, drop, angle = 1.97, 4.218, .322, 36
    m.joint("Pitch", (0,hip,0), rot=(angle,0,0), move=(0,-drop,.235))
    m.joint("Gaze", (0,4.551,.621), rot=(-31,-8,0), parent="Pitch")
    c("Pelvis",(0,1.62,-.129),(2.55,1.327,1.619),pelt,.283)
    c("Barrel",(0,3.23,.011),(3.81,3.09,2.22),ink,.718,group="Pitch")
    c("Mantle",(0,4.127,-.078),(4.164,1.99,2.016),pelt,.502,group="Pitch")
    for j in range(2):
        b("Abdomen",(0,2.23+j*.498,1.043),(1.789+.414*j,.396,.281),charcoal,group="Pitch")
    b("Core",(0,3.497,1.241),(.82,.82,.268),magma,(0,0,45),"Pitch")
    b("Heart",(0,3.49,1.401),(.519,.519,.143),heat,(0,0,45),"Pitch")
    for s in (-1,1):
        b("Thigh",(1.013*s,1.287,-.146),(.984,1.657,1.11),pelt,(6,0,s*9))
        c("Knee",(1.216*s,.957,.075),(1.134,.948,1.093),charcoal,.269)
        b("Ankle",(1.232*s,.642,-.017),(1.043,.369,1.214),lava)
        c("Foot",(s*1.286,.327,.24),(1.396,.654,1.889),pelt,.213)
        for j in (-1,0,1):
            b("Toe",(s*1.286+.389*j,.214,1.165-.09*abs(j)),(.333,.418,.466),ink)
            b("Claw",(s*1.286+.389*j,.307,1.368-.09*abs(j)),(.242,.186,.128),ash)
        b("Chest",(s*1.093,3.726,1.036),(1.576,1.187,.48),charcoal,(0,0,12*s),"Pitch")
        t("CinderStreak",(s*.375,3.522,1.286),(s*.66,3.816,1.286),
          (s*1.836,4.126,1.286),magma,.084,"Pitch")
        t("HeatEdge",(s*.468,3.599,1.344),(s*.681,3.723,1.344),
          (s*1.471,3.972,1.344),fire,.04,"Pitch")
        arm = "FistEast" if s==1 else "FistWest"
        # Counter-pitch about the shoulder ensures that the fist does not tilt.
        h = drop + (shoulder-hip)*(1-cos(radians(angle)))
        m.joint(arm,(s*2.117,shoulder,0),rot=(-angle,0,0),parent="Pitch")
        c("Shoulder",(s*2.179,shoulder,.036),(1.871,1.887,2.091),charcoal,.493,group=arm)
        for j in (0,1):
            x, y = 2.235+.546*j, shoulder+.611-.312*j
            t("Basalt",(s*(x-.541),y,.203),(s*(x+.253),y-.217,.203),
              (s*(x+.562),y+.853,.203),pelt,.977,arm)
            t("LavaTip",(s*(x+.175),y+.5,.203),(s*(x+.459),y+.493,.203),
              (s*(x+.562),y+.853,.203),fire,.998,arm)
        b("Bicep",(s*2.525,3.598,.308),(1.443,1.739,1.669),pelt,(-18,0,s*19),arm)
        b("Wrist",(s*2.951,h+1.703,1.062),(1.558,1.484,1.532),charcoal,(-21,0,s*9),arm)
        b("GlowBand",(s*2.947,h+1.959,1.022),(1.716,.593,1.724),magma,(-21,0,s*9),arm)
        b("FireBand",(s*2.942,h+1.965,1.032),(1.766,.247,1.78),fire,(-21,0,s*9),arm)
        c("Gauntlet",(s*2.99,h+.921,1.477),(2.176,1.798,1.841),pelt,.368,group=arm)
        for j in range(4):
            x = s*(2.319+.452*j)
            b("Knuckle",(x,h+.619,2.27),(.416,1.238,.723),charcoal if j%2 else "403353",group=arm)
            b("Nail",(x,h+.451,2.625),(.311,.396,.091),ink,group=arm)
            b("Fissure",(x,h+1.021,2.641),(.347,.121,.083),fire if j in (1,2) else magma,group=arm)
        b("Thumb",(s*2.017,h+.973,1.983),(.628,.957,.983),ink,(0,0,-25*s),arm)
        for j in (0,1):
            t("Crack",(s*(2.306+.615*j),h+1.762,2.404),(s*(2.698+.615*j),h+1.74,2.404),
              (s*(2.763+.615*j),h+1.16,2.404),magma,.083,arm)
    head = "Gaze"
    c("Head",(0,5.16,1.084),(2.743,2.484,1.934),ink,.553,group=head)
    c("Face",(0,5.207,1.91),(2.289,1.664,.656),charcoal,.388,group=head)
    c("Jaw",(0,4.51,2.052),(1.923,1.144,.933),ash,.238,group=head)
    b("Growl",(0,4.464,2.519),(1.512,.343,.069),ink,group=head)
    c("Nose",(0,4.945,2.426),(1.107,.487,.523),ink,.131,group=head)
    for s in (-1,1):
        for j in range(2):
            t("Whisker",(s*(.936+.184*j),5.701-.313*j,1.654),
              (s*(.999+.147*j),4.574-.291*j,1.654),
              (s*(1.848+.246*j),5.161-.23*j,1.654),pelt if j==0 else ink,.648-.122*j,head)
        b("Nostril",(s*.243,4.934,2.698),(.221,.152,.065),ash,(0,0,-21*s),head)
        b("EyeSocket",(s*.648,5.448,2.207),(.932,.585,.24),ink,(0,0,18*s),head)
        b("Iris",(s*.646,5.438,2.349),(.671,.277,.128),magma,(0,0,18*s),head)
        b("Glare",(s*.578,5.433,2.424),(.347,.194,.071),heat,(0,0,18*s),head)
        b("Brow",(s*.647,5.777,2.267),(1.306,.327,.426),pelt,(0,0,19*s),head)
        t("Tusk",(s*.731,4.328,2.596),(s*.474,4.328,2.596),(s*.662,4.783,2.596),ivory,.112,head)
        b("Tooth",(s*.191,4.552,2.583),(.298,.173,.094),ivory,group=head)
    b("Circlet",(0,6.238,1.088),(2.332,.44,1.927),fire,group=head)
    b("Diadem",(0,6.245,2.1),(.512,.512,.178),lava,(0,0,45),head)
    b("SunStone",(0,6.254,2.219),(.321,.321,.094),heat,(0,0,45),head)
    for j in range(-1,2):
        x, y = .745*j, 7.588-abs(j)*.269
        t("Volcano",(x-.456,6.374+.021*abs(j),1.293),(x+.456,6.374+.021*abs(j),1.293),(x*1.67,y,1.293),
          fire,.909-.061*abs(j),head)
        t("CrownFlame",(x-.251,6.469,1.761),(x+.251,6.469,1.761),(x*1.546,y-.237,1.761),
          heat,.075,head)

def pet13(m):
    """A clifftop village rides a whale. Its mill faces the starboard side."""
    m.view = (1.81, .679, 1)
    m.hero = .22
    navy, blue, azure, ice, foam = "152353","2452A8","3180DE","67DFFE","E1FCFF"
    ink, cream, coral, berry = "0C1433","FFF3CA","FF5035","B82743"
    green, pale, pine = "1BB86F","9FE733","056D52"
    wood, wheat, glow = "80383A","FFAC12","FFF56E"
    b, c, t = m.box, m.cut, m.tri
    c("Belly", (0,.688,.056), (4.232,5.58,1.376), foam, .947, (90,0,0))
    c("Smile", (0,1.119,.097), (4.447,5.746,.176), navy, 1.006, (90,0,0))
    c("Hump", (0,2.064,.04), (4.68,6.0,1.89), blue, .965, (90,0,0))
    c("Back", (0,2.974,-.036), (4.207,5.375,.436), azure, 1.096, (90,0,0))
    for j in range(-3,4):
        b("Baleen",(j*.314,.526,2.85),(.081,.929,.042),"86D7F4")
    for s in (-1,1):
        # Place the eyes squarely on the forty-five degree bevels of the snout.
        def cheek(n,u,v,w,a,d,h,col):
            b(n,(s*(1.8575+.707107*(w+u)), v, 2.5575+.707107*(w-u)),
              (a,d,h),col,(0,s*45,0))
        cheek("Eye",0,1.987,.039,.862,.928,.159,ink)
        cheek("Iris",0,1.712,.123,.661,.218,.066,"109CD3")
        cheek("Glimmer",-.147,2.151,.142,.278,.277,.081,foam)
        cheek("Pixel",.181,1.858,.156,.132,.126,.067,ice)
        cheek("Blush",.358,1.421,.055,.523,.147,.119,"FF8896")
        cheek("Brow",.118,2.701,.058,.438,.125,.144,navy)
        for j in range(3):
            d = .324-.078*j
            b("Pearl",(s*2.341,2.386+.181*(j%2),1.664-.388*j),(.079,d,d),ice,(45,0,0))
        m.joint("FinR" if s==1 else "FinL",(s*1.894,1.099,.39),rot=(0,s*6,s*17))
        g = "FinR" if s==1 else "FinL"
        t("Paddle",(s*1.74,1.145,1.211),(s*1.937,1.145,-.39),
          (s*4.016,.825,-1.033),azure,.482,g)
        t("FinMark",(s*2.989,1.283,-.156),(s*3.137,1.242,-.568),
          (s*3.859,1.113,-.902),ice,.109,g)
    m.joint("Fluke",(0,1.811,-2.221),rot=(14,-5,0))
    m.line("Peduncle",(0,1.697,-2.08),(0,2.346,-3.781),2.524,1.492,blue,"Fluke")
    m.line("TailStock",(0,2.158,-3.354),(0,3.737,-4.941),1.476,1.139,azure,"Fluke")
    for s in (-1,1):
        t("FlukeLobe",(-s*.373,3.15,-4.546),(s*.206,3.93,-5.009),
          (s*2.666,4.422,-5.59),blue,.641,"Fluke")
        t("FlukeTip",(s*1.352,4.189,-5.21),(s*2.475,4.287,-5.514),
          (s*2.807,4.917,-5.749),ice,.38,"Fluke")
    # The shoreline steps down in three color bands.
    for n,y,d,w,l,col in [("Rock",3.265,.445,3.714,4.863,"614064"),
                           ("Sand",3.506,.258,3.931,5.011,"FFBF44"),
                           ("Grass",3.713,.33,4.112,5.187,green)]:
        c(n,(0,y,-.205),(w,l,d),col,.629,(90,0,0))
    # A short set of bristles at the shore and cypress trees between cottages.
    for x,z,r in [(-1.374,-1.668,1.11),(-1.113,.113,.887),(-1.316,1.405,.698),
                  (.354,-2.101,.646),(1.453,1.309,.512)]:
        b("Trunk",(x,3.876+.285*r,z),(.236*r,.676*r,.235*r),wood)
        for k in range(2):
            y = 4.313+.487*r*k
            d = r*(.825-.264*k)
            b("Cypress",(x,y,z),(d,d*1.393,d),pine if not k else pale,(0,26,0))
    for i,(x,z,s,col) in enumerate([(-.542,.917,1.108,coral),(.192,1.674,.763,wheat),
                                    (-.813,-.72,.854,berry)]):
        y = 3.859
        b("Cottage",(x,y+.386*s,z),(.884*s,.788*s,1.075*s),cream)
        b("Door",(x+.447*s,y+.266*s,z+.158*s),(.085,.553*s,.289*s),wood)
        b("Window",(x+.466*s,y+.466*s,z-.237*s),(.077,.264*s,.277*s),azure)
        for k in (-1,1):
            b("Roof",(x,y+.919*s,z+k*.322*s),((1.142+.018*k)*s,.163*s,.893*s),col,(36*k,0,0))
        t("Gable",(x+.41*s,y+.748*s,z-.499*s),(x+.41*s,y+.748*s,z+.499*s),
          (x+.41*s,y+1.105*s,z),wood,.071)
        b("Chimney",(x-.212*s,y+1.135*s,z-.276*s),(.234*s,.507*s,.229*s),berry)
    b("MillFoot",(1.015,4.029,-1.007),(1.286,.302,1.452),wood)
    b("Mill",(1.015,4.802,-1.007),(1.086,1.818,1.239),cream)
    b("Lintel",(1.015,5.53,-1.007),(1.303,.215,1.459),berry)
    b("MillCap",(1.015,5.798,-1.007),(.976,.392,.998),coral)
    b("Finial",(1.015,6.127,-1.007),(.519,.314,.548),wheat)
    for j in (-1,1):
        b("Pane",(1.588,4.625,-1.007+j*.312),(.129,.438,.234),wood)
        b("Glass",(1.661,4.643,-1.007+j*.312),(.043,.312,.136),glow)
    hub = (1.931,5.55,-1.007)
    m.joint("Sails",hub,rot=(171,0,0))
    b("Shaft",(1.725,hub[1],hub[2]),(.633,.275,.283),wood)
    for j in range(4):
        angle = 10+j*90
        def sail(n,r,l,w,h,col):
            a=radians(angle)
            b(n,(hub[0]+h,hub[1]+r*cos(a),hub[2]+r*sin(a)),
              (.149,l,w),col,(angle,0,0),"Sails")
        sail("Spar",.675,1.353,.153,0,wood)
        sail("Cloth",.896,.91,.344,.109,cream)
        sail("Band",1.258,.142,.357,.149,coral)
    b("Hub",(2.119,hub[1],hub[2]),(.277,.436,.437),wheat,(10,0,0),"Sails")
    # A bright, narrow waterfall over the starboard edge.
    for j in (-1,0,1):
        z=.156+.229*j
        path=[(.686,3.917,z),(1.995,3.92,z),(2.54,3.231,z),(2.76,1.418,z)]
        for a,e in zip(path,path[1:]):
            m.line("Falls",a,e,.233,.137,ice if j else "04BBF6")
        b("Spray",(2.738+.133*j,1.349+.083*abs(j),z),(.491,.424,.374),foam,(13,15*j,22*j))
        g = ("DropA","DropB","DropC")[j+1]
        m.joint(g,(2.814,1.286,z),move=(-.137,-.109,.058*j),arc=(.142,.697-.124*j,.204*j))
        b("Droplet",(2.953,1.416,z),(.169,.153,.18),ice,(0,0,42),g)


def pet14(m):
    """Solar mask and nine independent, tapered plumes in a widening fan."""
    m.view = (.073,.113,1)
    m.hero = 1
    b, c, t = m.box, m.cut, m.tri
    black, night, plum = "150D30","311246","641653"
    wine, red, coral = "B71047","F32A42","FF6848"
    gold, sun, ivory = "FF9E0B","FFDA3A","FFF3C4"
    for j in range(-4,5):
        s = 1 if j > 0 else -1 if j < 0 else 0
        k = abs(j)
        angle = -s*(0,30,49,68,86)[k]
        a = radians(angle)
        g = "Tail"+str(j+5)
        pivot = (.379*s,1.15,-1.091-.154*k)
        m.joint(g,pivot,rot=(0,0,-s*(1+k)),arc=(0,.056*(4-k),-.091*k))
        extent = (5.732,5.681,5.47,5.311,5.137)[k]
        def point(u,v,d=0):
            return (pivot[0]+u*cos(a)-v*sin(a),pivot[1]+u*sin(a)+v*cos(a),pivot[2]+d)
        def patch(n,p,q,r,col,depth,d):
            t(n,point(*p,d),point(*q,d),point(*r,d),col,depth,g)
        def band(n,u,v,w,h,d,col):
            b(n,point(u,v),(w,h,d),col,(0,0,angle),g)
        band("RootTuft",0,1.417,.508,2.946,.479,night)
        band("Plume",0,2.752,.871,1.774,.769,plum)
        band("Sunset",0,extent-1.651,1.066,1.042,.879,wine if j%2 else red)
        band("GoldenBand",0,extent-1.21,1.119,.221,.949,gold)
        patch("TailTip",(-.534,extent-1.11),(.534,extent-1.11),(.064*s,extent),ivory,.803,0)
        for side in (-1,1):
            patch("Blaze",(-.325,extent-1.121),(.326,extent-1.121),
                  (.042*s,extent-.352),sun,.063,.421*side)
            b("Ember",point(0,extent-1.681,.449*side),(.464,.464,.082),gold,
              (0,0,angle+45),g)
            b("Onyx",point(0,extent-1.681,.498*side),(.262,.262,.064),night,
              (0,0,angle+45),g)
        for q in (-1,1):
            patch("Fringe",(q*.332,2.219),(q*.417,3.584),(q*.669,3.093),wine,.637,0)
    c("Body",(0,1.316,.178),(2.482,2.428,2.135),wine,.48)
    c("Bib",(0,1.432,1.072),(1.702,1.471,.617),ivory,.216)
    for s in (-1,1):
        c("Haunch",(s*1.021,.772,-.056),(1.039,1.486,1.803),red,.33)
        b("Leg",(s*.713,.794,1.161),(.648,1.202,.609),night,(0,0,-s*4))
        b("Bracelet",(s*.713,.68,1.16),(.731,.206,.727),gold)
        c("Paw",(s*.723,.271,1.376),(.884,.542,.951),ivory,.12)
        for j in (-1,1):
            b("Toe",(s*.723+.147*j,.131,1.854),(.056,.246,.062),wine)
    b("Collar",(0,1.787,.613),(2.326,.411,1.869),night)
    b("Pendant",(0,1.404,1.585),(.635,.635,.188),gold,(0,0,45))
    b("Opal",(0,1.402,1.704),(.389,.389,.121),red,(0,0,45))
    g = "Mask"
    m.joint(g,(0,2.312,.478),rot=(-4,5,-4))
    c("Head",(0,3.029,.687),(3.323,2.326,2.401),red,.431,group=g)
    c("Mask",(0,2.871,1.806),(2.926,1.827,.449),ivory,.389,group=g)
    for s in (-1,1):
        t("Ear",(s*.443,3.873,1.026),(s*1.53,3.521,1.026),
          (s*1.521,5.29,1.026),night,.883,g)
        t("EarSilk",(s*.663,3.912,1.475),(s*1.399,3.704,1.475),
          (s*1.401,4.993,1.475),gold,.114,g)
        t("EarFlame",(s*.861,3.925,1.54),(s*1.305,3.819,1.54),
          (s*1.31,4.655,1.54),wine,.086,g)
        for k in (0,1):
            t("Tuft",(s*.783,3.261-.464*k,1.687),(s*1.114,2.28-.234*k,1.687),
              (s*(2.278-.246*k),2.849-.561*k,1.687),ivory if k==0 else gold,.511-.091*k,g)
        t("CheekPaint",(s*.764,2.674,2.063),(s*1.285,2.759,2.063),
          (s*1.226,2.211,2.063),red,.081,g)
        b("Eyeliner",(s*.797,3.072,2.058),(.867,.755,.171),night,(0,0,12*s),g)
        b("AmberEye",(s*.741,3.042,2.134),(.523,.604,.092),gold,(0,0,8*s),g)
        b("Pupil",(s*.708,3.099,2.196),(.304,.514,.074),black,(0,0,8*s),g)
        b("Glint",(s*.837,3.217,2.253),(.159,.159,.067),"FFFFFF",group=g)
        b("Brow",(s*.85,3.542,2.084),(1.056,.162,.136),red,(0,0,17*s),g)
        b("Smile",(s*.132,2.326,2.318+.008*s),(.328,.081,.067),night,(0,0,s*14),g)
    c("Muzzle",(0,2.483,2.127),(1.207,.676,.344),"FFFBE4",.149,group=g)
    t("Nose",(-.256,2.682,2.347),(.256,2.682,2.347),(0,2.437,2.347),black,.109,g)
    b("SunHalo",(0,3.808,2.039),(.732,.732,.168),gold,(0,0,45),g)
    b("Eclipse",(0,3.81,2.154),(.501,.501,.157),night,(0,0,45),g)
    b("SunRay",(0,3.774,2.241),(.154,.393,.067),sun,group=g)
