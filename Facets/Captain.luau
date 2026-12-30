--!nonstrict
-- Captain. Eight articulated-looking arms, a split brim and a square spyglass.
local K=require(script.Parent.Craft)
local V,C,A=Vector3.new,CFrame.new,CFrame.Angles
local box,cut,line,tri=K.box,K.cut,K.line,K.tri
local ink,navy,trim="100F2A","20214C","393D72"
local red,rose,berry,blush="FF534B","F33449","C41D46","FF9983"
local gold,honey,ivory="FFBF26","D37913","FFF4D7"
local teal,ice="09CBCA","76FFF4"
local function hat(p)
    cut(p,"Bandana",C(0,4.403,0),V(4.741,.461,3.644),berry,.143)
    cut(p,"Crown",C(0,5.137,-.208),V(4.753,1.603,3.447),ink,.486)
    cut(p,"Cockade",C(0,5.435,1.264),V(2.932,2.147,1.226),navy,.496)
    local crest=V(0,6.625,1.906)
    for s=-1,1,2 do
        local a,b,c,d=V(0,4.432,1.906),V(s*2.265,4.432,1.906),V(s*3.479,5.547,1.906),V(s*2.041,5.317,1.906)
        tri(p,"Peak",a,crest,d,navy,nil,.413)
        tri(p,"Fold",a,d,b,navy,nil,.413)
        tri(p,"Flare",b,d,c,navy,nil,.413)
        local function seam(u,v)
            line(p,"Braid",u,v,.478,.157,gold)
        end
        seam(crest,d)
        seam(d,c)
        line(p,"Brim",b,c,.501,.189,ink)
        K.quad(p,"SideFold",b,c,V(s*2.267,5.669,-1.588),V(s*2.22,4.515,-1.592),ink,nil,.122)
        line(p,"SideTrim",c,V(s*2.267,5.669,-1.588),.245,.162,honey)
        local bone=C(s*.515,5.191,2.158)*A(0,0,.534*s)
        box(p,"Bone",bone,V(.883,.105,.092),ivory)
        box(p,"Knot",bone*C(.418*s,0,.015),V(.163,.253,.112),ivory)
    end
    box(p,"Hatband",C(0,4.448,1.923),V(4.676,.208,.506),ink)
    box(p,"Stripe",C(0,4.47,2.186),V(4.439,.075,.059),gold)
    cut(p,"JollyRoger",C(0,5.476,2.201),V(1.014,.818,.161),ivory,.158)
    for s=-1,1,2 do
        box(p,"Socket",C(.246*s,5.433,2.302)*A(0,0,.252*s),V(.281,.249,.065),ink)
    end
    for i=-1,1 do box(p,"Tooth",C(i*.22,5.053,2.224),V(.156,.29,.134),ivory) end
    -- A two-tone pennant of triangular feather barbs.
    local quill,point=V(1.693,5.127,.765),V(3.607,7.43,.515)
    local mid=V(2.819,6.259,.64)
    tri(p,"Feather",quill,mid,V(2.19,6.836,.61),teal,nil,.151)
    tri(p,"Vane",V(2.19,6.836,.61),mid,point,ice,nil,.152)
    tri(p,"Plume",quill,mid,V(3.539,5.954,.67),"058AAB",nil,.151)
    tri(p,"Crest",mid,point,V(3.41,6.432,.68),teal,nil,.151)
    line(p,"Shaft",quill,mid,.174,.087,ivory)
    line(p,"Spine",mid,point,.173,.082,ivory)
end

