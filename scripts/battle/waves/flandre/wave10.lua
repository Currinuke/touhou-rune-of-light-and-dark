local Wave10, super = Class(Wave)
-- 这个回合写的确实有点乱。对。

function Wave10:onArenaEnter()
	self:setArenaSize(SCREEN_WIDTH, SCREEN_HEIGHT)
	self:setArenaPosition(SCREEN_WIDTH / 2, SCREEN_HEIGHT / 2)
	-- self:setSoulPosition(SCREEN_WIDTH / 2, SCREEN_HEIGHT / 2)
end

function Wave10:getAttackers()
	return {Game.battle.enemies[2]}
end

local textpartyhp
local textsctime
local kogasahp
local seijahp
local rinhp
local flansprtable = {}
local bullettable = {"heart", "diamond", "biground"}
local doubletype = {"none", "left", "right"}
local sniperwait

function Wave10:onStart()
	self.timer:after(0.5,function()
		local flanbspr=Game.battle:addChild(Sprite('enemies/flandre_b/battle/idle',100,70))
		table.insert(flansprtable,flanbspr)
		local flanaspr=Game.battle:addChild(Sprite('enemies/flandre_a/battle/idle',240,70))
		table.insert(flansprtable,flanaspr)
		local flancspr=Game.battle:addChild(Sprite('enemies/flandre_c/battle/idle',380,70))
		table.insert(flansprtable,flancspr)
		local flandspr=Game.battle:addChild(Sprite('enemies/flandre_d/battle/upspin',540,70))
		table.insert(flansprtable,flandspr)
		for _,spr in ipairs(flansprtable) do
			spr:setLayer(BATTLE_LAYERS['below_soul'])
			spr:setOrigin(0.5,0.5)
			spr:setScale(2,2)
			spr:play(1/10)
			spr.alpha=0
			self.timer:tween(0.3,spr,{alpha=1})
		end
		flanbspr.flip_x=true
		flanbspr:setOrigin(0,0.5)
		flanaspr:play(1/5)
	end)
	self.timer:after(1, function()
		local target_size = 32
		local size_mul = 2
		local text = self:spawnObject(Text("{wave_flandre_spellcard_7}", 0, 0, nil, nil, {font = "main_mono", font_size = target_size, wrap = false, align = "right"}), 0, SCREEN_HEIGHT - target_size * size_mul)
		text.draw_every_frame = true
		text.alpha = 0
		text.layer = BATTLE_LAYERS["above_arena"]
		self.timer:tween(0.3, text, {alpha = 1})

		for _, char in ipairs(text.nodes_to_draw) do
			local tx = char[2].current_x
			char[2].current_x = (tx - SCREEN_WIDTH) * size_mul + SCREEN_WIDTH
			char[2].font_size = target_size * size_mul
			self.timer:tween(0.45, char[2], {font_size = target_size, current_x = tx})
		end

		self.timer:after(1.1, function()
			self.timer:tween(1.2, text, {y = 0}, "out-expo", function() text.draw_every_frame = false end)
		end)

		self.spelltext = text
		Assets.playSound('spellcard', 0.5)

		local flanscsprtable={}
		local flanbscspr=Game.battle:addChild(Sprite('enemies/flandre_b/battle/idle_1',480,-250))
		table.insert(flanscsprtable,flanbscspr)
		local flanascspr=Game.battle:addChild(Sprite('enemies/flandre_a/battle/idle_1',580,-160))
		table.insert(flanscsprtable,flanascspr)
		local flancscspr=Game.battle:addChild(Sprite('enemies/flandre_c/battle/idle_1',500,-80))
		table.insert(flanscsprtable,flancscspr)
		local flandscspr=Game.battle:addChild(Sprite('enemies/flandre_d/battle/idle_1',540,0))
		table.insert(flanscsprtable,flandscspr)
		for _,spr in ipairs(flanscsprtable) do
			spr:setLayer(BATTLE_LAYERS['bullets']+1)
			spr:setOrigin(0.5,0.5)
			spr:setScale(4,4)
			self.timer:tween(0.3,spr,{y=spr.y+300,alpha=1},nil,function()
				self.timer:tween(1.2,spr,{y=spr.y+40},nil,function()
					self.timer:tween(0.5,spr,{y=spr.y+110,alpha=0},nil,function()
						spr:remove()
					end)
				end)
			end)
		end



		textpartyhp=Game.battle:addChild(Text(
		'[font:smallnumbers][color:#00FFFF]'..Game.party[1].health..'/'..Game.party[1]:getStat('health')..
		'  [color:#CC2929]'..Game.party[2].health..'/'..Game.party[2]:getStat('health')..
		'  [color:#FFFF00]'..Game.party[3].health..'/'..Game.party[3]:getStat('health')))
		textpartyhp.alpha=0
		textpartyhp:setLayer(BATTLE_LAYERS['above_bullets'])
		self.timer:tween(0.3,textpartyhp,{alpha=1})

		self.sctime=30.00
		textsctime=Game.battle:addChild(Text('30.00',320,30,126,66))
		textsctime:setOrigin(0.25,0.25)
		textsctime.alpha=0
		textsctime:setLayer(BATTLE_LAYERS['above_bullets'])
		self.timer:tween(0.3,textsctime,{alpha=1})
		self.timer:every(1,function()
			if self.sctime<=0 then
				textsctime:setScale(1.6,1.6)
				Assets.playSound('sctime1',0.4)
				Assets.playSound('sctime2',0.85)
				self.timer:tween(0.4,textsctime,{scale_x=1,scale_y=1},'out-circ')
				return false
			elseif self.sctime<=5 then
				textsctime:setColor(1,80/255,80/255)
				textsctime:setScale(1.6,1.6)
				Assets.playSound('sctime1',0.4)
				Assets.playSound('sctime2',0.4+0.4/self.sctime)
			elseif self.sctime<=15 then
				textsctime:setColor(1,144/255,144/255)
				textsctime:setScale(1.3,1.3)
				Assets.playSound('sctime1',0.7)
			else
				textsctime:setScale(1.2,1.2)
				Assets.playSound('sctime1',0.5)
			end
			self.timer:tween(0.4,textsctime,{scale_x=1,scale_y=1},'out-circ')
		end)

		self.timer:every(1 / 30,function()--看了wiki说是频繁调用会卡。试过放在update里会直接显示不出。于是放在这了。
			if textpartyhp then
				textpartyhp:setText(kogasahp..seijahp..rinhp)
				textpartyhp.x,textpartyhp.y=Game.battle.soul.x-100,Game.battle.soul.y-25
			end
			if textsctime then
				textsctime:setText(string.format('%.2f',self.sctime))
			end
		end)
		self.timer:after(1.5,function()
			sniperwait=1.8
			self.timer:script(function(wait)
				while self.sctime > 0 do
					local randomflan=MathUtils.randomInt(1,4)
					local randombullet=MathUtils.randomInt(1,4)
					local randomcolor=MathUtils.randomInt(1,4)
					local randomtarget=MathUtils.randomInt(2,4)
					local bullet=self:spawnBullet('flandre/'..bullettable[randombullet],flansprtable[randomflan].x,flansprtable[randomflan].y,doubletype[randomcolor])
					bullet.layer=BATTLE_LAYERS['below_bullets']
					bullet.scale_x,bullet.scale_y=0.5,0.5
					bullet.alpha=0
					if bullettable[randombullet]~='heart' then
						bullet.rotation=MathUtils.angle(bullet.x,bullet.y,Game.battle.soul.souls[doubletype[randomtarget]].x,Game.battle.soul.souls[doubletype[randomtarget]].y)
						bullet.physics.match_rotation=true
					else
						bullet.physics.direction=MathUtils.angle(bullet.x,bullet.y,Game.battle.soul.souls[doubletype[randomtarget]].x,Game.battle.soul.souls[doubletype[randomtarget]].y)
					end
					if bullettable[randombullet]=='biground' or bullettable[randombullet]=='heart' then
						self.timer:tween(0.5,bullet,{scale_x=2,scale_y=2,alpha=1},nil,function()
							bullet.physics.speed=4
							Assets.playSound('dm_tan1',0.1)
						end)
					else
						self.timer:tween(0.5,bullet,{scale_x=1,scale_y=1,alpha=1},nil,function()
							bullet.physics.speed=4
							Assets.playSound('dm_tan1',0.1)
						end)
					end
					wait(sniperwait)
				end
			end)
			self.timer:every(1.2,function()
				if self.sctime <= 20 then
					Assets.playSound('scbreak',0.3)
					for _,bullet in ipairs(self.bullets) do
						bullet:resetPhysics()
						bullet.collidable=false
						self.timer:tween(0.3,bullet,{alpha=0,scale_x=6,scale_y=6},nil,function()bullet:remove()end)
					end
					return false
				end
				Assets.playSound('dm_tan1',0.15)
				local randompos=MathUtils.randomInt(1,5)
				local randomangle=math.rad(MathUtils.random(0,360))
				for i=1, 18 do
					local bullet
					if randompos==1 then
						bullet=self:spawnBullet("flandre/wobblebullet",100,70)
					elseif randompos==2 then
						bullet=self:spawnBullet("flandre/wobblebullet",240,70)
					elseif randompos==3 then
						bullet=self:spawnBullet("flandre/wobblebullet",380,70)
					elseif randompos==4 then
						bullet=self:spawnBullet("flandre/wobblebullet",540,70)
					end
					bullet.physics.direction=math.rad(i * 20)+randomangle
					bullet.physics.speed=3
				end
			end)
		end)

		self.timer:after(10,function()
			sniperwait=1.5
			self.timer:every(0.9,function()
				if self.sctime <= 10 then
					Assets.playSound('scbreak',0.3)
					for _,bullet in ipairs(self.bullets) do
						bullet:resetPhysics()
						bullet.collidable=false
						self.timer:tween(0.3,bullet,{alpha=0,scale_x=6,scale_y=6},nil,function()bullet:remove()end)
					end
					return false
				end
				Assets.playSound('dm_tan1',0.15)
				local randompos=MathUtils.randomInt(1,5)
				local randomangle=math.rad(MathUtils.random(0,360))
				for i=1,20 do
					local bullet
					if randompos==1 then
						bullet=self:spawnBullet("flandre/wobblebullet",100,70)
					elseif randompos==2 then
						bullet=self:spawnBullet("flandre/wobblebullet",240,70)
					elseif randompos==3 then
						bullet=self:spawnBullet("flandre/wobblebullet",380,70)
					elseif randompos==4 then
						bullet=self:spawnBullet("flandre/wobblebullet",540,70)
					end
					bullet.physics.direction=math.rad(i*18)+randomangle
					bullet.physics.speed=4
				end
			end)
		end)
		self.timer:after(20,function()
			sniperwait=1
			self.timer:every(0.65,function()
				if self.sctime <= 0 then
					Assets.playSound('scbreak',0.3)
					for _,bullet in ipairs(self.bullets) do
						bullet:resetPhysics()
						bullet.collidable=false
						self.timer:tween(0.3,bullet,{alpha=0,scale_x=6,scale_y=6},nil,function()bullet:remove()end)
					end
					self.spelltext:fadeOutAndRemove(0.6)
					return false
				end
				Assets.playSound('dm_tan1',0.15)
				local randompos=MathUtils.randomInt(1,5)
				local randomangle=math.rad(MathUtils.random(0,360))
				for i=1,15 do
					local bullet
					if randompos==1 then
						bullet=self:spawnBullet("flandre/wobblebullet",100,70)
					elseif randompos==2 then
						bullet=self:spawnBullet("flandre/wobblebullet",240,70)
					elseif randompos==3 then
						bullet=self:spawnBullet("flandre/wobblebullet",380,70)
					elseif randompos==4 then
						bullet=self:spawnBullet("flandre/wobblebullet",540,70)
					end
					bullet.physics.direction=math.rad(i*24)+randomangle
					bullet.physics.speed=5
				end
			end)
		end)
	end)
	self.timer:after(31.5,function()self.timer:tween(0.5,textsctime,{alpha=0.1},nil,function()textsctime:remove()end)end)
	self.time=33
	self.current_time=0
