data modify storage mart:tmp me set from storage mart:tmp ml[0]
execute store result score $ao mt.tmp run data get storage mart:tmp me.owner
execute if score $ao mt.tmp = $me mt.tmp run function mart_area:menu_own_line
execute unless score $ao mt.tmp = $me mt.tmp if data storage mart:tmp me{status:1} run function mart_area:menu_pass_line
data remove storage mart:tmp ml[0]
execute if data storage mart:tmp ml[0] run function mart_area:menu_step
