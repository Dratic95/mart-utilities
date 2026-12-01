# mart_bank:history/line
# One history row. Macro args: k, a, o (numbers only); $k mirrors k.
# Player names come from the registry through NBT components.

$execute if score $k mt.tmp matches 1 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"Deposited diamonds","color":"gray"}]
$execute if score $k mt.tmp matches 2 run tellraw @s ["",{"text":"  -$(a) MB  ","color":"red"},{"text":"Paid ","color":"gray"},{"nbt":"list[{id:$(o)}].name","storage":"mart:players","color":"white"}]
$execute if score $k mt.tmp matches 3 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"From ","color":"gray"},{"nbt":"list[{id:$(o)}].name","storage":"mart:players","color":"white"}]
$execute if score $k mt.tmp matches 4 run tellraw @s ["",{"text":"  -$(a) MB  ","color":"red"},{"text":"Bought at shop #$(o)","color":"gray"}]
$execute if score $k mt.tmp matches 5 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"Sale at your shop #$(o)","color":"gray"}]
$execute if score $k mt.tmp matches 6 run tellraw @s ["",{"text":"  -$(a) MB  ","color":"red"},{"text":"Pass for area #$(o)","color":"gray"}]
$execute if score $k mt.tmp matches 7 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"Pass sold for your area #$(o)","color":"gray"}]
$execute if score $k mt.tmp matches 8 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"Added by an admin","color":"gray"}]
$execute if score $k mt.tmp matches 9 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"Sold items to shop #$(o)","color":"gray"}]
$execute if score $k mt.tmp matches 10 run tellraw @s ["",{"text":"  -$(a) MB  ","color":"red"},{"text":"Removed by an admin","color":"gray"}]
$execute if score $k mt.tmp matches 11 run tellraw @s ["",{"text":"  -$(a) MB  ","color":"red"},{"text":"Bought $(o) land chunk(s)","color":"gray"}]
$execute if score $k mt.tmp matches 12 run tellraw @s ["",{"text":"  +$(a) MB  ","color":"green"},{"text":"Deposited netherite","color":"gray"}]
