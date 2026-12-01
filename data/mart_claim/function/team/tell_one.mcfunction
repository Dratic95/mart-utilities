# Context: as one team member; the subject is tagged mt.subject. Input: $tk.
execute if score $tk mt.tmp matches 1 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.subject,limit=1]","color":"white"},{"text":" joined the team.","color":"green"}]
execute if score $tk mt.tmp matches 2 run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.subject,limit=1]","color":"white"},{"text":" left the team.","color":"yellow"}]