local function face(p)
    local mantle=cut(p,"Mantle",C(0,2.936,0),V(4.58,3.552,3.5),red,.422)
    K.G.point(mantle,"Focus",C(0,3.013,1.823))
    for s=-1,1,2 do
        box(p,"Freckle",C(s*2.29,2.815,.394)*A(.46,0,0),V(.084,.442,.442),rose)
        box(p,"Temple",C(s*2.29,3.326,-.207)*A(.46,0,0),V(.082,.529,.529),rose)
        box(p,"Rouge",C(s*1.487,2.477,1.774),V(.719,.231,.084),blush)
    end
    line(p,"EyeStrap",V(-.238,4.363,1.81),V(2.262,2.769,1.81),.149,.271,ink)
    line(p,"HeadStrap",V(2.29,2.769,1.838),V(2.29,3.514,-1.715),.157,.272,ink)
    local patch=C(1.107,3.281,1.96)*A(0,0,-.146)
    cut(p,"Patch",patch,V(1.297,1.205,.215),ink,.217)
    for s=-1,1,2 do
        box(p,"TreasureMark",patch*C(0,0,.133+.008*s)*A(0,0,s*.781),V(.758,.167,.068),gold)
    end
    box(p,"Eye",C(-1.014,3.314,1.83),V(.905,1.053,.186),ink)
    box(p,"Iris",C(-1.013,2.971,1.939),V(.71,.208,.07),"068294")
    box(p,"Catchlight",C(-1.167,3.543,1.95),V(.348,.33,.083),ivory)
    box(p,"Spark",C(-.79,3.181,1.968),V(.163,.16,.075),ice)
    box(p,"Brow",C(-1.164,4.057,1.809)*A(0,0,.143),V(.908,.195,.129),berry)
    cut(p,"Grin",C(.007,2.501,1.814),V(1.047,.626,.157),ink,.158)
    box(p,"Tongue",C(.06,2.339,1.916),V(.533,.174,.069),rose)
    box(p,"Fang",C(.293,2.713,1.915),V(.219,.232,.081),ivory)
    local hoop=C(2.385,2.285,1.421)*A(0,.22,.7854)
    for s=-1,1,2 do
        box(p,"Hoop",hoop*C(s*.299,0,0),V(.145,.723,.177),gold)
        box(p,"Hoop",hoop*C(0,s*.299,0),V(.718,.145,.172),gold)
    end
    box(p,"Stud",C(2.322,2.743,1.427),V(.256,.247,.242),honey)
end

local function arm(p,points,widths,t,buttons)
    for j,pt in points do
        local r=widths[j]
        box(p,"Joint",C(pt),V(r,r,r),t)
        if j>1 then
            local a=points[j-1]
            line(p,"Arm",a,pt,r,r,t)
        end
        if buttons and j>1 then
            box(p,"Sucker",C(pt)*C(0,0,r*.556)*A(0,0,.216*j),V(r*.485,r*.485,.164),blush)
        end
    end
end

return function()
    local root=K.group(nil,"Captain")
    local head=K.group(root,"Head",C(0,2.211,0))
    face(head)
    hat(head)
    cut(root,"Collar",C(0,1.461,0),V(3.914,.684,3.909),navy,.182)
    box(root,"Coin",C(0,1.491,2)*A(0,0,.785),V(.825,.825,.188),gold)
    box(root,"Gem",C(0,1.491,2.107)*A(0,0,.785),V(.443,.443,.133),teal)
    for s=-1,1,2 do
        arm(root,{V(s*.759,1.149,1.116),V(s*.893,.56,2.045),V(s*1.612,.481,2.876),V(s*2.427,.614,2.989),V(s*2.83,1.184,2.781)},{1.128,1.12,.962,.758,.571},red,true)
        arm(root,{V(s*1.314,1.01,-.163),V(s*2.076,.59,.169),V(s*3.125,.502,.439),V(s*3.879,.342,.068)},{1.327,1.18,1.004,.684},rose,true)
        arm(root,{V(s*1.074,1.17,-1.036),V(s*1.336,.635,-2.076),V(s*2.228,.519,-2.83),V(s*3.026,.543,-2.841),V(s*3.492,1.097,-2.701)},{1.356,1.27,1.038,.675,.541},berry,false)
    end
    local wave=K.group(root,"Wave",C(1.475,1.398,.733))
    arm(wave,{V(1.475,1.398,.733),V(2.66,1.36,.7),V(3.686,1.883,.755),V(4.376,2.859,.875),V(4.378,3.807,.97),V(3.924,4.19,1.202)},{1.17,1.025,.894,.817,.67,.531},red,true)
    local hold=K.group(root,"Spyglass",C(-1.5,1.41,.842))
    arm(hold,{V(-1.5,1.41,.842),V(-2.72,1.476,1.104),V(-3.225,1.955,1.833)},{1.185,1.11,.924},red,true)
    local a,b=V(-2.052,1.801,1.481),V(-3.791,2.92,3.442)
    local cf=CFrame.lookAt(b,a)
    line(hold,"Tube",a,b,.76,.76,navy)
    box(hold,"Grip",cf*C(0,0,-1.89),V(.879,.879,.324),honey)
    box(hold,"Barrel",cf*C(0,0,-.596),V(.995,.995,1.102),trim)
    box(hold,"Band",cf*C(0,0,-1.173),V(1.086,1.086,.186),gold)
    local endcap=box(hold,"Brass",cf,V(1.263,1.263,.445),gold)
    box(hold,"LensRim",cf*C(0,0,.231),V(.956,.956,.113),ink)
    box(hold,"Lens",cf*C(0,0,.294),V(.762,.762,.11),teal)
    box(hold,"Reflection",cf*C(-.153,.175,.362),V(.31,.224,.059),ice)
    K.G.point(endcap,"Lookout",cf*C(0,0,.4))
    return root
end
