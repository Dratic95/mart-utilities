# mart_bank:history/step
# Shows the newest remaining entry, removes it, and recurses.

execute store result score $k mt.tmp run data get storage mart:tmp hs.log[-1].k
function mart_bank:history/line with storage mart:tmp hs.log[-1]
data remove storage mart:tmp hs.log[-1]
scoreboard players remove $hn mt.tmp 1
execute if score $hn mt.tmp matches 1.. if data storage mart:tmp hs.log[0] run function mart_bank:history/step
