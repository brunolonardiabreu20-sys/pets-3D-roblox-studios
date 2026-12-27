-- Bloom Bay. All dimensions are diameters in studs. Forward is +Z, up is +Y.
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local sin,cos,pi,rad=math.sin,math.cos,math.pi,math.rad
local Pet={}
Pet.list={
    {name="Pip",type="Elephant",color="82B6FF",accent="FFA48D",yaw=-.18},
    {name="Miso",type="Garden snail",color="A5DB61",accent="FF8A43",yaw=-.85},
    {name="Tack",type="Reef crab",color="FF6852",accent="FFD842",yaw=.08},
    {name="Luma",type="Star dragon",color="8575F7",accent="54EFD9",yaw=-.33},
    {name="Biscuit",type="Corgi",color="F29A40",accent="17C3BF",yaw=-.43},
}
local ink,milk,peach,lemon="211934","FFF1D0","FF8299","FFCA39"
local signs={-1,1}
local function side(s) return s==1 and "R" or "L" end

function Pet.design(index)
    local info=assert(Pet.list[index],"Expected a pet index from 1 to 5")
    local coat,trim=info.color,info.accent
    local parts={}
    local function put(g,name,col,x,y,z,w,h,d,roll,yaw,pitch)
        local cf=C(x,y,z)*A(rad(pitch or 0),rad(yaw or 0),rad(roll or 0))
        table.insert(parts,{name=string.format("%s%03d",name,#parts+1),group=g,color=col,size=V(w,h,d),cf=cf})
    end
    local function pip(g,name,col,x,y,z,w)
        put(g,name,col,x,y,z,w,w,w)
    end
    local function face(g,dx,y,z,width,blush)
        for _,s in signs do
            local x=dx*s
            put(g,"Eye",ink,x,y,z,width,width*1.2,width*.72)
            pip(g,"Gleam","FFFFFF",x-width*.12,y+width*.22,z+width*.29,width*.29)
            pip(g,"Glint","BCCDFE",x+width*.14,y-width*.25,z+width*.284,width*.14)
            if blush then
                put(g,"Blush",blush,x+s*.17,y-.21,z-.09,.28,.13,.105,s*9,s*26)
            end
        end
    end
    local function flower(g,x,y,z,r)
        for j=1,5 do
            local a=j*2*pi/5
            put(g,"Petal","FFFCE1",x+sin(a)*r*.54,y+cos(a)*r*.54,z,r*.63,r*1.16,r*.46,-j*72)
        end
        pip(g,"Pollen","FFAB21",x,y,z+r*.13,r*.86)
    end
    local function smile(g,y,z,w)
        for _,s in signs do put(g,"Smile",ink,.057*s,y,z,w,.048,.055,s*20) end
    end
    if index==1 then
        put("Body","Belly","6595E4",0,0,0,1.97,1.84,2.12)
        put("Body","Saddle","526FC2",0,.45,-.16,1.95,1.25,1.42)
        put("Head","Head",coat,0,0,0,2.32,2.04,1.78)
        face("Head",.56,-.02,.754,.354,peach)
        for _,s in signs do
            local e="Ear"..side(s)
            put(e,"Fan","5478D3",s*.56,.12,0,1.64,1.95,.44,-s*21)
            put(e,"Rim",coat,s*.56,.12,.05,1.59,1.87,.48,-s*21)
            put(e,"Velvet",trim,s*.59,.13,.205,1.29,1.55,.236,-s*21)
            put(e,"Fleck","FFD6AC",s*1.01,.35,.277,.165,.36,.112,-s*21)
            put("Head","Brow","4363AE",s*.55,.32,.728,.245,.093,.091,-s*13,s*20)
            put("Head","Tusk",milk,s*.36,-.47,.80,.16,.4,.22,s*25,0,-29)
            for _,k in {"Back","Front"} do
                local g=k..side(s)
                put(g,"Foot",k=="Front" and "74A3F5" or "588AD7",0,.395,0,.72,.79,.81)
                for j=-1,1 do put(g,"Toe","C4E7FF",j*.145,.19,.297-math.abs(j)*.029,.137,.154,.114,0,19*j) end
            end
        end
        for j=1,10 do
            local r=.50-j*.016
            put("Curl"..j,"Trunk",j==10 and "5685D0" or coat,0,0,0,r,r*1.13,r)
        end
        for _,s in signs do pip("Curl10","Nostril","315597",s*.066,.105,.102,.079) end
        flower("Head",-.67,.76,.36,.302)
        put("Body","Tail","517DC9",0,-.21,-.97,.12,.72,.14,0,0,19)
        pip("Body","Tassel","3856A5",0,-.53,-1.08,.235)
    elseif index==2 then
        put("Base","Sole","407F66",0,.202,0,1.56,.404,3.12)
        put("Base","Foot","80B945",0,.40,0,1.72,.64,3.22)
        put("Head","Neck",coat,0,-.31,-.1,1.41,1.04,1.13)
        put("Head","Head",coat,0,0,0,1.81,1.44,1.42)
        face("Head",.435,.06,.592,.31,peach)
        put("Head","Chin","E6F897",0,-.263,.522,1.02,.582,.39)
        smile("Head",-.19,.72,.165)
        -- One outer shell prevents coplanar patches at low graphics levels.
        put("Shell","Glaze",trim,0,.057,0,1.85,2.35,2.34)
        for _,s in signs do
            local g="Stem"..side(s)
            put(g,"Stem","739E39",0,.316,0,.12,.76,.12)
            pip(g,"Bud","52854C",0,.69,0,.306)
            pip(g,"Seed","FFCD3F",0,.727,.043,.275)
            -- Continuous cream spiral mapped to the curved sides of the shell.
            local function spiral(t)
                local r=.104+.907*t
                local a=t*pi*2.46+.65
                return V(s*.927*math.sqrt(1-(r/1.17)^2),.057+sin(a)*r,cos(a)*r)
            end
            for j=1,30 do
                local a,b=spiral((j-1)/30),spiral(j/30)
                local v=b-a
                local cf=CFrame.lookAt((a+b)*.5,b)
                put("Shell","Swirl","FFE0A0",0,0,0,.137,.137,v.Magnitude+.13)
                parts[#parts].cf=cf
            end
        end
        put("Shell","Leaf","317F56",.185,1.253,0,.313,.755,.32,-52)
        put("Shell","Leaf","76C84C",-.119,1.251,.067,.275,.594,.285,44)
    elseif index==3 then
        put("Body","Carapace","DA3844",0,0,0,2.64,1.46,1.95)
        put("Body","Crown",coat,0,.165,.023,2.70,1.37,1.895)
        put("Body","Bib","FFD39F",0,-.248,.59,2.12,.86,.81)
        put("Body","Mouth",ink,0,-.135,1.008,.271,.254,.104)
        put("Body","Tongue",peach,0,-.19,1.046,.164,.108,.059)
        for _,s in signs do
            local q=side(s)
            put("Body","Blush","FF8594",s*.64,-.009,.858,.342,.13,.096,0,s*24)
            local g="Eye"..q
            put(g,"Eyestalk",coat,0,.115,0,.45,.715,.51)
            pip(g,"Socket",milk,0,.32,.156,.585)
            put(g,"Pupil",ink,0,.316,.34,.402,.47,.249)
            pip(g,"Shine","FFFFFF",-.057,.407,.443,.112)
            local c="Claw"..q
            put(c,"Arm","CD3848",s*.187,.13,0,.76,.383,.388,s*36)
            put(c,"Palm",coat,s*.56,.511,0,.942,.884,.801)
            put(c,"Thumb","EF4140",s*.858,.846,0,.453,1.01,.61,-s*17)
            put(c,"Dab",trim,s*.94,1.18,.154,.226,.29,.225)
            put("Nip"..q,"Pincer",coat,0,.29,0,.366,.848,.514)
            put("Nip"..q,"Tip","FFBD4D",0,.57,.10,.232,.287,.22)
            for j=1,4 do
                local foot="Leg"..q..j
                put(foot,"Leg","BD3348",0,.346,0,.323,.85,.315,s*42)
                put(foot,"Boot",coat,s*.208,.159,0,.44,.318,.40)
            end
        end
        for j=1,5 do
            put("Body","Starfish",trim,.22*sin(j*2*pi/5),.941+.21*cos(j*2*pi/5),.045,.201,.546,.21,-j*72)
        end
        pip("Body","StarHeart","FFAE24",0,.961,.151,.24)
    elseif index==4 then
        put("Body","Chest","5E47B7",0,0,0,1.55,1.64,1.55)
        put("Body","Belly","B1FFE8",0,-.17,.425,1.115,1.146,.846)
        put("Head","Head",coat,0,0,0,2.17,1.76,1.84)
        put("Head","Snout","B6ADF9",0,-.285,.743,1.222,.735,.663)
        face("Head",.59,.096,.743,.378,nil)
        smile("Head",-.371,1.067,.173)
        for _,s in signs do
            local r=side(s)
            put("Head","Nose","5D408E",.244*s,-.17,1.031,.103,.064,.075,-s*16)
            put("Head","Fin","4F3C9E",1.01*s,.284,-.15,.46,.93,.42,-s*56)
            put("Head","Inlay",trim,s*1.05,.303,.005,.25,.692,.137,-s*56)
            put("Head","Horn","FFB34F",s*.568,.725,-.236,.416,.832,.437,-s*27,0,-29)
            put("Head","HornTip","FFF5A3",s*.732,1.009,-.418,.258,.589,.274,-s*15,0,-30)
            put("Body","Paw",coat,s*.61,-.537,.293,.452,.53,.628,-s*23,0,-23)
            put("Body","Hand","7860DF",s*.658,.07,.554,.373,.68,.452,-s*41)
            local wing="Wing"..r
            put(wing,"Bow","5542AF",s*.646,.43,0,1.795,.281,.327,s*37)
            put(wing,"Membrane","42C9DD",s*.77,.346,-.045,1.438,.789,.209,s*21)
            for j=1,3 do
                local f=1.45-.247*(j-1)
                put("Fan"..r,"Plume",({"7DFFE1","4BE9ED","35A4DF"})[j],s*(.677-.053*j),.31-j*.282,0,f,.369,.235,s*(37-17*j))
            end
        end
        for j=-1,1 do
            pip("Head","Star",trim,.229*j,.595-.102*math.abs(j),.667+math.abs(j)*.041,j==0 and .241 or .135)
        end
        for j=1,8 do pip("Tail"..j,"Spine",j%2==1 and "6A50BC" or "8069D9",0,0,0,.55-.035*j) end
        pip("Tail8","Lantern",trim,0,.116,0,.387)
    elseif index==5 then
        put("Body","Loaf","D97528",0,0,0,1.81,1.49,2.382)
        put("Body","Bib",milk,0,-.021,.6,1.572,1.384,1.361)
        put("Body","Bandana","159390",0,.21,.64,1.99,.469,1.616)
        put("Body","Knot",trim,.72,.054,1.05,.409,.556,.421,-22)
        pip("Body","Bell",lemon,0,.001,1.368,.311)
        put("Head","Face",coat,0,0,0,2.12,1.777,1.67)
        put("Head","Blaze",milk,0,.228,.573,.36,1.16,.60)
        put("Head","Jaw",milk,0,-.412,.475,1.61,.753,.852)
        for _,s in signs do
            local q=side(s)
            put("Head","Jowl",milk,s*.263,-.26,.698,.723,.554,.56)
            put("Head","Dot","CC8148",s*.28,-.26,.97,.061,.06,.043)
            put("Head","Dot","CC8148",s*.386,-.225,.94,.061,.06,.043)
            put("Head","Brow","FFE6A7",s*.53,.343,.633,.286,.126,.122,-s*16,s*23)
            local e="Ear"..q
            put(e,"Ear","BA5429",0,.358,0,.899,1.427,.496)
            put(e,"Edge",coat,0,.395,.073,.843,1.336,.525)
            put(e,"Inner","FF9D85",0,.473,.209,.601,.938,.295)
            put(e,"Point",coat,0,.801,.015,.544,.756,.395)
            for _,k in {"Back","Front"} do
                local g=k..q
                put(g,"Sock","E9863D",0,.483,0,.58,.78,.655)
                put(g,"Foot",milk,0,.211,.066,.598,.422,.726)
            end
        end
        face("Head",.512,.055,.717,.323,nil)
        put("Head","Nose",ink,0,-.157,.994,.36,.241,.212)
        pip("Head","Gleam","FFFFFF",-.061,-.111,1.084,.058)
        put("Head","Mouth","562641",0,-.462,.894,.307,.228,.18)
        put("Head","Tongue","FF7790",0,-.562,.955,.212,.284,.123)
        put("Tail","Brush",coat,0,.3,0,.626,1.053,.616)
        put("Tail","Sugar",milk,0,.663,0,.583,.63,.58)
    end
    return parts
end

-- Periodic 4-second pose sampler. Rigid groups share the same local pivot in both editors.
local function pulse(t,c,w)
    local u=math.clamp((t-c)/w,-1,1)
    return (1-u*u)^2
end
local function step(t,a,b)
    local u=math.clamp((t-a)/(b-a),0,1)
    return u*u*(3-2*u)
end
function Pet.pose(i,time)
    local t=time%4
    local q=t*pi*.5
    local p={}
    if i==1 then
        local march=sin(q*2)
        local lift=pulse(t,2.33,.79)
        local weight=.071*sin(q*4-.43)
        p.Body=C(.07*march,1.11+weight,-.36)*A(.046*sin(q*4),0,.057*march)
        p.Head=C(.075*march,1.725+weight+.084*lift,.513)*A(-.137*lift+.049*sin(q*4-.6),.123*sin(q*2-.6),-.058*march)
        for _,s in signs do
            local r=side(s)
            p["Ear"..r]=p.Head*C(.73*s,-.058,-.275)*A(.06,s*(.22*sin(4*q-.61)+.25*lift),s*(.052+.097*cos(q*4)))
            for j,k in {"Back","Front"} do
                local u=2*q+(s==1 and pi or 0)+j*1.31
                local h=math.max(0,sin(u))^2
                p[k..r]=C(.611*s,.209*h,(j==1 and -.954 or .288)-.232*h*cos(u))
            end
        end
        local a=p.Head*C(0,-.162,.804)
        for j=1,10 do
            local u=j/10
            local flick=pulse(t,2.07+.036*j,.77)
            local theta=-1.34+1.56*u+flick*.925*u
            local v=V(.445+.21*sin(2*q-.2*j),sin(theta),cos(theta)).Unit
            a+=v*.139
            p["Curl"..j]=a
        end
    elseif i==2 then
        local drift=.235*sin(q-.42)
        p.Base=C(0,0,drift)
        p.Shell=p.Base*C(0,1.544+.037*sin(3*q),-.491)*A(.071*sin(3*q-.33),0,.056*sin(q*2))
        p.Head=p.Base*C(0,1.116+.095*sin(3*q+.35),1.04+.13*cos(3*q))*A(.086*cos(3*q),.286*sin(q),.077*sin(2*q))
        for _,s in signs do
            p["Stem"..side(s)]=p.Head*C(.371*s,.489,.043)*A(.244*sin(3*q-1.05),0,-s*(.351+.196*cos(3*q+s*.52)))
        end
    elseif i==3 then
        -- Move the shell between alternating sets of planted legs.
        local function travel(at)
            local u=at%4
            return .574*(step(u,.19,.84)-2*step(u,1.55,2.45)+step(u,3.14,3.81))
        end
        local x=travel(t)
        local snap=pulse(t,1.12,.12)+pulse(t,2.88,.14)
        p.Body=C(x,1+.052*sin(8*q),0)*A(.047*sin(4*q),.109*cos(2*q),-.092*sin(2*q))
        for _,s in signs do
            local r=side(s)
            p["Eye"..r]=p.Body*C(s*.519,.477,.59)*A(0,0,.097*sin(q*4-.69))
            local hand=p.Body*C(s*.967,.09,.073)*A(.084*s,s*.09,s*(.155*sin(q*4-.8*s)+.18*s))
            p["Claw"..r]=hand
            p["Nip"..r]=hand*C(.384*s,.591,.027)*A(0,0,s*(.512-.81*snap+.095*sin(q*4)))
            for j=1,4 do
                local phase=(t*2.5+((j+(s+1)/2)%2)*.5)%1
                local lift=phase<.46 and sin(pi*phase/.46)^2 or 0
                local at=t-phase/2.5
                local anchor=travel(at-.02)+(travel(at+.38)-travel(at-.02))*step(phase,0,.46)
                p["Leg"..r..j]=C(anchor+s*((j==2 or j==3) and 1.102 or .783),.151*lift,(j-2.5)*.462)
            end
        end
    elseif i==4 then
        local f=6*q
        local h=.129*sin(f)+.24*cos(2*q-.7)
        local lean=.15*sin(q*2)
        p.Body=C(.179*sin(q),1.42+h,-.17)*A(.091*cos(f),lean,.112*sin(q))
        p.Head=p.Body*C(0,.969+.051*sin(f-.73),.433)*A(-.09*cos(f-.31),.178*sin(q-.21),-.136*sin(q*2))
        for _,s in signs do
            local r=side(s)
            local swing=-.518*sin(f)+.089
            local joint=p.Body*C(.538*s,.157,-.181)*A(-.136*cos(f),s*(.235+.29*cos(f)),s*swing)
            p["Wing"..r]=joint
            p["Fan"..r]=joint*C(.558*s,.336,0)*A(.161*cos(f),.23*s*cos(f-.35),s*.231*cos(f-.48))
        end
        local a=p.Body*C(0,-.225,-.404)
        for j=1,8 do
            local v=V(-.59+.211*sin(2*q-.24*j),-.56+.122*j+.24*sin(f-.289*j),-.91+.096*j)
            a+=v.Unit*.241
            p["Tail"..j]=a
        end
    elseif i==5 then
        local run=4*q
        local flight=math.clamp((t-1.94)/.72,0,1)
        local hop=4*flight*(1-flight)
        local crouch=pulse(t,1.827,.181)+pulse(t,2.76,.19)
        local up=.749*hop
        local nod=.198*crouch-.198*hop
        local bounce=.05*sin(run*2)
        p.Body=C(.068*sin(run),1.01+up+bounce-.105*crouch,-.218+.182*hop)*A(nod,0,.061*sin(run))
        p.Head=p.Body*C(0,.827+.035*sin(run*2-.6),1.015)*A(-.12*hop+.062*sin(run*2-.24),.224*sin(q),.112*sin(2*q-.28))
        for _,s in signs do
            local r=side(s)
            p["Ear"..r]=p.Head*C(.667*s,.436,-.153)*A(.17*cos(run*2-.84)-.33*hop,0,-s*(.372+.084*sin(4*q-.23)))
            for j,k in {"Back","Front"} do
                local angle=run+(s==1 and pi or 0)+(j==1 and -.3*pi or 0)
                local lift=math.max(0,sin(angle))^2
                p[k..r]=C(s*.528,up+.188*lift+(j==2 and .103*hop or 0),
                    (j==1 and -.954 or .456)+.324*lift*cos(angle)+(j==2 and .323 or -.036)*hop)
            end
        end
        p.Tail=p.Body*C(0,.274,-.98)*A(-.781,.04,.872*sin(6*q))
    else
        error("Unknown pet")
    end
    return p
end

function Pet.new(index,parent)
    local parts=Pet.design(index)
    local model=Instance.new("Model")
    model.Name=Pet.list[index].name
    local nodes,poses={},{}
    for k,a in parts do
        local p=Instance.new("Part")
        p.Name,p.Anchored=a.name,true
        p.CanCollide,p.CanTouch,p.CanQuery,p.CastShadow=false,false,false,false
        p.Material=Enum.Material.SmoothPlastic
        Instance.new("SpecialMesh",p).MeshType=Enum.MeshType.Sphere
        p.Size,p.Color=a.size,Color3.fromHex(a.color)
        p:SetAttribute("Joint",a.group)
        p.Parent=model
        nodes[k]=p
    end
    local function sample(seconds,origin,scale)
        local groups=Pet.pose(index,seconds)
        origin=origin or CFrame.identity
        scale=scale or 1
        if model:GetScale()~=scale then model:ScaleTo(scale) end
        for k,a in parts do
            local cf=groups[a.group]*a.cf
            poses[k]=origin*(cf.Rotation+cf.Position*scale)
        end
        if model:IsDescendantOf(workspace) then
            workspace:BulkMoveTo(nodes,poses,Enum.BulkMoveMode.FireCFrameChanged)
        else
            for k,p in nodes do p.CFrame=poses[k] end
        end
        model.WorldPivot=origin
        return groups
    end
    sample(0)
    model.Parent=parent
    return model,sample
end
return Pet
