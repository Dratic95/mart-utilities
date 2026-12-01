# mart_tp:cmd/rtp - /trigger rtp

scoreboard players set @s rtp 0
scoreboard players enable @s rtp
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:rtp/start
