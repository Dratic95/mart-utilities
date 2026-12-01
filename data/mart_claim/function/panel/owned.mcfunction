# The selected chunk belongs to the land being edited: its visitor rules and
# the owner buttons. Input: mart:tmp ce (the chunk record).

execute store result score $rp mt.tmp run data get storage mart:tmp ce.v
function mart_claim:util/rights_text
data modify storage mart:tmp pn.src set value "the land rules"
execute if data storage mart:tmp ce{c:1b} run data modify storage mart:tmp pn.src set value "this chunk's own rules"
tellraw @s ["",{"text":"  Visitors can: ","color":"gray"},{"nbt":"rt","storage":"mart:tmp","color":"white"},{"text":" (","color":"dark_gray"},{"nbt":"pn.src","storage":"mart:tmp","color":"dark_gray"},{"text":")","color":"dark_gray"}]
execute if data storage mart:tmp ce{ne:1b} run tellraw @s ["",{"text":"  Visitors may not enter this chunk.","color":"dark_gray"}]
tellraw @s ["",{"text":"  "},{"text":"[Rules for this chunk]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60400000"},"hoverEvent":{"action":"show_text","contents":"Give this chunk its own visitor rules, e.g. for a mob farm"}},{"text":" "},{"text":"[Unclaim]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 60200001"},"hoverEvent":{"action":"show_text","contents":"Give up this chunk"}}]
