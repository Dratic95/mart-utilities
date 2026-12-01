# mart_deals:coupon/scope - step 3: expiry. Input: $v (1 = this one, 0 = all).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $v mt.tmp matches 0..1 run return run function mart:util/stale
execute unless score @s mt.w_v matches 1.. run return run function mart:util/stale
scoreboard players operation @s mt.w_scope = $v mt.tmp
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"How long should it last? ","color":"gray"},{"text":"[Forever]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30500000"}},{"text":" "},{"text":"[1 day]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30500001"}},{"text":" "},{"text":"[7 days]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30500002"}},{"text":" "},{"text":"[30 days]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30500003"},"hoverEvent":{"action":"show_text","contents":"Days count server running time"}}]
