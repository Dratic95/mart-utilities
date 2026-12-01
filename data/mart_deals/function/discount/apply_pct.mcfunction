# $unit = ceil($price * (100 - $dpct) / 100). Prices are capped at 1,000,000,
# so the product stays far below 2^31.

scoreboard players operation $keep mt.tmp = #100 mt.const
scoreboard players operation $keep mt.tmp -= $dpct mt.tmp
scoreboard players operation $unit mt.tmp = $price mt.tmp
scoreboard players operation $unit mt.tmp *= $keep mt.tmp
scoreboard players add $unit mt.tmp 99
scoreboard players operation $unit mt.tmp /= #100 mt.const
