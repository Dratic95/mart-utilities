# Macro args: id. Input: $amt. Caps the running total at 2,000,000,000.
$execute store result score $inc mt.tmp run data get storage mart:players list[{id:$(id)}].income
scoreboard players operation $room mt.tmp = #bank.max mt.cfg
scoreboard players operation $room mt.tmp -= $inc mt.tmp
execute if score $amt mt.tmp > $room mt.tmp run scoreboard players operation $inc mt.tmp = #bank.max mt.cfg
execute if score $amt mt.tmp <= $room mt.tmp run scoreboard players operation $inc mt.tmp += $amt mt.tmp
$execute store result storage mart:players list[{id:$(id)}].income int 1 run scoreboard players get $inc mt.tmp
