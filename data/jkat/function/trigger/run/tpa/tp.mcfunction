tag @s add jkat_tpa_self
execute as @a[gamemode=!spectator, scores={jkat.tpa.flag.ok=1}] if score @s jkat.tpa.receive = @p[tag=jkat_tpa_self] jkat.id run tag @s add jkat_tpa_target

# 最后检查
execute if entity @p[tag=jkat_tpa_target] run function jkat:trigger/run/tpa/tp/success
execute unless entity @p[tag=jkat_tpa_target] run function jkat:trigger/run/tpa/tp/fail

tag @s remove jkat_tpa_self
tag @a remove jkat_tpa_target
