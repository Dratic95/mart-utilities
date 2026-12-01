# mart_shop:owner/rename
# -----------------------------------------------------------------------------
# Names the shop @s is managing after the item in @s's main hand, which the
# player renamed in an anvil (a datapack can't read typed text, and an anvil
# name is plain text). The item is not used up. The name shows on the stall
# label, in the buyer view and in "My shops".
# Context: as the player.
# -----------------------------------------------------------------------------

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return 0
execute store result score $ok mt.tmp run function mart_shop:owner/rename_check
execute if score $ok mt.tmp matches 0 run return 0
data modify storage mart:tmp shop.name set from storage mart:tmp nm.s
function mart_shop:util/save
execute store result score $sid mt.tmp run data get storage mart:tmp shop.id
function mart_shop:stall/refresh
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.4 1.4
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Shop renamed to ","color":"gray"},{"nbt":"shop.name","storage":"mart:tmp","color":"yellow"},{"text":".","color":"gray"}]
function mart_shop:owner/view
