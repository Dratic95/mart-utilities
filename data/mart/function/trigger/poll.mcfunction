# mart:trigger/poll
# -----------------------------------------------------------------------------
# Hands every trigger used this tick to its handler. Each line is a single
# score-filtered selector, so idle triggers cost next to nothing.
# -----------------------------------------------------------------------------

execute as @a[scores={mt.click=1..}] at @s run function mart:click/decode
execute as @a[scores={amount=1..}] at @s run function mart:trigger/amount
execute as @a[scores={mart=1..}] at @s run function mart:trigger/help

function mart_tp:poll
function mart_bank:poll
function mart_shop:poll
function mart_area:poll
function mart_claim:poll
