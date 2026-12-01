# Considers dl[0].

# Review fix: 1.21.1 rejects a filter right after an index (list[0]{...}),
# so the element is copied out and tested as a plain compound.
data modify storage mart:tmp de set from storage mart:tmp dl[0]
execute store result score $dp mt.tmp run data get storage mart:tmp dl[0].p
execute unless score $dp mt.tmp = $who mt.tmp run return 0
execute store result score $ds mt.tmp run data get storage mart:tmp dl[0].scope
execute unless score $ds mt.tmp matches 0 unless score $ds mt.tmp = $dslot mt.tmp run return 0
execute store result score $du mt.tmp run data get storage mart:tmp dl[0].until
execute unless score $du mt.tmp matches 0 if score $du mt.tmp <= #now mt.tmp run return 0
execute if data storage mart:tmp de{type:2} run return run scoreboard players set $dtype mt.tmp 2
execute store result score $dv mt.tmp run data get storage mart:tmp dl[0].v
execute if score $dv mt.tmp > $dpct mt.tmp run scoreboard players operation $dpct mt.tmp = $dv mt.tmp
scoreboard players set $dtype mt.tmp 1
