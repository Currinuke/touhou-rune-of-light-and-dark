local spell, super = Class(Spell, "wind_flower_data_falsifier")

function spell:init()
	super.init(self)

	self.name = "D.Falsifier"
	self.cast_name = "W.F.\"DATA FALSIFIER\""

	self.effect = "Falsify\nHP stats"
	self.description = ""

	self.cost = 50
	self.target = "party"
	self.tags = {"heal"}
end

-- 官方版本（不可选择目标）
local function originalCast(user, target)
	local magic = user.chara:getStat("magic")
	local heal = {}
	local percentage = 1
	local per_changed = false

	for index, battler in ipairs(target) do
		-- 获取各队员的剩余HP百分比
		local max_health = battler.chara:getStat("health") + magic * 10
		local health = battler.chara:getHealth()
		local _per = health / max_health
		heal[index] = _per
		if _per < percentage then
			percentage = _per
			per_changed = true
		end
	end

	local real_target = {}
	if per_changed then
		for index, battler in ipairs(target) do
			-- 选中最低百分比的队员
			if heal[index] <= percentage then
				table.insert(real_target, battler)
			end
		end
	else
		real_target = target
	end

	if #real_target > 0 then
		local battler = real_target[MathUtils.randomInt(1, #real_target)]
		local max_health = battler.chara:getStat("health") + magic * 10
		local health = battler.chara:getHealth()
		battler.chara:setHealth(math.max(health, max_health))
		battler:checkHealth(false)
		battler:flash()
		Assets.playSound("falsifier")
	end
end

-- 非官方版本（全体回复）
local function unofficialCast(user, target)
	local heal = user.chara:getStat("magic") * 5
	local play_sound = false

	for _, battler in ipairs(target) do
		local max_health = battler.chara:getStat("health") + heal
		local health = battler.chara:getHealth()
		if health < max_health then
			battler.chara:setHealth(math.min(health + heal, max_health))
			battler:checkHealth(false)
			battler:flash()
			play_sound = true
		end
	end

	if play_sound then
		Assets.playSound("falsifier")
	end
end

function spell:onCast(user, target)
	local type = Kristal.getLibConfig("throld-data", "dataFalsifierType") or "original"

	if type == "unofficial" then
		unofficialCast(user, target)
	else
		originalCast(user, target)
	end
end

return spell