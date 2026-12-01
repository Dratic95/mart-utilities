# Macro args: id, slot. Input: $stock.
$execute store result storage mart_shop:data shops[{id:$(id)}].listings[{slot:$(slot)}].stock int 1 run scoreboard players get $stock mt.tmp
