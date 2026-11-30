local function init()
	local UI = require("../../ui")
	local Funcs = require("./funcs")

	local MPFTab = UI.Window:CreateTab("My Pony Farm", "gamepad-2")

	MPFTab:CreateToggle({
		Name = "Auto Buy 100s",
		CurrentValue = false,
		Flag = nil,
		Callback = Funcs.toggleAutoBuy100,
	})

	MPFTab:CreateToggle({
		Name = "Auto Buy Upgrade",
		CurrentValue = false,
		Flag = nil,
		Callback = Funcs.toggleAutoBuyUpgrade,
	})

	MPFTab:CreateToggle({
		Name = "Auto Buy Upgrade Speed",
		CurrentValue = false,
		Flag = nil,
		Callback = Funcs.toggleAutoBuyUpgradeSpeed,
	})
end

return init
