-- Paste into Studio's Edit command bar in BloomBay.rbxlx.
-- Save ServerStorage.BloomBayExport to a local .rbxmx, then delete that temporary folder.
local source=game.ReplicatedStorage.BloomPets:Clone()
local P=require(source)
source:Destroy()
local take={fps=24,pets={}}
local function rounded(values)
    for n,v in values do values[n]=math.round(v*1e6)/1e6 end
    return values
end
for i,info in P.list do
    local pet={name=info.name,parts={},frames={}}
    for _,a in P.design(i) do
        table.insert(pet.parts,{
            name=a.name,group=a.group,color=a.color,
            size=rounded({a.size.X,a.size.Y,a.size.Z}),
            cf=rounded({a.cf:GetComponents()}),
        })
    end
    for n=0,96 do
        local sample={}
        for k,cf in P.pose(i,n/take.fps) do sample[k]=rounded({cf:GetComponents()}) end
        table.insert(pet.frames,sample)
    end
    table.insert(take.pets,pet)
end
local text=game.HttpService:JSONEncode(take)
assert(not game.ServerStorage:FindFirstChild("BloomBayExport"),"Move your previous export first")
local folder=Instance.new("Folder")
folder.Name="BloomBayExport"
for j=1,#text,100000 do
    local out=Instance.new("StringValue")
    out.Name=string.format("Part%03d",1+math.floor(j/100000))
    out.Value=text:sub(j,j+99999)
    out.Parent=folder
end
folder.Parent=game.ServerStorage
print("Export ready",#text,"bytes")
return #text
