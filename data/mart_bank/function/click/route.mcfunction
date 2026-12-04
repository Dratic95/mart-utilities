# mart_bank:click/route
# Routes bank menu clicks. Input: $act (100-199), $arg. Context: as/at the player.

execute if score $act mt.tmp matches 100 run return run function mart_bank:menu
scoreboard players operation $n mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 101 run return run function mart_bank:deposit/diamonds
execute if score $act mt.tmp matches 102 run return run function mart_bank:deposit/blocks
execute if score $act mt.tmp matches 103 run return run function mart_bank:deposit/ask_custom
execute if score $act mt.tmp matches 104 run return run function mart_bank:deposit/netherite
execute if score $act mt.tmp matches 105 run return run function mart_bank:deposit/ask_custom_netherite
execute if score $act mt.tmp matches 106 run return run function mart_bank:deposit/netherite_blocks
execute if score $act mt.tmp matches 107 run return run function mart_bank:deposit/ask_custom_netherite_blocks

execute if score $act mt.tmp matches 110 run scoreboard players operation $target mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 110 run return run function mart_bank:pay/pick
execute if score $act mt.tmp matches 111 run scoreboard players operation $amt mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 111 run return run function mart_bank:pay/set_amount
execute if score $act mt.tmp matches 112 run return run function mart_bank:pay/ask_custom
execute if score $act mt.tmp matches 113 run return run function mart_bank:pay/confirm
execute if score $act mt.tmp matches 114 run return run function mart_bank:pay/cancel

execute if score $act mt.tmp matches 120 run return run function mart_bank:top/show
execute if score $act mt.tmp matches 121 run return run function mart_bank:history/show
execute if score $act mt.tmp matches 122 run return run function mart_bank:menu

function mart:util/stale
