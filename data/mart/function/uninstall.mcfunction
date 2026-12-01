# mart:uninstall
# -----------------------------------------------------------------------------
# OP: /function mart:uninstall
# Explains what a full uninstall does. Nothing is removed until
# /function mart:uninstall_confirm is run.
# -----------------------------------------------------------------------------

tellraw @s ["",{"nbt":"prefix.mart","storage":"mart:const","interpret":true},{"text":"Uninstalling deletes ALL ","color":"red"},{"text":"Mart Utilities","color":"red","hoverEvent":{"action":"show_text","contents":"A datapack made by Dratic95 for MartinAngelTV's minecraft server, fuck martin btw"}},{"text":" data: balances, homes, warps, shops (and their stock), coupons, areas, passes, land claims and teams. It can't be undone.","color":"red"}]
tellraw @s ["",{"text":"  If you are sure, run ","color":"gray"},{"text":"/function mart:uninstall_confirm","color":"yellow","clickEvent":{"action":"suggest_command","value":"/function mart:uninstall_confirm"}}]
