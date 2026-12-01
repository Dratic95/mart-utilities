# mart:trigger/amount
# -----------------------------------------------------------------------------
# /trigger amount set <n> - the one number-entry command. A menu decides what
# the number means by storing an action code in mt.await first; the matching
# module validates and uses $num.
# Context: as/at the player.
# -----------------------------------------------------------------------------

scoreboard players operation $num mt.tmp = @s amount
scoreboard players set @s amount 0
scoreboard players enable @s amount

scoreboard players operation $await mt.tmp = @s mt.await
scoreboard players reset @s mt.await

execute unless score $await mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.mart","storage":"mart:const","interpret":true},{"text":"Nothing is waiting for a number right now. Open a menu first.","color":"gray"}]

# Bank prompts: 100-199
execute if score $await mt.tmp matches 100..199 unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
execute if score $await mt.tmp matches 100..199 run return run function mart_bank:amount

# Shop prompts: 200-299
execute if score $await mt.tmp matches 200..299 unless score #on.shop mt.cfg matches 1 run return run function mart:util/disabled
execute if score $await mt.tmp matches 200..299 run return run function mart_shop:amount

# Area prompts: 400-499
execute if score $await mt.tmp matches 400..499 unless score #on.area mt.cfg matches 1 run return run function mart:util/disabled
execute if score $await mt.tmp matches 400..499 run return run function mart_area:amount

# Land prompts: 600-699
execute if score $await mt.tmp matches 600..699 unless score #on.claim mt.cfg matches 1 run return run function mart:util/disabled
execute if score $await mt.tmp matches 600..699 run return run function mart_claim:amount

# Deal prompts: 300-399
execute if score $await mt.tmp matches 300..399 run return run function mart_deals:amount

function mart:util/stale
