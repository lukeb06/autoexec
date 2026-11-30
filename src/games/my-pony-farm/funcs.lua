local GameUtils = require("./utils")

local M = {}

M.autoBuy100Toggled = false

M.toggleAutoBuy100 = function(value)
	M.autoBuy100Toggled = value
end

M.autoBuyUpgradeToggled = false

M.toggleAutoBuyUpgrade = function(value)
	M.autoBuyUpgradeToggled = value
end

M.autoBuyUpgradeSpeedToggled = false

M.toggleAutoBuyUpgradeSpeed = function(value)
	M.autoBuyUpgradeSpeedToggled = value
end

task.spawn(function()
	while task.wait() do
		GameUtils.grabAllDrops()
	end
end)

task.spawn(function()
	while task.wait() do
		local mult = GameUtils.getMult()

		if mult > 1.95 then
			GameUtils.touchDepositButton()
		end
	end
end)

task.spawn(function()
	while task.wait() do
		GameUtils.touchCollectButton()
	end
end)

task.spawn(function()
	while task.wait() do
		if M.autoBuy100Toggled then
			GameUtils.touchAdd100Button()
		end
	end
end)

task.spawn(function()
	while task.wait() do
		if M.autoBuyUpgradeToggled then
			GameUtils.touchUpgradeButton()
		end
	end
end)

task.spawn(function()
	while task.wait() do
		if M.autoBuyUpgradeSpeedToggled then
			GameUtils.touchUpgradeSpeedButton()
		end
	end
end)

return M
