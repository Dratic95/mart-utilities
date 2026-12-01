# Macro args: id. Lists team $(id) in tids if it exists and isn't listed yet
# (a team created while util/tids_migrate runs is already listed by
# team/create_m; review fix, teams loop 5).
$execute if data storage mart_claim:data teams."$(id)" unless data storage mart_claim:data tids[{id:$(id)}] run data modify storage mart_claim:data tids append value {id:$(id)}
