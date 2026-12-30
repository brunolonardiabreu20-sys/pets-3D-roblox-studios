--!nonstrict
-- Opal drake. Wings start at the shoulder and extend past the crown.
local K=require(script.Parent.Craft)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local box,cut=K.box,K.cut
local night,deep,base,iris,lav="19112E","37206D","6232BF","824BED","B08CFF"
local brass,gold,light="BA5222","FFAD27","FFE783"
local teal,cyan,ice="00ACBE","38F7FA","E3FFFF"
local white,black="FFF9DE","0E0B29"
local neon=Enum.Material.Neon
local function gem(m,n,o,w,h,col)
    local top=o*V(0,h*.5,0)
    local bot=o*V(0,-h*.5,0)
    local l,r=o*V(-w*.5,0,0),o*V(w*.5,0,0)
    local center=o*V(.075*w,.05*h,.25*w)
    K.tri(m,n,top,l,center,col[1])
    K.tri(m,n,top,center,r,col[2])
    K.tri(m,n,l,bot,center,col[3])
    K.tri(m,n,bot,r,center,col[4])
end
local function wing(m,s)
    local function v(x,y,z) return V(x*s,y,z) end
    local root,elbow,wrist=v(1.52,3.01,-.66),v(4.45,4.28,-1.13),v(6.02,7.92,-1.59)
    local w=K.group(m,if s<0 then "WestWing" else "EastWing",C(root))
    local edge={v(9.12,6.62,-2.06),v(8.12,5.46,-2.06),v(8.7,3.49,-2.42),
        v(7.33,3.88,-2.26),v(7.02,2.18,-2.67),v(5.8,3.12,-2.18),
        v(5.09,1.69,-2.49),v(4.07,2.56,-1.9),v(2.08,2.06,-1.31)}
    local shades={"A568FF","7542DB","7A51EF","472498","694BEC","3E2AAB","4627A4","291867"}
    for i=1,8 do
        local a,b=edge[i],edge[i+1]
        local x,y=wrist:Lerp(a,.76),wrist:Lerp(b,.76)
        K.tri(w,"Membrane",wrist,x,y,shades[i])
        K.quad(w,"Aurora",x,a,b,y,if i%2==1 then "45EAF4" else "167BDE")
    end
    K.tri(w,"Web",wrist,elbow,edge[9],deep)
    K.tri(w,"Web",elbow,root,edge[9],base)
    for i=3,7,2 do
        K.line(w,"Finger",wrist,edge[i],.13,.13,night)
        box(w,"Cap",C(edge[i])*A(0,0,.785),V(.224,.224,.222),gold)
    end
    K.line(w,"Arm",root,elbow,.61,.605,deep)
    K.line(w,"Forearm",elbow,wrist,.433,.4,night)
    K.line(w,"Batten",wrist,edge[1],.245,.244,deep)
    K.line(w,"Piping",wrist+v(0,.124,.095),edge[1]+v(0,.124,.095),.071,.088,gold)
    box(w,"Elbow",C(elbow)*A(0,0,.785),V(.768,.768,.758),iris)
    box(w,"Clasp",C(wrist)*A(0,0,.785),V(.87,.87,.66),gold)
    box(w,"Inlay",C(wrist+v(0,0,.344))*A(0,0,.785),V(.523,.523,.122),cyan,neon)
    K.tri(w,"Spur",wrist+v(-.302,0,0),wrist+v(.28,0,0),v(6.806,9.055,-1.55),light,nil,.339)
    for i=1,5,2 do
        local pos=wrist:Lerp(edge[i]:Lerp(edge[i+1],.519),.57)+V(0,0,.094)
        box(w,"Glimmer",C(pos)*A(0,0,.785),V(.212,.212,.08),ice,neon)
    end