end

function Wave10:update()
	self.current_time=self.current_time+DTMULT/30
	if self.sctime then
		if self.sctime>0 then
			self.sctime=self.sctime-DTMULT/30
		else
			self.sctime=0
		end
	end
	if Game.party[1].health>0 then
		kogasahp='[font:smallnumbers][color:#00FFFF]'..Game.party[1].health..'/'..Game.party[1]:getStat('health')
	else
		kogasahp='[font:smallnumbers][color:#FF0000]'..Game.party[1].health..'/'..Game.party[1]:getStat('health')
	end
	if Game.party[2].health>0 then
		seijahp='  [color:#CC2929]'..Game.party[2].health..'/'..Game.party[2]:getStat('health')
	else
		seijahp='  [color:#FF0000]'..Game.party[2].health..'/'..Game.party[2]:getStat('health')
	end
	if Game.party[3].health>0 then
		rinhp='  [color:#FFFF00]'..Game.party[3].health..'/'..Game.party[3]:getStat('health')
	else
		rinhp='  [color:#FF0000]'..Game.party[3].health..'/'..Game.party[3]:getStat('health')
	end
	for _,bullet in ipairs(self.bullets) do

	end
	super.update(self)
end

function Wave10:onEnd()
	textpartyhp:remove()
	for _,spr in ipairs(flansprtable) do
		spr:remove()
	end
end

return Wave10