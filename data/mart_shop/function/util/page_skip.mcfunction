# Drops $skip rows from the front of mart:tmp pg.
data remove storage mart:tmp pg[0]
scoreboard players remove $skip mt.tmp 1
execute if score $skip mt.tmp matches 1.. run function mart_shop:util/page_skip
