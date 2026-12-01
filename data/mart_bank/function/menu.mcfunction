# mart_bank:menu
# Balance overview with shortcuts. Context: as the player.

function mart_bank:api/self_balance
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Balance: ","color":"gray"},{"score":{"name":"$bal","objective":"mt.tmp"},"color":"yellow"},{"text":" MB","color":"yellow"}]
tellraw @s ["",{"text":"  "},{"text":"[Deposit]","color":"green","clickEvent":{"action":"run_command","value":"/trigger deposit"},"hoverEvent":{"action":"show_text","contents":"Turn diamonds and netherite into Mart Bucks"}},{"text":" "},{"text":"[Pay]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger pay"},"hoverEvent":{"action":"show_text","contents":"Send Mart Bucks to a player"}},{"text":" "},{"text":"[History]","color":"white","clickEvent":{"action":"run_command","value":"/trigger mbhistory"},"hoverEvent":{"action":"show_text","contents":"Your recent transactions"}},{"text":" "},{"text":"[Top]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger baltop"},"hoverEvent":{"action":"show_text","contents":"Richest players"}}]
