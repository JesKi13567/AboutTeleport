# 上一地点
function jkat:trigger/run/back/update

# 拖家带口
tag @e[type=!player] remove jkat_with_leash
data modify storage jk:at data.UUID set from entity @s UUID
execute as @e[distance=..10, type=!player] if data entity @s leash run function jkat:trigger/run/with_leash with storage jk:at data
tp @e[type=!player, tag=jkat_with_leash] @p[tag=jkat_tpa_target]
execute on vehicle run tp @s @p[tag=jkat_tpa_target]
tp @s @p[tag=jkat_tpa_target]

# 传送成功结算
tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.success", interpret: true}]
scoreboard players set @s jkat.tpa.flag.tp 0
scoreboard players set @a[tag=jkat_tpa_target] jkat.tpa.receive 0
scoreboard players reset @a[tag=jkat_tpa_target] jkat.tpa.flag.ok
