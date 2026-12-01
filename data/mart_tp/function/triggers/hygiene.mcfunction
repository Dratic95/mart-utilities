# mart_tp:triggers/hygiene
# Resets negative teleport trigger values (see mart:trigger/hygiene).

scoreboard players set @a[scores={tpa=..-1}] tpa 0
scoreboard players set @a[scores={tpahere=..-1}] tpahere 0
scoreboard players set @a[scores={tpaccept=..-1}] tpaccept 0
scoreboard players set @a[scores={tpdeny=..-1}] tpdeny 0
scoreboard players set @a[scores={tpcancel=..-1}] tpcancel 0
scoreboard players set @a[scores={home=..-1}] home 0
scoreboard players set @a[scores={homes=..-1}] homes 0
scoreboard players set @a[scores={sethome=..-1}] sethome 0
scoreboard players set @a[scores={delhome=..-1}] delhome 0
scoreboard players set @a[scores={warp=..-1}] warp 0
scoreboard players set @a[scores={warps=..-1}] warps 0
scoreboard players set @a[scores={rtp=..-1}] rtp 0
scoreboard players set @a[scores={spawn=..-1}] spawn 0
scoreboard players set @a[scores={back=..-1}] back 0
