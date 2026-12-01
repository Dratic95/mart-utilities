# mart_deals:coupon/start - step 1: how much is it worth?

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"New coupon: how many MB off?","color":"gray"}]
tellraw @s ["",{"text":"  "},{"text":"[5]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30200005"}},{"text":" "},{"text":"[10]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30200010"}},{"text":" "},{"text":"[25]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30200025"}},{"text":" "},{"text":"[50]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30200050"}},{"text":" "},{"text":"[100]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30200100"}},{"text":" "},{"text":"[Custom]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30300000"}}]
