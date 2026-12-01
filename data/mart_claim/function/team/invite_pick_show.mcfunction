# Macro args: code. Context: as the listed player.
$tellraw @a[tag=mt.viewer] ["",{"text":"  > ","color":"dark_gray"},{"selector":"@s","color":"white"},{"text":"  "},{"text":"[Invite]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"},"hoverEvent":{"action":"show_text","contents":"They have 60 seconds to accept"}}]
