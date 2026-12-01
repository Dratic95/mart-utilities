# Macro args: p, role, kick.
$tellraw @s ["",{"text":"  "},{"nbt":"list[{id:$(p)}].name","storage":"mart:players","color":"white"},{"text":"  $(role)  ","color":"dark_gray"},{"text":"[Kick]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(kick)"},"hoverEvent":{"action":"show_text","contents":"Remove them; the chunks they claimed are unclaimed"}}]
