-- The demo replaces the static Edit gallery with articulated client copies.
game:GetService("Players").CharacterAutoLoads = false
local gallery=workspace:FindFirstChild("BloomBay")
if gallery then gallery:Destroy() end
