# mart_claim:team/tell_team
# Tells every other online member of team tj.t about @s: k 1 joined, 2 left.
# Macro args: k.
$scoreboard players set $tk mt.tmp $(k)
execute store result score $tt mt.tmp run data get storage mart:tmp tj.t
tag @s add mt.subject
execute as @a[tag=!mt.subject] if score @s mt.team = $tt mt.tmp run function mart_claim:team/tell_one
tag @s remove mt.subject
