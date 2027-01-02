local Rumia, super = Class(EnemyBattler)

function Rumia:init()
	super.init(self)

	self:applyLocalization()

	self:setActor("rumia")
	self:setAnimation("battle/idle", 1/10, true)

	self.max_health = 320
	self.health = 320

	self.attack = 9
	self.defense = 2
	self.money = 0

	self.spare_points = 0

	self.waves = {
		"rumia/wave1",
		"rumia/wave2"
	}

	self.dialogue_offset = {5, 10}
	-- self.exit_on_defeat = false

	self:registerAct(self.act_scare_ya, Game:loc("act_rumia_scare_ya_description"), nil, 32)
	self:registerAct(self.act_strong_wind, Game:loc("act_rumia_strong_wind_description"), {"rin"}, 50)
	self:registerAct(self.act_seijas_idea, Game:loc("act_rumia_seijas_idea_description"), {"seija", "rin"})
end

function Rumia:applyLocalization(update_acts)
	local old_check = self.act_check
	local old_scare_ya = self.act_scare_ya
	local old_strong_wind = self.act_strong_wind
	local old_seijas_idea = self.act_seijas_idea

	self.name = Game:locText("[name:rumia]")
	self.dialogue = {
		Game:loc("enemy_rumia_dialogue")
	}

	self.check = {
		Game:loc("enemy_rumia_check_1_1", {attack = self.attack}),
		Game:loc("enemy_rumia_check_1_2")
	}

	self.text = {
		Game:loc("enemy_rumia_turn_1"),
		Game:loc("enemy_rumia_turn_2")
	}

	self.act_check = Game:loc("act_check")
	self.act_scare_ya = Game:loc("act_rumia_scare_ya")
	self.act_strong_wind = Game:loc("act_rumia_strong_wind")
	self.act_seijas_idea = Game:loc("act_rumia_seijas_idea")

	if self.acts and self.acts[1] then
		self.acts[1].name = self.act_check
	end

	if update_acts then
		for _, act in ipairs(self.acts or {}) do
			if act.name == old_check then
				act.name = self.act_check
			elseif act.name == old_scare_ya then
				act.name = self.act_scare_ya
			elseif act.name == old_strong_wind then
				act.name = self.act_strong_wind
			elseif act.name == old_seijas_idea then
				act.name = self.act_seijas_idea
			end
		end
	end
end

function Rumia:getTarget()
	if self.wave_override == "empty_wave" then
		return nil
	end
	return super.getTarget(self)
end

function Rumia:getNextWaves()
	if self.wave_override == "empty_wave" then
		return {}
	end
	return super.getNextWaves(self)
end

function EnemyBattler:selectWave()
	local waves = self:getNextWaves()
	if waves and #waves > 0 then
		local wave = TableUtils.pick(waves)
		if wave == "empty_wave" then
			wave = nil
		end
		self.selected_wave = wave
		return wave
	end
end

function Rumia:onAct(battler, name)
	if name == self.act_check then
		if self.checked then
			self.check = Game:loc("enemy_rumia_check_2", {attack = self.attack})
		else
			self.check[1] = Game:loc("enemy_rumia_check_1_1", {attack = self.attack})
			self.checked = true
		end
		return super.onAct(self, battler, "Check")
	elseif name == self.act_scare_ya then
		self:addMercy(40)
		battler:setAnimation("battle/intro")
		Assets.playSound("tensionhorn")
		return Game:loc("act_rumia_scare_ya_text")
	elseif name == self.act_strong_wind then
		Game.battle:startActCutscene("rumia", "act_wind")
		return
	elseif name == self.act_seijas_idea then
		Game.battle:startActCutscene("rumia", "act_seijas_idea")
		return error("Yeah i just wanna crash the battle :)")
	end

	return super.onAct(self, battler, name)
end

function Rumia:onTurnEnd()
	self.last_attackers = {}

	if self.mercy > 0 then
		self.text[2] = Game:loc("enemy_rumia_turn_2_mercy", {mercy = self:getMercyDisplay()})
	end
end

function Rumia:onHurt(damage, battler)
	self:toggleOverlay(true)
	if not self:getActiveSprite():setAnimation("hurt") then
		self:toggleOverlay(false)
	end
	self:getActiveSprite():shake(9, 0, 0.5, 2 / 30)

	self.last_attackers = self.last_attackers or {}
	if battler.chara.id ~= "seija" then
		table.insert(self.last_attackers, battler)
	end
end

function Rumia:onDefeat(damage, battler)
	-- 防止敌人逃跑
end

return Rumia