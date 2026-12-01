# mart_bank:admin/give
# -----------------------------------------------------------------------------
# OP: /function mart_bank:admin/give {player:"Steve",amount:100}
# Works for offline players too (looked up in the registry by last-seen name).
# -----------------------------------------------------------------------------

$data modify storage mart:tmp adm set value {player:"$(player)"}
$scoreboard players set $amt mt.tmp $(amount)
function mart_bank:admin/lookup with storage mart:tmp adm
execute unless score $pid mt.tmp matches 1.. run return run function mart_bank:admin/unknown
execute unless score $amt mt.tmp matches 1.. run return run function mart_bank:admin/bad_amount

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_bank:api/credit
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"That would pass the balance limit.","color":"red"}]
scoreboard players set $kind mt.tmp 8
scoreboard players set $other mt.tmp 0
function mart_bank:api/log
function mart_bank:admin/report
