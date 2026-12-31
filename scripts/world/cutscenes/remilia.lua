return {
	encounter = function(cutscene, event)
		if Game:getFlag("encounter#remilia:done", false) then
			return
		end

		local kogasa = Game.world.player
		local seija = cutscene:getCharacter("seija")
		local rin = cutscene:getCharacter("rin")
		local koakuma = cutscene:getCharacter("koakuma")
		local remilia = cutscene:getCharacter("remilia")

		if not (kogasa and seija and koakuma and remilia and rin) then
			return
		end

		cutscene:look(kogasa, "right")
		cutscene:look(seija, "right")
		cutscene:look(rin, "right")

		cutscene:setSpeaker(remilia)
		cutscene:text("{world_rm_manor_topbattle_cutscene_1}", "smile", "rin")

		cutscene:setAnimation(koakuma, "poke")
		cutscene:detachCamera()
		cutscene:wait(cutscene:panTo("camera", 2))
		cutscene:wait(0.5)
		local cx, cy, data = cutscene:getMarker("camera")
		cutscene:detachFollowers()
		cutscene:walkTo(kogasa, cx - 360, cy - 20, 0.5, "right")
		cutscene:walkTo(seija, cx - 360, cy, 0.5, "right")
		cutscene:walkTo(rin, cx - 360, cy + 20, 0.5, "right")
		cutscene:wait(cutscene:walkTo(koakuma, koakuma.x + 240, koakuma.y, 2))

		local tx, ty = koakuma.x, koakuma.y

		local stepback = function()
			tx, ty = tx - 10, ty
			cutscene:walkTo(koakuma, tx, ty, 0.25)
		end

		local stepforward = function()
			tx, ty = tx + 15, ty
			cutscene:walkTo(koakuma, tx, ty, 0.25)
		end

		-- 这一段是为了控制“是否跳过入场前对话”
		-- 改善了判定代码，虽然原理不变
		local skipping = Game:skipCutscene()

		if not skipping then

			cutscene:text("{world_rm_manor_topbattle_cutscene_2}", "afraid", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_3}", {functions = {stepback = stepback}})
			cutscene:text("{world_rm_manor_topbattle_cutscene_4}", "afraid_talk", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_5}", "afraid_talk", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_6}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_7}", "upset", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_8}", {functions = {turn = function()
				cutscene:look(remilia, "left")
			end, stepback = stepback}})

			cutscene:text("{world_rm_manor_topbattle_cutscene_9}", {functions = {stepback = stepback}})
			cutscene:text("{world_rm_manor_topbattle_cutscene_10}", "afraid_talk", "koakuma", {functions = {stepback = stepback, stepforward = stepforward}})
			cutscene:text("{world_rm_manor_topbattle_cutscene_11}", {functions = {stepback = stepback}})

			local bats = {}
			for i = 0, 7 do
				local sin, cos = math.sin(math.pi * i / 4), math.cos(math.pi * i / 4)
				local x, y = koakuma.x - 20, koakuma.y - 20
				local bat = RemiliaBat(x + 320 * sin, y + 320 * cos, x + 80 * sin, y + 80 * cos, 0.6)
				Game.world:addChild(bat)
				table.insert(bats, bat)
			end

			Game.world.music:play("gallery")
			cutscene:setAnimation(koakuma, "scared")
			cutscene:text("{world_rm_manor_topbattle_cutscene_12}", "afraid_talk", "koakuma")

			cutscene:walkTo(kogasa, cx - 180, cy - 80, 1.5, "right")
			cutscene:walkTo(seija, cx - 200, cy - 20, 1.5, "right")
			cutscene:walkTo(rin, cx - 220, cy + 40, 1.5, "right")
			cutscene:wait(1.5)

			cutscene:text("{world_rm_manor_topbattle_cutscene_13}", "bangs/smile", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_14}", "bangs/smile", "seija")

			cutscene:wait(1)

			cutscene:text("{world_rm_manor_topbattle_cutscene_15}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_16}", {functions = {hurt = function()
				cutscene:setSprite(rin, "battle/hurt")
				cutscene:shakeCharacter(rin, 4, 0, 2)
			end}})

			cutscene:text("{world_rm_manor_topbattle_cutscene_17}", "surprise", "rin")
			rin:resetSprite()
			cutscene:look(rin, "right")
			cutscene:text("{world_rm_manor_topbattle_cutscene_18}", "angry", "rin")
			cutscene:text("{world_rm_manor_topbattle_cutscene_19}")

			cutscene:wait(0.5)
			Assets.playSound("weaponpull_fast", 0.8)
			cutscene:setSprite(seija, "battle/attackready")
			cutscene:text("{world_rm_manor_topbattle_cutscene_20}", "bangs/smile", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_21}", "bangs/smile", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_22}", "bangs/smile_mad", "seija")

			local bomb = Game.world:addChild(Sprite("effects/seijabomb/bomb", 765, 175))
			bomb:setOrigin(0.5, 0.5)
			bomb:setScale(1, 1)
			bomb:play(1/25, true)
			bomb:setLayer(0.3)
			Game.stage.timer:tween(0.2, bomb, {x = 785, y = 135})
			cutscene:wait(0.2)
			cutscene:playSound("laz_c", nil, 0.9)
			Game.stage.timer:tween(0.1, bomb, {x = 950,y = 200}, nil, function()
				bomb.physics.speed_x = 12
				Game.stage.timer:tween(0.6, bomb.physics, {speed_x = 0})
				Game.stage.timer:tween(0.15, bomb, {y = 170}, nil, function()
					Game.stage.timer:tween(0.15, bomb, {y = 200}, nil, function()
						Game.stage.timer:tween(0.15, bomb, {y = 190}, nil, function()
							Game.stage.timer:tween(0.15, bomb, {y = 220})
						end)
					end)
				end)
			end)
			cutscene:wait(cutscene:setAnimation(seija, "battle/attack"))

			for i = -1, 1 do
				for j = -1, 1 do
					local x, y = remilia.x - 40, remilia.y - 40
					local ox, oy = i, j
					if i == 0 and j == 0 then
						ox = 1
					end
					local bat = RemiliaBat(x + 640 * ox, y + 640 * oy, x + 30 * i, y + 40 * j + i * 20, 0.8)
					Game.world:addChild(bat)
					table.insert(bats, bat)
				end
			end

			cutscene:wait(1.5)
			Assets.playSound('thbomb',0.5)
			local bombexplode = Game.world:addChild(SeijaBombExplode(bomb.x, bomb.y))
			bombexplode:setOrigin(0.5, 0.5)
			bombexplode:setScale(2.5, 2.5)
			HookSystem.override(bombexplode, "update", function(orig)
				orig()
				for _, bat in pairs(bats) do
					if bat:collidesWith(bombexplode) then
						bat:remove()
					end
				end
			end)
			bombexplode:play(1/20, false, function()
				bombexplode:remove()
				for _, bat in pairs(bats) do
					bat:remove()
				end
			end)
			bombexplode:setLayer(1)
			bomb:remove()
			cutscene:wait(1)
			Assets.playSound("defeatrun")
			cutscene:wait(0.5)
			cutscene:wait(cutscene:walkTo(koakuma, -100, koakuma.y, 0.6))

			seija:resetSprite()
			cutscene:wait(0.5)
			cutscene:look(remilia, "down")
			cutscene:wait(1)
			cutscene:look(remilia, "left")
			cutscene:wait(0.5)

			cutscene:text("{world_rm_manor_topbattle_cutscene_23}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_24}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_25}")

			Game.world.music:play("none")
			cutscene:setAnimation(remilia, "battle/intro")
			Game.stage.timer:after(21 / 15, function()
				Game.world:addChild(RemiliaBolt(remilia.x - 60, remilia.y))
				Game.world:addChild(RemiliaBolt(remilia.x + 60, remilia.y))
				cutscene:playSound("bolt")
			end)

			cutscene:wait(21 / 15)
			cutscene:wait(25 / 30)
			cutscene:text("{world_rm_manor_topbattle_cutscene_26}", "bangs/laugh")
		else

			stepback = HookSystem.override(stepback, function(orig) orig() cutscene:wait(0.5) end)
			stepforward = HookSystem.override(stepforward, function(orig) orig() cutscene:wait(1) end)

			cutscene:wait(1)
			stepback()
			cutscene:look(remilia, "left")
			cutscene:wait(4 / 30)
			stepback()

			stepback()
			stepback()
			stepforward()
			stepforward()
			stepforward()
			stepback()

			local bats = {}
			for i = 0, 7 do
				local sin, cos = math.sin(math.pi * i / 4), math.cos(math.pi * i / 4)
				local x, y = koakuma.x - 20, koakuma.y - 20
				local bat = RemiliaBat(x + 320 * sin, y + 320 * cos, x + 80 * sin, y + 80 * cos, 0.6)
				Game.world:addChild(bat)
				table.insert(bats, bat)
			end

			Game.world.music:play("gallery")
			cutscene:setAnimation(koakuma, "scared")

			cutscene:walkTo(kogasa, cx - 180, cy - 80, 1.5, "right")
			cutscene:walkTo(seija, cx - 200, cy - 20, 1.5, "right")
			cutscene:walkTo(rin, cx - 220, cy + 40, 1.5, "right")
			cutscene:wait(1.5)

			cutscene:wait(1)

			cutscene:setSprite(rin, "battle/hurt")
			cutscene:shakeCharacter(rin, 4, 0, 2)
			cutscene:wait(1)

			rin:resetSprite()
			cutscene:look(rin, "right")

			cutscene:wait(0.5)
			Assets.playSound("weaponpull_fast", 0.8)
			cutscene:setSprite(seija, "battle/attackready")
			cutscene:wait(1)
			cutscene:playSound("laz_c", nil, 0.9)
			cutscene:wait(cutscene:setAnimation(seija, "battle/attack"))
			local sjbomb=Game.world:addChild(Sprite('effects/seijabomb/bomb',seija.x,seija.y))
			sjbomb:setOrigin(0.5, 0.5)
			sjbomb:setScale(1, 1)
			sjbomb:play(1/25, true)
			sjbomb:setLayer(0.4)
			Game.stage.timer:tween(0.3,sjbomb,{y=sjbomb.x+20})

			for i = -1, 1 do
				for j = -1, 1 do
					local x, y = remilia.x - 60, remilia.y - 20
					local ox, oy = i, j
					if i == 0 and j == 0 then
						ox = 1
					end
					local bat = RemiliaBat(x + 640 * ox, y + 640 * oy, x + 30 * i, y + 40 * j + i * 20, 0.8)
					Game.world:addChild(bat)
					table.insert(bats, bat)
				end
			end

			cutscene:wait(2.4)
			Assets.playSound("defeatrun")
			sjbomb:remove()
			cutscene:wait(cutscene:walkTo(koakuma, -100, koakuma.y, 1))

			for _, bat in pairs(bats) do
				bat:remove()
			end

			seija:resetSprite()
			cutscene:wait(0.5)
			cutscene:look(remilia, "down")
			cutscene:wait(1)
			cutscene:look(remilia, "left")
			cutscene:wait(0.5)

			Game.world.music:play("none")
			cutscene:setAnimation(remilia, "battle/intro")
			Game.stage.timer:after(21 / 15, function()
				Game.world:addChild(RemiliaBolt(remilia.x - 60, remilia.y))
				Game.world:addChild(RemiliaBolt(remilia.x + 60, remilia.y))
				cutscene:playSound("bolt")
			end)

			cutscene:wait(21 / 15)
			cutscene:wait(25 / 30)
		end
		remilia.sprite.visible = false
		cutscene:startEncounter("remilia", false, remilia)

		if Game:getFlag('encounter#remilia:pacifist',true) then
			cutscene:text("{world_rm_manor_topbattle_cutscene_27}", "bangs/shout", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_28}", "smile", "rin")
			cutscene:setAnimation(remilia,'battle/idle_handup')
			Assets.playSound('dm_tan1',0.2)
			local brbullet=Game.world:addChild(Sprite('bullets/remilia/biground',remilia.x,remilia.y))
			brbullet:setLayer(WORLD_LAYERS['below_ui'])
			brbullet:setOrigin(0.5,0.5)
			brbullet:setScale(2,2)
			Game.stage.timer:tween(0.5,brbullet,{x=rin.x+math.cos(MathUtils.angle(brbullet.x,brbullet.y,rin.x,rin.y))*500,y=rin.y+math.sin(MathUtils.angle(brbullet.x,brbullet.y,rin.x,rin.y))*500},nil,function()brbullet:remove()end)
			Game.stage.timer:after(0.1,function()
				cutscene:setAnimation(seija,'shock_d')
				Game.stage.timer:tween(0.2,seija,{y=seija.y-20})
			end)
			Game.stage.timer:after(0.2,function()
				Assets.playSound("hurt")
				Assets.playSound("playermiss", 0.3)
				cutscene:setAnimation(rin,'fell')
				Game.stage.timer:tween(1.5,rin,{x=rin.x-20,y=rin.y+50},'out-circ')
			end)
			cutscene:wait(0.4)
			cutscene:look(kogasa,'down')
			Game.world.music:play("gallery")
			cutscene:text("{world_rm_manor_topbattle_cutscene_29}", "bangs/laugh", "remilia")
			cutscene:setAnimation(remilia,'battle/idle')
			cutscene:text("{world_rm_manor_topbattle_cutscene_30}", "sad", "kogasa")
			cutscene:resetSprite(seija)
			cutscene:walkTo(seija, seija.x + 30, seija.y, 0.15, "right")
			cutscene:text("{world_rm_manor_topbattle_cutscene_31}", "bangs/smile_mad_b", "seija")
			cutscene:setAnimation(kogasa,'battle/defend_ready')
			Game.stage.timer:after(0.1,function()
				cutscene:setAnimation(remilia,'battle/idle_handup')
				local brbullet=Game.world:addChild(Sprite('bullets/remilia/biground',remilia.x,remilia.y))
				brbullet:setLayer(WORLD_LAYERS['below_ui'])
				brbullet:setOrigin(0.5,0.5)
				brbullet:setScale(2,2)
				Assets.playSound('dm_tan1',0.2)
				Game.stage.timer:tween(0.2,brbullet,{x=seija.x+120,y=seija.y-40},nil,function()
					Game.stage.timer:tween(0.7,brbullet,{x=2000,y=-200},nil,function()brbullet:remove()end)
					Assets.playSound("bell")
				end)
				Assets.playSound("weaponpull_fast",0.8)
				Game.stage.timer:tween(0.1,kogasa,{x=seija.x+50,y=seija.y},nil,function()
					cutscene:setSprite(kogasa,'battle/defend_6')
				end)
			end)
			cutscene:wait(0.4)
			cutscene:text("{world_rm_manor_topbattle_cutscene_32}", "bangs/laugh", "remilia")
			cutscene:setAnimation(remilia,'battle/idle')
			cutscene:text("{world_rm_manor_topbattle_cutscene_33}", "bangs/mad_b", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_34}", "bangs/neutral", "kogasa")
			Assets.playSound('bolt',0.7)
			Assets.playSound('hurt')
			local bolt=Game.world:addChild(Sprite('bullets/remilia/cutscene_bolt',seija.x+25,seija.y-5))
			bolt:setOrigin(0.5,1)
			bolt:setScale(0.25,0.25)
			bolt:setLayer(0.7)
			bolt:play(1/15,true)
			Game.stage.timer:tween(0.6,bolt,{alpha=0.1},nil,function()bolt:remove()end)
			local rect=Rectangle(0,0, SCREEN_WIDTH+1000, SCREEN_HEIGHT+500)
			rect:setColor(1,1,1,0.5)
			Game.world:addChild(rect)
			rect:setLayer(WORLD_LAYERS["below_ui"])
			Game.stage.timer:tween(0.2,rect,{alpha=0})
			cutscene:setAnimation(kogasa,'battle/defeat')
			cutscene:setAnimation(seija,'battle/defeat')
			Game.stage.timer:tween(0.5,kogasa,{x=kogasa.x+25,y=220},'out-circ')
			Game.stage.timer:tween(0.5,seija,{x=seija.x-60,y=seija.y-35},'out-circ')
			cutscene:wait(0.2)
			cutscene:text("{world_rm_manor_topbattle_cutscene_35}", "bangs/shout", "remilia")
			cutscene:wait(0.5)
			Assets.playSound('wing')
			cutscene:setAnimation(kogasa,'battle/attack')
			cutscene:setSprite(kogasa,'battle/attack_6')
			cutscene:wait(0.3)
			cutscene:setAnimation(remilia,'battle/attack')
			cutscene:wait(0.2)
			Assets.playSound('wing')
			cutscene:setAnimation(kogasa,'battle/defend_ready')
			cutscene:setSprite(kogasa,'battle/defend_6')
			cutscene:wait(0.33)
			Assets.playSound('arrow')
			local spear=Game.world:addChild(Sprite('bullets/remilia/spear',remilia.x,remilia.y-45))
			spear:setOrigin(0.5,0.5)
			spear:setScale(0.5,0.5)
			spear:setLayer(0.7)
			spear.rotation=math.rad(190)
			Game.stage.timer:tween(0.2,spear,{x=kogasa.x+25,y=kogasa.y-30,rotation=math.rad(165)},nil,function()
				spear:remove()
				cutscene:panTo("camera2",1,'out-circ')
				Game.stage.timer:tween(1,kogasa,{x=200},'out-circ',function()
					cutscene:shakeCharacter(kogasa,0.5,0,0,1/10)
				end)
			end)
			cutscene:wait(0.2)
			cutscene:setAnimation(kogasa,'pierced')
			Assets.playSound('hurt')
			Assets.playSound('damage')
			cutscene:wait(0.5)
			remilia.x=750
			cutscene:resetSprite(remilia)
			local rmwalkwait1=cutscene:walkTo(remilia,370,remilia.y,2,'left')
			cutscene:text("{world_rm_manor_topbattle_cutscene_36}", "bangs/neutral", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_37}", "bangs/laugh", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_38}", "bangs/laugh", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_39}", "bangs/blood", "kogasa")
			cutscene:text("{world_rm_manor_topbattle_cutscene_40}", "bangs/neutral", "remilia")
			cutscene:wait(rmwalkwait1)
			local rmwalkwait2=cutscene:walkTo(remilia,280,remilia.y,1,'left')
			cutscene:text("{world_rm_manor_topbattle_cutscene_41}", "bangs/neutral", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_42}", "bangs/laugh", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_43}", "bangs/laugh", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_44}", "bangs/laugh", "remilia")
			cutscene:wait(rmwalkwait2)
			cutscene:text("{world_rm_manor_topbattle_cutscene_45}", "bangs/laugh", "remilia",{functions={fct=function()
				Assets.playSound('noise')
				cutscene:shakeCharacter(kogasa,0,0,0,0)
				cutscene:setAnimation(remilia,'walk/lefthand')
				cutscene:setSprite(remilia,'walk/lefthand')
				remilia.layer=1
			end}})
			remilia.layer=0.4
			Assets.playSound('hurt')
			Assets.playSound('spearappear')
			Assets.playSound('playermiss',0.3)
			cutscene:setAnimation(remilia,'battle/back')
			cutscene:setAnimation(kogasa,'battle/defeat')
			Game.stage.timer:after(16 / 15, function()
				Assets.playSound('locker')
				Assets.playSound('locker')
			end)


			cutscene:wait(2)
			cutscene:text("{world_rm_manor_topbattle_cutscene_46}", "bangs/smile", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_47}", "bangs/laugh", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_48}", "bangs/laugh", "remilia")
			cutscene:resetSprite(remilia)
			cutscene:shakeCharacter(remilia,2,0,0.5,1/15)
			Assets.playSound('damage')
			local sjatk=Game.world:addChild(Sprite('effects/attack/mash',remilia.x+20,remilia.y-30))
			sjatk:play(1/15,false,function()sjatk:remove()end)
			sjatk:setOrigin(0.5,0.5)
			sjatk:setScale(1,1)
			sjatk:setLayer(0.7)
			Game.world.music:play("none")
			cutscene:wait(2)
			rin.x,rin.y=1000,250
			cutscene:resetSprite(rin)
			seija:setSprite('battle/hurt')
			seija.x,seija.y=730,250
			cutscene:wait(cutscene:panTo("camera3",1.5))
			cutscene:wait(1)
			Game.world.music:play("wind_highplace")
			cutscene:text("{world_rm_manor_topbattle_cutscene_49}", "mad", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_50}", "mad", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_51}", "bangs/laugh", "remilia")
			cutscene:look(remilia,'right')
			cutscene:text("{world_rm_manor_topbattle_cutscene_52}", "bangs/laugh", "remilia")
			cutscene:wait(cutscene:walkTo(remilia,370,remilia.y,1.5,'right'))
			cutscene:text("{world_rm_manor_topbattle_cutscene_53}", "bangs/laugh", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_54}", "neutral", "seija")
			cutscene:wait(cutscene:walkTo(remilia,470,remilia.y,1.5,'right'))
			cutscene:text("{world_rm_manor_topbattle_cutscene_55}", "bangs/smile", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_56}", "neutral", "seija")
			Game.world.music:play("none")
			cutscene:resetSprite(seija)
			cutscene:look(seija,'left')
			cutscene:setAnimation(remilia,'wet')
			Assets.playSound('laser',0.3)
			local water=Game.world:addChild(Sprite('effects/water/water',remilia.x-5,remilia.y-30))
			water:play(1/10,true)
			water:setOrigin(1,0.5)
			water:setScale(10,1)
			water:setLayer(0.7)
			cutscene:wait(1.5)
			local function createParticle(x, y)
				local sprite = Sprite("effects/icespell/snowflake", x, y)
				sprite:setOrigin(0.5, 0.5)
				sprite:setScale(1.5)
				sprite.layer = WORLD_LAYERS["below_ui"]
				Game.world:addChild(sprite)
				return sprite
			end

			local particles = {}
			Game.stage.timer:script(function(wait)
				wait(1/30)
				Game.stage.timer:tween(0.3,water,{scale_y=0},nil,function()water:remove()end)
				Assets.playSound("icespell")
				particles[1] = createParticle(remilia.x-25+5, remilia.y-20-40)
				wait(3/30)
				particles[2] = createParticle(remilia.x+25+5, remilia.y-20-40)
				wait(3/30)
				particles[3] = createParticle(remilia.x+5, remilia.y+20-40)
				wait(3/30)
				Game.world:addChild(IceSpellBurst(remilia.x+5, remilia.y-40))
				for _,particle in ipairs(particles) do
					for i = 0, 5 do
						local effect = IceSpellEffect(particle.x, particle.y)
						effect:setScale(0.75)
						effect.physics.direction = math.rad(60 * i)
						effect.physics.speed = 8
						effect.physics.friction = 0.2
						effect.layer = WORLD_LAYERS["below_ui"] - 1
						Game.world:addChild(effect)
					end
				end
				wait(1/30)
				for _,particle in ipairs(particles) do
					particle:remove()
				end
				wait(4/30)
				cutscene:setAnimation(remilia,'freezed')
			end)
			cutscene:wait(2)
			Game.world.music:play("lancer")
			cutscene:resetSprite(koakuma)
			koakuma.x=100
			koakuma.y=180
			cutscene:walkTo(koakuma,350,180,0.8)
			local youseitable={}
			for col=1,7 do
				for row=1,4 do
					if row%2==0 then
						youseitype='blue'
					else
						youseitype='red'
					end
					table.insert(youseitable,Game.world:addChild(Sprite('enemies/yousei_'..youseitype..'/idle',-col*47-row*10+100,130+row*30)))
					for _,yousei in ipairs(youseitable) do
						yousei.layer=0.5+row*0.1
					end
				end
			end
			for i=1,4 do
				local midyousei=Game.world:addChild(Sprite('enemies/yousei_middle/idle',-i*90+100,260))
				midyousei.layer=1
				table.insert(youseitable,midyousei)
			end
			for _,yousei in ipairs(youseitable) do
				yousei:setScale(2,2)
				yousei:play(1/5)
				Game.stage.timer:tween(0.8,yousei,{x=yousei.x+400})
			end
			local cirno=Game.world:addChild(Sprite('enemies/cirno/carr',30,120))
			cirno:setScale(2,2)
			cirno.layer=0.4
			Game.stage.timer:tween(0.8,cirno,{x=390},nil,function()
				Game.stage.timer:tween(0.5,remilia,{x=630},'out-circ')
			end)
			Game.stage.timer:after(0.08,function()
				Game.stage.timer:tween(0.72,kogasa,{x=525})
				Game.stage.timer:after(0.42,function()
					Game.stage.timer:tween(0.3,remilia,{x=600})
				end)
			end)
			cutscene:wait(2)
			cutscene:text("{world_rm_manor_topbattle_cutscene_57}", "bangs/shout", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_58}", "neutral", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_59}", "explain", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_60}", "excited", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_61}", "smile_left", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_62}", "afraid", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_63}", "bangs/shout", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_64}", "bangs/shout", "remilia")
			Assets.playSound("noise")
			Game.world.music:pause()
			rect:setColor(0, 0, 0, 1)
			cutscene:wait(0.3)
			local sakuya=Game.world:addChild(Sprite('enemies/sakuya/idle',550,90))
			sakuya:setScale(2,2)
			sakuya.layer=0.4
			Assets.playSound("noise")
			Game.world.music:resume()
			rect.alpha=0
			cutscene:wait(1)
			cutscene:text("{world_rm_manor_topbattle_cutscene_65}", "bangs/shout", "remilia")

			cutscene:setSpeaker()
			cutscene:text("{world_rm_manor_topbattle_cutscene_66}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_67}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_68}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_69}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_70}")

			cutscene:text("{world_rm_manor_topbattle_cutscene_71}", "smile_right", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_72}", "smile_left", "koakuma")
			cutscene:text("{world_rm_manor_topbattle_cutscene_73}", "bangs/shout", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_74}", "bangs/shout", "remilia")
			cutscene:text("{world_rm_manor_topbattle_cutscene_75}")
			cutscene:text("{world_rm_manor_topbattle_cutscene_76}")
			Game.stage.timer:after(0.5,function()
				Game.stage.timer:tween(0.5,cirno,{x=480})
				Game.stage.timer:tween(0.5,kogasa,{y=180},nil,function()
					for _,yousei in ipairs(youseitable) do
						Game.stage.timer:tween(0.5,yousei,{x=yousei.x+200},'in-out-sine',function()
							Game.stage.timer:tween(1,yousei,{x=yousei.x-600},'in-sine',function()
								Game.stage.timer:after(0.3,function()
									yousei:remove()
								end)
							end)
						end)
					end
				end)
			end)
			Game.stage.timer:after(1.5,function()
				cirno:setSprite('enemies/cirno/carl')
				Game.stage.timer:tween(1,cirno,{x=cirno.x-600},'in-sine')
				Game.stage.timer:tween(1,koakuma,{x=koakuma.x-600},'in-sine')
				Game.stage.timer:tween(1,remilia,{x=remilia.x-600},'in-sine')
				Game.stage.timer:after(1,function()
					Assets.playSound("noise")
					Game.world.music:play("none")
					rect.alpha=1
					Game.stage.timer:after(0.3,function()
						Assets.playSound("noise")
						sakuya:remove()
						cirno:remove()
						koakuma:remove()
						remilia:remove()
						rect:remove()
					end)
				end)
			end)
			cutscene:text("{world_rm_manor_topbattle_cutscene_77}", "bangs/shout", "remilia",{auto=true})
			cutscene:wait(1)
			cutscene:text("{world_rm_manor_topbattle_cutscene_78}", "smile", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_79}", "smile", "kogasa")
			cutscene:text("{world_rm_manor_topbattle_cutscene_80}", "sad_b", "seija")
			cutscene:look(seija, "right")
			cutscene:text("{world_rm_manor_topbattle_cutscene_81}", "neutral", "seija", {functions = {look = function()
				cutscene:look(seija, "up")
			end}})
			cutscene:text("{world_rm_manor_topbattle_cutscene_82}", "scare", "kogasa")
			cutscene:text("{world_rm_manor_topbattle_cutscene_83}", "cry", "rin")
			cutscene:text("{world_rm_manor_topbattle_cutscene_84}", "sad_cry_b", "rin")
			cutscene:text("{world_rm_manor_topbattle_cutscene_85}", "bangs/neutral", "rin")
			cutscene:text("{world_rm_manor_topbattle_cutscene_86}", "neutral", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_87}", "smile", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_88}", "smile", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_89}", "smile_b_blush", "rin")
			cutscene:text("{world_rm_manor_topbattle_cutscene_90}", "down", "seija")
			cutscene:text("{world_rm_manor_topbattle_cutscene_91}", "smile", "seija")
		else

		end

		Game:setFlag('friendship', true)
		cutscene:alignFollowers()
		cutscene:attachFollowers()
		cutscene:attachCamera()
	end,

	koakuma=function(cutscene,event)
		cutscene:text("待定文本")
	end,

	cirno=function(cutscene,event)
		cutscene:text("待定文本")
	end,

	sakuya=function(cutscene,event)
		cutscene:text("待定文本")
	end,

	rin=function(cutscene,event)
		cutscene:text("待定文本")
	end,

	leave=function(cutscene,event)
		cutscene:text("待定文本")
	end,
}