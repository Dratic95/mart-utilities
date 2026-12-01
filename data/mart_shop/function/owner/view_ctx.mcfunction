# mart_shop:owner/view_ctx
# Re-opens the management menu of @s's current shop (page already set).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 1 run function mart_shop:owner/view