end
local function face(root)
    local h=K.group(root,"Head",C(0,3.96,1.076))
    cut(h,"Skull",C(0,5.375,1.529),V(5.038,3.739,3.581),base,.555)
    cut(h,"Crown",C(0,6.742,1.524),V(4.812,1.245,3.15),iris,.422)
    cut(h,"Jaw",C(0,3.764,3.47),V(3.056,.845,2.186),lav,.218)
    cut(h,"Grin",C(0,4.065,3.629),V(3.114,.657,2.012),black,.24)
    box(h,"Tongue",C(0,3.923,4.651),V(1.497,.255,.12),"FF638B")
    local nose=cut(h,"Snout",C(0,4.73,3.779),V(3.48,1.233,2.156),iris,.304)
    K.G.point(nose,"Breath",C(0,4.108,4.926))
    for s=-1,1,2 do
        local function v(x,y,z) return V(x*s,y,z) end
        local function panel(n,x,y,z,w,l,d,color,angle,mat)
            return box(h,n,C(v(x,y,z))*A(0,0,s*(angle or 0)),V(w,l,d),color,mat)
        end
        for i=0,1 do
            local y=4.01+i*.948
            K.tri(h,"Ruff",v(2.211,y+1.211,1.983),v(2.053,y-.219,1.983),v(3.21+i*.291,y+.061,1.073),if i==0 then deep else iris,nil,.88)
        end
        K.tri(h,"Ear",v(2.036,5.632,2.024),v(2.126,6.971,2.024),v(3.798,7.395,.737),base,nil,.619)
        K.tri(h,"EarSilk",v(2.483,6.024,2.104),v(2.488,6.898,2.074),v(3.551,7.216,1.195),"EC66DF",nil,.182)
        -- A split, two-tone horn and a wide gold socket.
        local ring=C(v(1.593,7.238,1.389))*A(-.195,0,-.288*s)
        box(h,"HornBase",ring,V(1.371,.696,1.448),deep)
        box(h,"Cuff",ring*C(0,.346,0),V(1.473,.318,1.517),gold)
        local a,b,c=v(1.092,7.646,1.42),v(2.333,7.22,1.42),v(2.598,9.714,.295)
        K.tri(h,"Horn",a,b,c,"D954F1",nil,1.123)
        K.tri(h,"Facet",a+V(0,0,.639),a:Lerp(b,.49)+V(0,0,.638),c+V(0,0,.623),"FFA8FA",nil,.083)
        -- Pixel eyes with a broad angular top lid.
        panel("Socket",1.493,5.699,3.353,1.454,1.585,.2,night)
        panel("Iris",1.494,5.624,3.479,1.153,1.288,.096,teal)
        panel("Light",1.495,5.203,3.54,.986,.31,.071,cyan,0,neon)
        panel("Pupil",1.401,5.803,3.552,.853,.953,.111,black)
        panel("Catchlight",1.218,6.032,3.631,.38,.38,.058,"FFFFFF",0,neon)
        panel("Pin",1.784,5.543,3.637,.16,.16,.059,ice)
        panel("Brow",1.515,6.495,3.546,1.937,.395,.317,deep,.244)
        panel("Nostril",.883,4.846,4.869,.311,.25,.08,deep,.22)
        K.tri(h,"Fang",v(.849,4.293,4.795),v(1.349,4.293,4.795),v(1.026,3.636,4.795),white,nil,.206)
        for i=0,1 do panel("Mark",1.852+.35*i,4.618-.208*i,3.358,.199,.199,.081,lav,.785) end
    end
    gem(h,"Tiara",C(0,6.567,3.4),1.208,1.912,{light,gold,gold,brass})
    gem(h,"Opal",C(0,6.575,3.637),.782,1.269,{ice,cyan,teal,"235BC5"})
end
return function()
    local m=K.group(nil,"Quartz")
    local body=K.group(m,"Body")
    local back=cut(body,"Thorax",C(0,2.625,-.28),V(4.518,4.282,5.239),deep,.611)
    K.G.point(back,"Follow",C())
    for i=0,3 do
        local f=C(0,.965+i*.651,2.31+i*.118)
        box(body,"Gorget",f*A(.19,0,0),V(2.13+i*.227,.758,.769),if i%2==0 then gold else light)
    end
    gem(body,"Clasp",C(0,2.271,3.072),1.36,1.473,{deep,night,deep,night})
    gem(body,"Heart",C(0,2.271,3.287),.951,1.106,{cyan,ice,teal,"187BE9"})
    for s=-1,1,2 do
        for i=0,1 do
            local x,z=s*(1.65+.498*i),1.754-i*3.261
            local leg=K.group(m,(if i==0 then "Front" else "Rear")..(if s<0 then "West" else "East"),C(x,2.519,z))
            box(leg,"Leg",C(x,1.966,z-.206)*A(-.187,0,.087*s),V(1.43+.44*i,2.492,1.506+.53*i),base)
            box(leg,"Cuff",C(x,1.267,z),V(1.797,.445,1.846),gold)
            box(leg,"Edge",C(x,1.079,z),V(1.834,.166,1.87),night)
            cut(leg,"Paw",C(x,.506,z+.223),V(1.998,1.012,2.085),deep,.209)
            for j=-1,1 do
                local a=C(x+j*.521,.032,z+1.07-.12*math.abs(j))*A(0,.203*j,0)
                K.tri(leg,"Claw",a*V(0,0,0),a*V(0,.61,0),a*V(0,0,.738),white,nil,.388)
            end
        end
        wing(m,s)
    end
    local tail=K.group(m,"Tail",C(0,1.69,-2.193))
    local p=V(0,1.652,-2.207)
    for i=1,8 do
        local t=i/8
        local q=V(5.773*math.sin(t*1.79),1.538-.665*math.sin(t*3.803)+1.269*t^5,-2.25-2.916*math.sin(t*2.757))
        local d=1.873-t*1.31
        local tangent=(q-p).Unit
        K.line(tail,"Segment",p-tangent*.273,q+tangent*.273,d,d,if i%3==1 then iris else base)
        p=q
    end
    gem(tail,"Tip",C(p+V(-.2,.39,.176))*A(.04,0,.34),1.287,1.929,{ice,cyan,teal,iris})
    face(m)
    return m
end
