# mart_claim:util/rights_text - mart:tmp rt = short description of rights $rp.

data modify storage mart:tmp rt set value "look around"
execute if score $rp mt.tmp matches 1 run data modify storage mart:tmp rt set value "use entities"
execute if score $rp mt.tmp matches 2 run data modify storage mart:tmp rt set value "use things"
execute if score $rp mt.tmp matches 3 run data modify storage mart:tmp rt set value "use things and entities"
execute if score $rp mt.tmp matches 4 run data modify storage mart:tmp rt set value "build (no entities)"
execute if score $rp mt.tmp matches 5.. run data modify storage mart:tmp rt set value "everything"
