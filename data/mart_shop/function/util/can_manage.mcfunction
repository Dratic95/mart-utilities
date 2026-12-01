# mart_shop:util/can_manage
# Returns 1 if @s may manage the loaded shop: its owner, or anyone tagged
# mt.admin for an admin shop.

execute store result score $own mt.tmp run data get storage mart:tmp shop.owner
execute if data storage mart:tmp shop{admin:0b} if score $own mt.tmp = @s mt.id run return 1
execute if data storage mart:tmp shop{admin:1b} if entity @s[tag=mt.admin] run return 1
return 0
