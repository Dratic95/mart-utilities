# mart_tp:warmup/begin
# -----------------------------------------------------------------------------
# Starts a warmup for $act/$arg. An invisible marker ("anchor") is dropped at
# the player's feet; moving more than 0.6 blocks away from it, or taking
# damage, cancels the teleport. This avoids reading player NBT every tick.
# Context: as/at the travelling player.
# -----------------------------------------------------------------------------

function mart_tp:warmup/kill_anchor

scoreboard players operation @s mt.warm = #tp.warmup mt.cfg
scoreboard players operation @s mt.warm_act = $act mt.tmp
scoreboard players operation @s mt.warm_arg = $arg mt.tmp
scoreboard players set @s mt.hurt 0

summon marker ~ ~ ~ {Tags:["mt.anchor","mt.new"]}
scoreboard players operation @e[type=marker,tag=mt.new,distance=..0.1,limit=1] mt.id = @s mt.id
# Anchors expire on their own a little after the warmup, in case the player logs out.
scoreboard players operation @e[type=marker,tag=mt.new,distance=..0.1,limit=1] mt.warm = #tp.warmup mt.cfg
scoreboard players add @e[type=marker,tag=mt.new,distance=..0.1,limit=1] mt.warm 40
tag @e[type=marker,tag=mt.new,distance=..0.1] remove mt.new

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Teleporting in ","color":"gray"},{"score":{"name":"#tp.warmup_s","objective":"mt.cfg"},"color":"white"},{"text":"s. Don't move or take damage.","color":"gray"}]
