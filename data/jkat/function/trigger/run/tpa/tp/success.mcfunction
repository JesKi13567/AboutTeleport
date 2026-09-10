# 记录被传送方位置
function jkat:trigger/run/back/update
tp @s @p[tag=jkat_tpa_target]

tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.success", interpret: true}]
scoreboard players set @s jkat.tpa.flag.tp 0
scoreboard players set @a[tag=jkat_tpa_target] jkat.tpa.receive 0
scoreboard players reset @a[tag=jkat_tpa_target] jkat.tpa.flag.ok
