# Context: as the kicked player (online).
scoreboard players operation @s mt.cl_as = @s mt.id
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You were removed from your team. You kept ","color":"red"},{"score":{"name":"$tjk","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s) as your own land; ","color":"red"},{"score":{"name":"$tjc","objective":"mt.tmp"},"color":"white"},{"text":" over your own allowance were unclaimed.","color":"red"}]
