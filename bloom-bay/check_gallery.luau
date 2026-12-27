local P=require(game.ReplicatedStorage.BloomPets:Clone())
local root=workspace.BloomBay
local result={}
assert(#root:GetChildren()==5)
for i,v in P.list do
 local model=root[v.name]
 local parts=P.design(i)
 local f=P.pose(i,0)
 assert(#model:GetChildren()==#parts)
 local max=0
 for _,a in parts do
  local p=model[a.name]
  local want=CFrame.new((i-3)*5.2,0,0)*f[a.group]*a.cf
  assert(p.Anchored and not p.CanCollide and not p.CanTouch and not p.CanQuery and not p.CastShadow)
  assert(p:FindFirstChildOfClass("SpecialMesh").MeshType==Enum.MeshType.Sphere)
  assert(p.Material==Enum.Material.SmoothPlastic and string.upper(p.Color:ToHex())==a.color)
  assert((p.Size-a.size).Magnitude<.0001)
  -- Compare components directly. Inverse cosine near identity amplifies rounding.
  local target={want:GetComponents()}
  for k,vv in {p.CFrame:GetComponents()} do
   max=math.max(max,math.abs(vv-target[k]))
  end
 end
 result[v.name]={count=#parts,error=max}
 assert(max<.0001)
end
for _,v in root:GetDescendants() do assert(not v:IsA("LuaSourceContainer")) end
print(game:GetService("HttpService"):JSONEncode(result))
return result
