"""Tonic the walking apothecary and Hatch the transforming clockwork egg."""
import math

def pet09(m):
    m.view=(.49,.26,1)
    b,c,L,T=m.box,m.cut,m.line,m.tri
    dark,ink,steel='30214A','17162E','47406C'
    jade,lagoon,deep='37DAC7','02899E','0D4866'
    fire,silk,pink='DD346F','FFF0C4','FF83A0'
    gold,sun,oak='F99920','FFD346','8F4245'
    # Four parallel linkages. Alternating knees open and close, level feet stay planted.
    for s in (-1,1):
        for z in (-1.07,1.07):
            sg=str(int(s+1))+str(int(z+1.1))
            a=(s*2.176,2.39,z)
            k=(s*2.71,1.39,z)
            f=(s*2.176,.39,z)
            turn=12*s*(1 if s*z>0 else -1)
            upper,lower='Shoulder'+sg,'Ankle'+sg
            m.joint(upper,a,(0,0,turn))
            m.joint(lower,f,(0,0,-turn))
            for group,pt in [(upper,a),(lower,f)]:
                L('Piston',pt,k,.428,.424,steel,group)
                L('Enamel',tuple(.98*x+.02*y for x,y in zip(pt,k)),tuple(.36*x+.64*y for x,y in zip(pt,k)),.54,.536,lagoon,group)
                if group==upper:b('Hinge',k,(.545,.53,.63),dark,(0,0,45),group)
            b('JointPin',(k[0],k[1],z+.342),(.384,.384,.113),gold,(0,0,45),upper)
            b('PinLight',(k[0],k[1],z+.412),(.169,.169,.062),silk,(0,0,45),upper)
            b('Heel',(s*2.176,.22,z),(.97,.44,1.067),dark)
            b('Boot',(s*2.176,.376,z+.06),(.907,.297,1.017),fire)
            b('Toe',(s*2.176,.229,z+.53),(.972,.454,.36),gold)
            b('Socket',a,(.714,.71,.796),gold,(0,0,45))
    c('Chassis',(0,2.343,0),(4.565,.766,3.24),deep,.164)
    b('Rail',(0,2.196,1.64),(4.235,.156,.152),gold)
    b('Counter',(0,2.737,.18),(5.02,.278,3.902),oak)
    b('Inlay',(0,2.891,.172),(5.135,.077,3.978),sun)
    b('Brocade',(0,2.567,2.161),(1.122,.775,.116),fire)
    T('Standard',(-.56,2.21,2.159),(.56,2.21,2.159),(0,1.714,2.159),fire,.116)
    b('Apothecary',(0,2.384,2.232),(.517,.517,.072),sun,(0,0,45))
    b('Rune',(0,2.384,2.287),(.291,.291,.079),deep,(0,0,45))
    b('Back',(0,4.057,-1.445),(4.22,2.41,.269),dark)
    for y in (3.201,4.221):
        b('Shelf',(0,y,-1.067),(4.167,.151,.646),gold)
    for x in (-2.114,2.114):
        for z in (-1.38,1.41):
            b('Post',(x,4.143,z),(.227,2.568,.252),deep)
            for y in (3.073,4.99):
                b('Ferrule',(x,y,z),(.336,.263,.365),gold)
    potion=['77F3D9','FF5073','D091FF','FFC94D']
    def flask(x,y,z,h,p):
        f=x,y+.317*h,z
        c('Flask',f,(.658*h,.646*h,.597*h),p,.139*h)
        b('Neck',(x,y+.694*h,z),(.275*h,.338*h,.279*h),silk)
        b('Cork',(x,y+.886*h,z),(.356*h,.157*h,.371*h),oak)
        b('Shine',(x-.162*h,y+.431*h,z+.309*h),(.108*h,.195*h,.044*h),silk)
    for j in range(6):
        for k in (0,1):flask(-1.557+.62*j,3.281+k*1.018,-.956,.687+.109*((j+k)%3),potion[(j+2*k)%4])
    for i,(x,h) in enumerate([(-1.53,1.14),(-.69,.796),(.038,.923)]):
        flask(x,2.934,1.39,h,potion[i])
    # Little moon-cat shopkeeper
    c('Keeper',(1.11,3.621,.87),(1.256,1.175,1.124),ink,.184)
    for s in (-1,1):
        x=1.11+.397*s
        T('Ear',(x-.243,4.068,.91),(x+.243,4.068,.91),(x+s*.2,4.592,.91),ink,.628)
        b('Eye',(1.11+.269*s,3.689,1.456),(.131,.283,.09),sun)
        b('Mittens',(1.11+.401*s,3.086,1.594),(.352,.298,.476),silk)
    b('Nose',(1.11,3.525,1.471),(.136,.136,.087),pink,(0,0,45))
    b('Eaves',(0,5.322,0),(5.317,.309,3.768),deep)
    for j in range(-4,5):
        x=.598*j
        col=fire if j%2==0 else silk
        for z in (-1,1):
            b('Canvas',(x,5.753,z*1.035),(.596,.186,2.489),col,(25.4*z,0,0))
        b('Valance',(x,4.997,2.128),(.595,.532,.207),col)
        T('Point',(x-.297,4.743,2.128),(x+.297,4.743,2.128),(x,4.485,2.128),col,.202)
    b('Ridge',(0,6.276,0),(5.59,.209,.257),gold)
    # Oversized bottle sign
    c('Sign',(0,6.038,1.453),(1.994,1.866,.334),deep,.29)
    c('Bezel',(0,6.058,1.636),(1.765,1.679,.095),gold,.269)
    c('Tablet',(0,6.063,1.716),(1.59,1.515,.081),dark,.179)
    c('Elixir',(0,5.972,1.805),(.974,.796,.14),jade,.205)
    b('Vial',(0,6.409,1.811),(.378,.368,.149),silk)
    b('VialCork',(0,6.632,1.813),(.46,.141,.151),gold)
    b('Spark',(-.158,6.053,1.899),(.17,.17,.072),silk,(0,0,45))
    for s in (-1,1):
        L('Pole',(s*2.184,5.17,1.202),(s*2.984,5.17,1.202),.106,.134,gold)
        b('Loop',(s*2.84,4.92,1.199),(.077,.506,.077),ink)
        b('Lantern',(s*2.84,4.288,1.199),(.477,.628,.493),sun)
        for y in (3.924,4.652):b('LanternCap',(s*2.84,y,1.199),(.612,.142,.623),deep)

