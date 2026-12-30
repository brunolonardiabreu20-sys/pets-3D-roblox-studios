--!nonstrict
-- The two wing wrists, tail and head can be posed without moving the feet.
local K=require(script.Parent.Craft)
local C,A,V=CFrame.new,CFrame.Angles,Vector3.new
local night,iris,plum,periwinkle="201445","5F36BB","412283","9663F6"
local gold,honey,pale="FFB032","FFE87E","FFF2CD"
local ink,pool,sky="100B2F","11DFC9","75FFFD"
local neon=Enum.Material.Neon

-- Faceted kite/spike with a bright face and a dark return.
local function crystal(m,name,a,b,t,w,d,colors)
    local mid=a:Lerp(b,t)
    local z=(b-a).Unit
    local x=V(0,0,1):Cross(z).Unit
    local y=x:Cross(z)
    local ring={mid+x*w,mid+y*d,mid-x*w,mid-y*d}
    for j=1,4 do
        local u,v=ring[j],ring[j%4+1]
        K.tri(m,name,a,u,v,colors[j%#colors+1])
        K.tri(m,name,b,u,v,colors[(j-1)%#colors+1])
    end
end
local prism={"FFF4FC","FFA9F5","AC4DEB","6C42EB"}
local frost={"F2FFFF",sky,"03C1DF","2B67E9"}
local function star(p,pos,w)
    for _,a in {0,math.pi*.5} do
        K.ball(p,"Star",C(pos)*A(0,0,a),V(.22*w,w,.142*w),sky,neon)
    end
end

local function wing(m,s)
    local function v(x,y,z) return V(x*s,y,z) end
    local a,b,c=v(1.5,2.94,-.64),v(3.59,4.29,-1.11),v(4.876,7.21,-1.541)
    local p=K.group(m,if s<0 then "WestWing" else "EastWing",C(a))
    local tip=v(8.067,6.72,-2.019)
    local q,r,u=v(7.807,3.635,-2.42),v(6.403,2.223,-2.502),v(4.694,1.401,-2.339)
    local outline={tip,v(7.199,5.412,-1.916),q,v(6.59,3.654,-2.135),r,v(5.377,2.761,-2.08),u,v(3.773,2.494,-1.75),v(2.07,1.983,-1.32)}
    local shades={"956BFD","693FF3","6154FF","442BC4","534BFA","3D2BB2","4830C7","321F87"}
    for i=1,#outline-1 do
        local d,e=outline[i],outline[i+1]
        local j,k=c:Lerp(d,.746),c:Lerp(e,.746)
        K.tri(p,"Silk",c,j,k,shades[i])
        K.quad(p,"Iridescence",j,k,e,d,if i%2==1 then "19D9F2" else "3187F8")
    end
    K.tri(p,"Web",c,b,outline[#outline],plum)
    K.tri(p,"Web",b,a,outline[#outline],plum)
    for _,d in {q,r,u} do
        K.rod(p,"Rib",c,d,.112,night)
        K.ball(p,"Bead",C(d),V(.194,.229,.194),gold)
    end
    K.rod(p,"Shoulder",a,b,.514,plum)
    K.rod(p,"Spar",b,c,.35,night)
    K.ball(p,"Elbow",C(b),V(.608,.608,.608),iris)
    K.rod(p,"LeadingEdge",c,tip,.233,night)
    K.rod(p,"Piping",c+V(0,.096,.08),tip+V(0,.096,.08),.077,gold)
    K.ball(p,"Wrist",C(c),V(.706,.706,.706),gold)
    K.ball(p,"Opal",C(c+V(0,0,.217)),V(.474,.474,.399),pool)
    crystal(p,"WingClaw",c,v(5.396,8.115,-1.655),.36,.258,.201,prism)
    for _,pair in {{1,2},{3,4},{5,6}} do
        local mid=outline[pair[1]]:Lerp(outline[pair[2]],.572)
        star(p,c:Lerp(mid,.578)+V(0,0,.08),.407)
        K.ball(p,"Dew",C(c:Lerp(mid,.404)+V(0,0,.082)),V(.106,.106,.106),pale,neon)
    end
end

local function head(m)
    local h=K.group(m,"Head",C(0,3.718,.944))
    K.ball(h,"Brow",C(0,5.215,1.693),V(5.539,4.389,4.223),iris)
    K.ball(h,"Chin",C(0,4.028,3.166),V(3.22,1.285,2.283),"C699FF")
    K.ball(h,"Smile",C(0,4.126,3.352),V(3.116,.903,2.207),ink)
    K.ball(h,"Tongue",C(0,3.946,4.264),V(1.057,.321,.444),"FF7197")
    local snout=K.ball(h,"Snout",C(0,4.668,3.597),V(3.386,1.416,2.201),periwinkle)
    K.G.point(snout,"Breath",C(0,4.167,4.729))
    for s=-1,1,2 do
        local function v(x,y,z) return V(x*s,y,z) end
        local base=v(1.536,6.473,1.12)
        local bend=v(2.127,7.624,.365)
        K.rod(h,"HornSocket",base,base:Lerp(bend,.484),1.417,night)
        K.rod(h,"HornGold",base:Lerp(bend,.367),base:Lerp(bend,.547),1.55,gold)
        crystal(h,"Amethyst",base,v(2.351,9.23,-.299),.451,.81,.805,prism)
        crystal(h,"Shard",base,v(3.122,8.139,.379),.514,.501,.46,frost)
        crystal(h,"Ear",v(1.93,5.938,1.166),v(3.794,6.933,.361),.44,.704,.388,{"D66DF1","A54DEA",iris,night})
        for i=0,1 do
            crystal(h,"Mane",v(1.957,4.077+i*.527,1.674),v(3.21+i*.508,3.34+i*1.143,1.028),.473,.604,.509,{periwinkle,iris,plum,night})
        end
        local e=C(v(1.565,5.519,3.406))*A(-.086,.481*s,.166*s)
        local function part(n,x,y,z,w,l,d,c) K.ball(h,n,e*C(x,y,z),V(w,l,d),c) end
        part("EyeLine",0,0,0,1.481,1.826,.619,night)
        part("Iris",0,-.039,.167,1.269,1.543,.424,pool)
        part("Pupil",-.043*s,.089,.244,1.094,1.303,.366,ink)
        part("Gleam",-.22,.36,.41,.435,.463,.091,"FFFFFF")
        part("Spark",.328,-.221,.39,.161,.161,.072,pale)
        K.ball(h,"Arch",e*C(0,.84,-.119)*A(0,0,.168*s),V(1.824,.352,.452),plum)
        K.ball(h,"Nostril",C(v(.607,4.946,4.564))*A(-.426,.301*s,-.38*s),V(.274,.379,.141),plum)
        crystal(h,"Fang",v(1.026,4.48,4.094),v(.923,3.741,4.342),.255,.179,.172,{pale,"FFFDF5","EDC5F4","FFD394"})
        for i=0,2 do
            K.ball(h,"CheekScale",C(v(1.877+i*.208,4.513+math.sin(i*1.62)*.178,3.142-i*.204))*A(0,.668*s,0),V(.19,.161,.136),sky)
        end
    end
    crystal(h,"Tiara",V(0,5.966,3.696),V(0,7.663,2.781),.49,.612,.265,{gold,honey,"EC7712","FF9836"})
    crystal(h,"Lodestar",V(0,6.162,3.711),V(0,7.474,3.01),.514,.419,.362,frost)
    star(h,V(-.119,6.951,3.747),.323)
end

return function()
    local root=K.group(nil,"Quartz")
    local torso=K.group(root,"Body")
    local base=K.ball(torso,"Trunk",C(0,2.497,-.18),V(4.951,4.813,5.737),plum)
    K.G.point(base,"Follow",C())
    K.ball(torso,"Chest",C(0,2.21,1.067),V(3.779,4.127,3.398),iris)
    for i=0,3 do
        K.ball(torso,"Gorget",C(0,1.029+i*.546,2.131+.401*math.sin(i*.763))*A(.14,0,0),V(2.34+i*.185,1.093,1.199),if i%2==0 then gold else honey)
    end
    crystal(torso,"Medallion",V(0,1.584,2.951),V(0,3.221,3.053),.494,.684,.48,{night,iris,night,plum})
    crystal(torso,"Heartstone",V(0,1.781,3.197),V(0,3.058,3.276),.493,.483,.409,frost)
    for s=-1,1,2 do
        for i=0,1 do
            local x,z=s*(1.697+.598*i),1.786-i*3.029
            local leg=K.group(root,("Leg%d%s"):format(i,if s<0 then "West" else "East"),C(x,2.318,z))
            K.ball(leg,"Forearm",C(x,1.716,z-.292)*A(.266,0,.158*s),V(1.689+.677*i,2.897,1.773+i*.592),iris)
            K.disc(leg,"Bangle",C(x,1.231,z-.091),1.908,.299,gold)
            K.disc(leg,"Rim",C(x,.997,z-.057),1.876,.202,night)
            K.ball(leg,"Paw",C(x,.619,z+.237),V(2.091,1.238,2.214),plum)
            for j=-1,1 do
                local p=C(x+j*.535,.395,z+1.021-.127*math.abs(j))*A(.28,.217*j,0)
                K.ball(leg,"Claw",p,V(.473,.516,.954),pale)
            end
        end
        wing(root,s)
    end
    local tail=K.group(root,"Tail",C(0,1.521,-2.242))
    for i=0,10 do
        local t=i/10
        local p=V(5.61*math.sin(t*1.83),1.471-.668*math.sin(t*3.69)+.998*t^4,-1.835-2.953*math.sin(t*2.769))
        local d=2.147-1.524*t
        K.ball(tail,"Scale",C(p),V(d,d,d),if i%3==1 then periwinkle else iris)
    end
    crystal(tail,"TailSpike",V(5.415,2.90,-2.913),V(4.324,4.463,-2.584),.373,.739,.408,frost)
    head(root)
    return root
end
