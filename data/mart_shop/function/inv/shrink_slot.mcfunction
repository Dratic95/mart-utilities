# Macro args: s (0-35), rest (>= 1).
$item modify entity @s container.$(s) {function:"minecraft:set_count",count:$(rest)}
