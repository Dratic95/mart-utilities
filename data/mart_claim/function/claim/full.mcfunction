# mart_claim:claim/full
# Tells @s their chunk allowance is used up. $al = the allowance, $cteam = their
# team (0 when solo). Called by claim/try.
execute if score $cteam mt.tmp matches 1000001.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Your team has claimed all ","color":"red"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" of its pooled chunks. ","color":"red"},{"text":"[Buy more]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 61000000"}}]
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"You have claimed all ","color":"red"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" of your chunks. ","color":"red"},{"text":"[Buy more]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 61000000"}}]