def pet15(m):
    """Eight lower breastplates, four vanes and a paired tail. Nothing discarded."""
    m.hero=1
    m.view=(.19,.21,1)
    b,c,L,T=m.box,m.cut,m.line,m.tri
    jade,aqua,sky,deep='00C6BB','68F8E2','36C7F5','0A467D'
    gold,cream,mid,ink='FFB01D','FFE99F','443995','17142E'
    coral,pink='FF385C','FF91B4'
    def section(group,theta,angle,rings,colors,trim):
        sine,cos=math.sin(math.radians(theta)),math.cos(math.radians(theta))
        def point(y,r,s):
            span=r*math.tan(math.radians(angle))
            x=s*min(span,(span-.024)/.972)
            return x*cos+sine*r,y,cos*r-sine*x
        for k,((y,r),(h,q)) in enumerate(zip(rings,rings[1:])):
            a,d=point(y,r,-.972),point(y,r,.972)
            b,e=point(h,q,-.972),point(h,q,.972)
            T("Shell",a,d,b,colors[k][0],.063,group)
            T("Facet",d,e,b,colors[k][1],.063,group)
            if trim:
                L("Filigree",point(y,r+.036,0),point(h,q+.036,0),.074,.048,gold,group)
        if trim:
            # Set the jewel flush to the outward normal of the lower panel.
            m.box("Setting",point(3.13,2.243,0),(.668,.668,.121),gold,(-10,theta,45),group)
            m.box("Jewel",point(3.13,2.333,0),(.434,.434,.118),coral,(0,theta,45),group)
    for s in (-1,1):
        suffix="L" if s<0 else "R"
        for i in range(3):
            theta=s*(30+60*i)
            group="Vane"+str(i)+suffix
            root=(math.sin(math.radians(theta))*2.29,2.278,math.cos(math.radians(theta))*2.29)
            if i==2:
                group="Tail"+suffix
                m.joint(group,(0,2.278,-1.985),(-91,0,0),(0,-.21,-.481),arc=(0,.25,-.89))
            else:
                axis="Fan"+str(i)+suffix
                dest=(s*(2.23+.29*i),2.437,-.046-.928*i)
                m.joint(axis,root,(0,0,-s*(23+51*i)),tuple(y-x for x,y in zip(root,dest)),
                        arc=(s*(2.05 if i==0 else 1.55),.68,.32 if not i else -.17))
                m.joint(group,root,(0,-theta,0),parent=axis)
            section(group,theta,30,[(2.281,2.29),(3.764,2.086),(5.327,1.445),(6.163,.811),(6.534,.104)],
                    [(mid,deep),('008ABB',sky),(jade,'39DAED'),(cream,gold)],True)
    for j in range(6):
        group='Armor'+str(j)
        m.joint(group,(0,0,0))
        section(group,30+j*60,30,[(.199,1.074),(.786,1.89),(1.986,2.281),(2.241,2.284)],
                [(mid,ink),(deep,mid),(gold,cream)],False)
    c('BootPlate',(0,.263,0),(2.171,.526,2.041),ink,.207)
    c('Belly',(0,1.376,0),(2.984,2.109,2.806),mid,.458)
    b('Heart',(0,1.419,2.133),(.909,.909,.212),gold,(0,0,45))
    b('Gem',(0,1.419,2.272),(.593,.593,.172),coral,(0,0,45))
    for s in (-1,1):
        c('Paw',(s*1.42,.413,1.406),(.944,.826,.864),deep,.16)
        for k in (-1,1):b('Toe',(s*1.42+.214*k,.206,1.922),(.303,.376,.324),cream)
    # The head rises after the tips clear the apex. Negative vertical arc delays the lift.
    m.joint("Rise",(0,2.311,0),move=(0,1.675,0),arc=(0,-.368,0))
    g="Rise"
    c("Neck",(0,1.978,0),(2.085,1.938,1.715),jade,.362,group=g)
    for i in range(3):
        b("Chest",(0,1.121+.391*i,.884),(1.394-.132*i,.3,.182),cream,group=g)
    c("Head",(0,3.024,.034),(2.527,2.018,2.113),jade,.301,group=g)
    c("Snout",(0,2.685,1.29),(1.558,.743,.702),aqua,.143,group=g)
    for s in (-1,1):
        b('Eye',(s*.773,3.24,1.104),(.51,.601,.149),ink,group=g)
        b('Pixel',(s*.773-.083,3.352,1.19),(.175,.188,.064),'FFFFFF',group=g)
        b('Nostril',(s*.412,2.804,1.649),(.19,.135,.066),deep,group=g)
        b('Blush',(s*.97,2.787,1.122),(.331,.136,.104),pink,group=g)
        T('Fang',(s*.381,2.425,1.536),(s*.607,2.425,1.536),(s*.472,2.128,1.552),cream,.143,g)
        T('Horn',(s*.438,3.883,0),(s*.948,3.811,0),(s*1.113,4.684,-.272),gold,.368,g)
        T('Fin',(s*1.064,3.612,0),(s*1.132,2.971,0),(s*1.821,3.803,0),deep,.425,g)
        c('Mitten',(s*1.341,1.557,.837),(.591,.941,.854),aqua,.146,group=g)
    b("Crest",(0,3.742,1.098),(.442,.442,.133),gold,(0,0,45),g)
    b("Ruby",(0,3.742,1.18),(.255,.255,.094),coral,(0,0,45),g)
