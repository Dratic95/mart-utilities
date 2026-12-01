# Shows ms[0] if @s manages it, then recurses. Counts only @s's own shops.

# Review fix: 1.21.1 rejects a filter right after an index (list[0]{...}),
# so the element is copied out and tested as a plain compound.
data modify storage mart:tmp se set from storage mart:tmp ms[0]
execute store result score $own mt.tmp run data get storage mart:tmp ms[0].owner
scoreboard players set $show mt.tmp 0
execute if data storage mart:tmp se{admin:0b} if score $own mt.tmp = $me mt.tmp run scoreboard players add $count mt.tmp 1
execute if data storage mart:tmp se{admin:0b} if score $own mt.tmp = $me mt.tmp run scoreboard players set $show mt.tmp 1
execute if data storage mart:tmp se{admin:1b} if entity @s[tag=mt.admin] run scoreboard players set $show mt.tmp 1
execute if score $show mt.tmp matches 1 run function mart_shop:owner/my_shops_line
data remove storage mart:tmp ms[0]
execute if data storage mart:tmp ms[0] run function mart_shop:owner/my_shops_step
