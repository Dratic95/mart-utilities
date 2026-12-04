# mart_shop:owner/ask_buyback - admin listings only.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute unless data storage mart:tmp shop{admin:1b} run return run function mart:util/stale
scoreboard players set @s mt.await 216
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"How many MB should the server pay for ","color":"gray"},{"nbt":"lst.per","storage":"mart:tmp","color":"white"},{"text":" item(s)? Type ","color":"gray"},{"text":"/trigger amount set <price>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}}]
