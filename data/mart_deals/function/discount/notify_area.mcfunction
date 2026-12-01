# Context: as the lucky player. Macro args: tid, v.
$tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.giver,limit=1]","color":"white"},{"text":" gave you a discount on passes for area #$(tid) ($(v)% off; 100% = free access).","color":"green"}]
