# Macro args: id, code (numbers only). Context: as the listed player.
$tellraw @a[tag=mt.viewer] ["",{"text":"  > ","color":"dark_gray"},{"selector":"@s","color":"white"},{"text":"  #$(id)  ","color":"dark_gray"},{"text":"[Pay]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"},"hoverEvent":{"action":"show_text","contents":"Pay this player"}}]
