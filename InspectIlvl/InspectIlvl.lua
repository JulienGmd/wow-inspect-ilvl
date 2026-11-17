local text

local function ShowItemLevel()
	text:SetText(string.format("%.1f", C_PaperDollInfo.GetInspectItemLevel(InspectFrame.unit)))
end

-- InspectFrame exists from the first inspection, and INSPECT_READY fires several times for it.
local function OnInspectReady(self)
	self:UnregisterEvent("INSPECT_READY")
	-- A frame of its own draws over the border of InspectFrame.
	local holder = CreateFrame("Frame", nil, InspectFrame)
	holder:SetPoint("TOPRIGHT", -4, -34)
	holder:SetSize(55, 20)
	text = holder:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	text:SetPoint("CENTER")
	hooksecurefunc(InspectFrame, "Show", ShowItemLevel)
end

local events = CreateFrame("Frame")
events:RegisterEvent("INSPECT_READY")
events:SetScript("OnEvent", OnInspectReady)
