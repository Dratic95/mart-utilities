# Context: as the lucky player. Macro args: tid, v.
$tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.giver,limit=1]","color":"white"},{"text":" gave you a discount at shop #$(tid) ($(v)% off).","color":"green"}]
