# One red particle here, then every 2 blocks south up to $bdd.
particle dust{color:[1.0,0.25,0.25],scale:1.2} ~ ~ ~ 0 0 0 0 1 force @s
scoreboard players add $bi mt.tmp 2
execute if score $bi mt.tmp <= $bdd mt.tmp positioned ~ ~ ~2 run function mart_area:border/run_z_red
