# mart_claim:panel/show
# -----------------------------------------------------------------------------
# What the selected chunk (mt.cl_sx, sz, sd) is, what you can do there, and
# its buttons. Context: as the player.
# -----------------------------------------------------------------------------

scoreboard players operation $dc mt.tmp = @s mt.cl_sd
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return 0
scoreboard players operation $qx mt.tmp = @s mt.cl_sx
scoreboard players operation $qz mt.tmp = @s mt.cl_sz
function mart_claim:lookup/rights

data modify storage mart:tmp pn set value {dn:"Overworld"}
execute if score $dc mt.tmp matches 2 run data modify storage mart:tmp pn.dn set value "Nether"
execute if score $dc mt.tmp matches 3 run data modify storage mart:tmp pn.dn set value "End"
execute store result storage mart:tmp pn.x int 1 run scoreboard players get $qx mt.tmp
execute store result storage mart:tmp pn.z int 1 run scoreboard players get $qz mt.tmp
execute store result storage mart:tmp pn.o int 1 run scoreboard players get $o mt.tmp
scoreboard players operation $b mt.tmp = $qx mt.tmp
scoreboard players operation $b mt.tmp *= #16 mt.const
execute store result storage mart:tmp pn.x1 int 1 run scoreboard players get $b mt.tmp
scoreboard players add $b mt.tmp 15
execute store result storage mart:tmp pn.x2 int 1 run scoreboard players get $b mt.tmp
scoreboard players operation $b mt.tmp = $qz mt.tmp
scoreboard players operation $b mt.tmp *= #16 mt.const
execute store result storage mart:tmp pn.z1 int 1 run scoreboard players get $b mt.tmp
scoreboard players add $b mt.tmp 15
execute store result storage mart:tmp pn.z2 int 1 run scoreboard players get $b mt.tmp
function mart_claim:panel/head with storage mart:tmp pn

# The land being edited: your own, or the one you are moderating.
scoreboard players operation $own mt.tmp = @s mt.id
execute if score @s mt.cl_as = @s mt.cl_as run scoreboard players operation $own mt.tmp = @s mt.cl_as

execute if score $o mt.tmp matches -1 run return run tellraw @s ["",{"text":"  Wilderness. ","color":"gray"},{"text":"[Claim this chunk]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60100001"},"hoverEvent":{"action":"show_text","contents":"Claim it for yourself (it must be within 3 chunks of you)"}}]
execute if score $o mt.tmp = $own mt.tmp if score $o mt.tmp = $cme mt.tmp run tellraw @s ["",{"text":"  Your land.","color":"green"}]
execute if score $o mt.tmp = $own mt.tmp if score $o mt.tmp = $cteam mt.tmp run tellraw @s ["",{"text":"  Your team's land.","color":"green"}]
execute if score $o mt.tmp = $own mt.tmp unless score $o mt.tmp = $cme mt.tmp unless score $o mt.tmp = $cteam mt.tmp run function mart_claim:panel/moderated_n
execute if score $o mt.tmp = $own mt.tmp run return run function mart_claim:panel/owned
# Your own chunk while you moderate someone else's land
execute if score $o mt.tmp = $cme mt.tmp run return run tellraw @s ["",{"text":"  Your land. ","color":"green"},{"text":"Stop moderating to change it.","color":"dark_gray"}]

# Someone else's land
scoreboard players operation $rp mt.tmp = $perm mt.tmp
function mart_claim:util/rights_text
execute if score $o mt.tmp matches 0 run tellraw @s ["",{"text":"  Server land.","color":"gold"},{"text":" You can: ","color":"gray"},{"nbt":"rt","storage":"mart:tmp","color":"white"}]
execute if score $o mt.tmp = $cteam mt.tmp run return run tellraw @s ["",{"text":"  Your team's land. ","color":"green"},{"text":"Stop moderating to change it.","color":"dark_gray"}]
execute if score $o mt.tmp matches 1.. run function mart_claim:panel/other_n
execute if entity @s[tag=mt.mod] run return run function mart_claim:panel/mod_button
execute if entity @s[tag=mt.admin] run function mart_claim:panel/mod_button
