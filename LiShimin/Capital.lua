local function conquered(id,old,cityID,x,y)
  if not PlayerConfigurations[id] or PlayerConfigurations[id]:GetLeaderTypeName() ~= "LEADER_LSM_TANG" then return end
  local p=Players[id]
  local city=p:GetCities():FindID(cityID)
  if not city or not city:IsOriginalCapital() then return end
  local founder=city:GetOriginalOwner()
  if founder==id or not Players[founder] or not Players[founder]:IsMajor() then return end
  local key="LSM_CAPITAL_"..founder
  if p:GetProperty(key) then return end
  p:AttachModifierByID("LSM_TITLE")
  p:SetProperty(key,1)
end
GameEvents.CityConquered.Add(conquered)
