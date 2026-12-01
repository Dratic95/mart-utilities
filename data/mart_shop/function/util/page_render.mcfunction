# mart_shop:util/page_render
# -----------------------------------------------------------------------------
# Draws one page of the loaded shop's listings for @s. Pages hold
# shop.page_size rows; the page number is clamped into range.
# Input: $owner_view (1 = management buttons, 0 = customer buttons).
# -----------------------------------------------------------------------------

execute store result score $total mt.tmp run data get storage mart:tmp shop.listings
execute if score $total mt.tmp matches 0 if score $owner_view mt.tmp matches 1 run return run tellraw @s ["",{"text":"  No items listed yet. Hold an item near the stall and type ","color":"dark_gray"},{"text":"/trigger shopsell set <price>","color":"gray","clickEvent":{"action":"suggest_command","value":"/trigger shopsell set "}}]
execute if score $total mt.tmp matches 0 run return run tellraw @s ["",{"text":"  This shop has nothing for sale yet.","color":"dark_gray"}]

# pages = ceil(total / size); clamp the page into 1..pages
scoreboard players operation $pages mt.tmp = $total mt.tmp
scoreboard players operation $pages mt.tmp += #shop.page mt.cfg
scoreboard players remove $pages mt.tmp 1
scoreboard players operation $pages mt.tmp /= #shop.page mt.cfg
execute unless score @s mt.page matches 1.. run scoreboard players set @s mt.page 1
execute if score @s mt.page > $pages mt.tmp run scoreboard players operation @s mt.page = $pages mt.tmp

data modify storage mart:tmp pg set from storage mart:tmp shop.listings
scoreboard players operation $skip mt.tmp = @s mt.page
scoreboard players remove $skip mt.tmp 1
scoreboard players operation $skip mt.tmp *= #shop.page mt.cfg
execute if score $skip mt.tmp matches 1.. run function mart_shop:util/page_skip
scoreboard players operation $left mt.tmp = #shop.page mt.cfg
function mart_shop:util/page_step
data remove storage mart:tmp pg

execute if score $pages mt.tmp matches 2.. run function mart_shop:util/page_nav
