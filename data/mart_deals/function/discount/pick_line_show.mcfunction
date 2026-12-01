# Macro args: id, code.
$tellraw @a[tag=mt.viewer] ["",{"text":"  > ","color":"dark_gray"},{"selector":"@s","color":"white"},{"text":"  #$(id)  ","color":"dark_gray"},{"text":"[Choose]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}]
