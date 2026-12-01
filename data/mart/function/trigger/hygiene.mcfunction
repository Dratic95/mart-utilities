# mart:trigger/hygiene
# Once a second: negative values are never handled, so reset them, then
# re-enable everything (covers "/trigger x set 0", which locks a trigger
# without ever reaching a handler).

scoreboard players set @a[scores={mt.click=..-1}] mt.click 0
scoreboard players set @a[scores={amount=..-1}] amount 0
scoreboard players set @a[scores={mart=..-1}] mart 0
function mart_tp:triggers/hygiene
function mart_bank:triggers/hygiene
function mart_shop:triggers/hygiene
function mart_area:triggers/hygiene
function mart_claim:triggers/hygiene

function mart:trigger/enable_all
