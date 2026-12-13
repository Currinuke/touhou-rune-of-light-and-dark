local Lib = {}

function Lib:init()
	MUSIC_VOLUMES["battle"] = 0.7

	MUSIC_LOOPINGS = MUSIC_LOOPINGS or {}
	MUSIC_LOOPINGS["battle"] = MUSIC_LOOPINGS["battle"] or {begin = 0.8, loopend = 127.8}

	-- Music = libRequire("throld-data", "scripts.world.scripts.hooks.Music")
	-- Kristal.Console:push("old: " .. tostring(Music.update))
	MUSIC_LOOPINGS["battle"] = {begin = 0.88, loopend = 127.94}
	HookSystem.hook(Music, "update", function(orig)
		orig()

		for _, handler in ipairs(Music.getAll()) do
        	if handler.looping then
				if MUSIC_LOOPINGS[handler.current] then
					local loop_table = MUSIC_LOOPINGS[handler.current]
					local time = handler:tell()
				    -- Kristal.Console:push(time)
					if time >= loop_table.begin then
						handler.looping_started = true
					elseif handler.looping_started then
						handler:seek(loop_table.begin)
					end

					if time >= loop_table.loopend then
						handler:seek(loop_table.begin)
						if handler.looping_callback then
							handler:looping_callback(handler)
						end
					end
				end
			end
    	end
	end)
	--Kristal.Console:push("new: " .. tostring(Music.update))
end

return Lib