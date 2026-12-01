# Draws dlist[0], drops it, recurses.

# Review fix: 1.21.1 rejects a filter right after an index (list[0]{...}),
# so the element is copied out and tested as a plain compound.
data modify storage mart:tmp de set from storage mart:tmp dlist[0]
data modify storage mart:tmp dr set value {when:"forever",what:""}
data modify storage mart:tmp dr.p set from storage mart:tmp dlist[0].p
data modify storage mart:tmp dr.v set from storage mart:tmp dlist[0].v
data modify storage mart:tmp dr.scope set from storage mart:tmp dlist[0].scope
execute store result score $c mt.tmp run data get storage mart:tmp dlist[0].d
scoreboard players add $c mt.tmp 31600000
execute store result storage mart:tmp dr.code int 1 run scoreboard players get $c mt.tmp

# Time left
execute store result score $u mt.tmp run data get storage mart:tmp dlist[0].until
execute unless score $u mt.tmp matches 0 run function mart_deals:discount/time_left
execute if data storage mart:tmp de{type:2} run data modify storage mart:tmp dr.what set value "free"
execute if data storage mart:tmp de{type:1} run function mart_deals:discount/what_pct with storage mart:tmp dr
execute if data storage mart:tmp de{scope:0} run function mart_deals:discount/list_line_all with storage mart:tmp dr
execute unless data storage mart:tmp de{scope:0} run function mart_deals:discount/list_line_slot with storage mart:tmp dr
data remove storage mart:tmp dlist[0]
execute if data storage mart:tmp dlist[0] run function mart_deals:discount/list_step
