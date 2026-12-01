# mart_shop:inv/set_hand
# Leaves $rest items in @s's main hand (0 = empty the hand).

execute if score $rest mt.tmp matches ..0 run return run item replace entity @s weapon.mainhand with minecraft:air
data modify storage mart:tmp sh set value {}
execute store result storage mart:tmp sh.rest int 1 run scoreboard players get $rest mt.tmp
function mart_shop:inv/set_hand_count with storage mart:tmp sh
