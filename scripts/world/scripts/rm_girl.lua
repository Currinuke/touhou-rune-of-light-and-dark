return function(event, player, facing)
    if (not Game:getFlag("ch1_found_girl", false)) and MathUtils.random() <= 0.02 then
        Game.world:mapTransition("rm_girl", "entry", "up")
    else
        Game.world:mapTransition("rm_manor_basement", "entry", "down")
    end
end