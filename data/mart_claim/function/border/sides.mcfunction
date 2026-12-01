# Positioned at the chunk's north-west corner. $eg: 2 bits per side, west
# (x1), east (x4), north (x16), south (x64); 1 red, 2 green.
scoreboard players operation $es mt.tmp = $eg mt.tmp
scoreboard players operation $es mt.tmp %= #4 mt.const
execute if score $es mt.tmp matches 1 run function mart_claim:border/west_red
execute if score $es mt.tmp matches 2 run function mart_claim:border/west_green
scoreboard players operation $eg mt.tmp /= #4 mt.const
scoreboard players operation $es mt.tmp = $eg mt.tmp
scoreboard players operation $es mt.tmp %= #4 mt.const
execute if score $es mt.tmp matches 1 run function mart_claim:border/east_red
execute if score $es mt.tmp matches 2 run function mart_claim:border/east_green
scoreboard players operation $eg mt.tmp /= #4 mt.const
scoreboard players operation $es mt.tmp = $eg mt.tmp
scoreboard players operation $es mt.tmp %= #4 mt.const
execute if score $es mt.tmp matches 1 run function mart_claim:border/north_red
execute if score $es mt.tmp matches 2 run function mart_claim:border/north_green
scoreboard players operation $eg mt.tmp /= #4 mt.const
scoreboard players operation $es mt.tmp = $eg mt.tmp
scoreboard players operation $es mt.tmp %= #4 mt.const
execute if score $es mt.tmp matches 1 run function mart_claim:border/south_red
execute if score $es mt.tmp matches 2 run function mart_claim:border/south_green
