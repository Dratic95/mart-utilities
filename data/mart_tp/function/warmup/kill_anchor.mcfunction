# mart_tp:warmup/kill_anchor
# Removes the anchor marker that belongs to @s, wherever it is.

# Review fix: uses its own scratch name; it used to overwrite $me, which the
# request flow still needs after starting a warmup.
scoreboard players operation $anchor_owner mt.tmp = @s mt.id
execute as @e[type=marker,tag=mt.anchor] if score @s mt.id = $anchor_owner mt.tmp run kill @s
