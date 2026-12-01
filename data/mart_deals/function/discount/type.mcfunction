# mart_deals:discount/type - Input: $v (1..100; 100 = free).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score @s mt.w_p matches 1.. run return run function mart:util/stale
execute unless score $v mt.tmp matches 1..100 run return run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Pick a percentage from 1 to 100.","color":"red"}]
scoreboard players operation @s mt.w_v = $v mt.tmp
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"For how long? ","color":"gray"},{"text":"[1 hour]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 31500001"}},{"text":" "},{"text":"[1 day]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 31500002"}},{"text":" "},{"text":"[7 days]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 31500003"}},{"text":" "},{"text":"[Forever]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 31500004"},"hoverEvent":{"action":"show_text","contents":"Until you revoke it. Times count server running time."}}]
