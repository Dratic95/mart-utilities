# mart_shop:admin/create
# -----------------------------------------------------------------------------
# OP: /function mart_shop:admin/create
# Places an admin shop (infinite stock, can also buy items from players) on
# the spot in front of you. Manage it with the mt.admin tag:
#   /tag @s add mt.admin
# Context: as the op player.
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
data modify storage mart:tmp newshop set value {owner:0,admin:1b}
execute at @s rotated ~ 0 positioned ^ ^ ^1 align xyz positioned ~0.5 ~ ~0.5 run function mart_shop:owner/create_at
execute unless entity @s[tag=mt.admin] run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"To list items in admin shops, give yourself the tag: ","color":"gray"},{"text":"/tag @s add mt.admin","color":"yellow","clickEvent":{"action":"suggest_command","value":"/tag @s add mt.admin"}}]
