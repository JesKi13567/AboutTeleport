# A tpahere B = B tpa A
tag @s add jkat_tpa_self
execute as @a[gamemode=!spectator] if score @s jkat.tpa.receive = @p[tag=jkat_tpa_self] jkat.id run tag @s add jkat_tpa_target

tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.accepted", interpret: true}]
tellraw @p[tag=jkat_tpa_target] [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.bool.accept", interpret: true}]

# B
scoreboard players reset @p[tag=jkat_tpa_target] jkat.tpa.flag.ok
scoreboard players set @p[tag=jkat_tpa_target] jkat.tpa.receive 0
scoreboard players set @p[tag=jkat_tpa_target] jkat.mode 8
scoreboard players set @p[tag=jkat_tpa_target] jkat.tpa.flag.tp 1
scoreboard players operation @p[tag=jkat_tpa_target] jkat.wait.tpa = #CD.wait jkat.int

# A
scoreboard players set @s jkat.tpa.flag.ok 1
scoreboard players operation @s jkat.tpa.receive = @p[tag=jkat_tpa_target] jkat.id
function jkat:player/death/_cancel

tag @s remove jkat_tpa_self
tag @a remove jkat_tpa_target
