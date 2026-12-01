# mart_claim:trust/allowed
# May @s edit the trust list of the land they are managing? Owners yes; team
# officers and the leader for team land; moderators only for server land.
# Output: $own, mart:tmp cw {o}.

execute unless function mart_claim:util/acting run return 0
data modify storage mart:tmp cw set value {}
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $own mt.tmp
execute if score $own mt.tmp = @s mt.id run return 1
execute if score $own mt.tmp matches 0 run return 1
execute if score $own mt.tmp = @s mt.team if score $role mt.tmp matches 1.. run return 1
execute if score $own mt.tmp = @s mt.team run return run function mart_claim:team/need_officer
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Moderators can change visitor rules, but only the owner decides who is trusted.","color":"red"}]
return 0
