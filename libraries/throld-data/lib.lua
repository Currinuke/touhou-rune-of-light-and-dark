local Lib = {}

function Lib:init()
	MUSIC_VOLUMES["battle"] = 0.7

	MUSIC_LOOPINGS = MUSIC_LOOPINGS or {}
	MUSIC_LOOPINGS["battle"] = {begin = 0.88, loopend = 127.94}

	HookSystem.hook(Music, "update", function(orig, ...)
		orig(...)

		for _, handler in ipairs(Music.getAll()) do
        	if handler.looping then
				if MUSIC_LOOPINGS[handler.current] then
					local loop_table = MUSIC_LOOPINGS[handler.current]
					local time = handler:tell()

					if loop_table.begin and time >= loop_table.begin then
						handler.looping_started = true
					elseif handler.looping_started then
						handler:seek(loop_table.begin)
					end

					if loop_table.loopend and time >= loop_table.loopend then
						handler:seek(loop_table.begin)
						if handler.looping_callback then
							handler:looping_callback(handler)
						end
					end
				end
			end
    	end
	end)
end

return Lib