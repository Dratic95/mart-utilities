# mart_tp:rtp/reroll
# Tries another roll while the per-attempt roll budget lasts.

scoreboard players remove $rolls mt.tmp 1
execute if score $rolls mt.tmp matches 1.. run function mart_tp:rtp/roll with storage mart:config settings.tp
