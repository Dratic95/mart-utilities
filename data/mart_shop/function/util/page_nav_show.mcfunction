# Macro args: page, pages, prev, next (numbers).
$tellraw @s ["",{"text":"  "},{"text":"[< Prev]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(prev)"}},{"text":"  page $(page)/$(pages)  ","color":"gray"},{"text":"[Next >]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set $(next)"}}]
