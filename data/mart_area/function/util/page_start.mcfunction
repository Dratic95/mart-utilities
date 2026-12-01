# mart_area:util/page_start
# 20 rows a page. Input: $lpage (0 or less = 1). Output: $lskip, $lend (rows
# skip < row <= end are shown).
execute unless score $lpage mt.tmp matches 1.. run scoreboard players set $lpage mt.tmp 1
scoreboard players operation $lskip mt.tmp = $lpage mt.tmp
scoreboard players remove $lskip mt.tmp 1
scoreboard players operation $lskip mt.tmp *= #20 mt.const
scoreboard players operation $lend mt.tmp = $lskip mt.tmp
scoreboard players add $lend mt.tmp 20
