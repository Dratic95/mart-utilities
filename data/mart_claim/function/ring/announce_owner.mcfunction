# Macro args: n (player id to name), s ("" or "'s team").
$title @s actionbar ["",{"nbt":"list[{id:$(n)}].name","storage":"mart:players","color":"white"},{"text":"$(s)'s land","color":"white"},{"text":"  You can: ","color":"gray"},{"nbt":"rt","storage":"mart:tmp","color":"white"}]
