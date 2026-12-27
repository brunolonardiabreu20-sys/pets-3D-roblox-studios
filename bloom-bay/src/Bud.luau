-- A presentation of a known reward. No roll, saving or entitlement logic.
local ball=require(script.Parent.Lagoon).ball
local C,V,A= CFrame.new,Vector3.new,CFrame.Angles
local pi,sin,cos=math.pi,math.sin,math.cos
local function unit(t) return math.clamp(t,0,1) end
local function ease(t) return 1-(1-unit(t))^3 end
return function(parent,info)
    local jar=Instance.new("Folder")
    jar.Name="Shell"
    jar.Parent=parent
    local pieces,stars={},{}
    local function bead(s,cf,x,y,z,col)
        local p=ball(jar,cf,V(x,y,z),col)
        table.insert(pieces,{p,s,cf})
    end
    for _,s in {-1,1} do
        local size=s>0 and 2.28 or 2.52
        bead(s,C(0,s*.365,0),size,2.29,size,s>0 and "FFF2C8" or info.color)
        for j=1,9 do
            local a=j*pi*2/9
            local cf=A(0,a,0)*C(0,s*.196,1.156)
            bead(s,cf,.312,.412,.164,s>0 and info.color or "FFF4D8")
            bead(s,cf*C(0,.553*s,-.025),.213,.213,.132,info.accent)
        end
    end
    for s=-1,1,2 do
        bead(1,C(s*.222,1.58,0)*A(.13,0,-.948*s),.367,.914,.379,s<0 and "65C355" or "96E276")
    end
    for j=1,19 do
        local col=({"FFFEDB","FFCE3E",info.accent,info.color})[j%4+1]
        local a=ball(jar,C(),V(.153,.417,.154),col)
        local b=ball(jar,C(),V(.12,.303,.118),col)
        a.Material,b.Material=Enum.Material.Neon,Enum.Material.Neon
        stars[j]={a,b}
    end
    return function(t)
        local u=unit((t-.68)/.605)
        local split=ease(u)
        local angle=.191*sin(t*20+t*t*14)*ease(t/.42)*(1-split)
        for _,v in pieces do
            local s=v[2]
            v[1].CFrame=C(0,1.521,0)*A(0,0,angle)*C(s*2.56*split,(s>0 and 1.029 or .301)*split,-.36*split)
                *A(0,0,-s*split*1.51)*v[3]
            v[1].Transparency=unit((u-.244)/.756)
        end
        for j,p in stars do
            local v=unit((t-.651-j%4*.024)/.945)
            local a=j*2.4+v*.23
            local r=(2.6+.43*(j%4))*ease(v)
            local cf=C(cos(a)*r,1.5+sin(a)*r*.53+2.4*v-2.42*v*v,-.36+cos(j*3)*.55)*A(0,0,v*3+j)
            p[1].CFrame=cf
            p[2].CFrame=cf*A(0,0,pi*.5)
            local alpha=1-unit(v*12)*(1-v^4)
            p[1].Transparency,p[2].Transparency=alpha,alpha
        end
        local k=unit((t-.715)/.67)
        local scale=math.max(.12,1+2.63*(k-1)^3+1.63*(k-1)^2)
        local lift=3.24*k*(1-k)
        if t>=1.709 then jar:Destroy() end
        return k>0,scale,lift
    end
end
