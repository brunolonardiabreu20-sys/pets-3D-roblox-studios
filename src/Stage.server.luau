-- Dedicated display place only. No character or inventory is required.
game:GetService("Players").CharacterAutoLoads = false
local preview = workspace:FindFirstChild("Tidepool")
if preview then preview:Destroy() end
