## 不许发送请求
# 自己
execute if score @s jkat.id = @s jkat.tpa run return run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.cannot.self", interpret: true}]
execute if score @s jkat.id = @s jkat.tpahere run return run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.cannot.self", interpret: true}]

# p2p进行时
execute as @s[scores={jkat.mode=8..9}] run return run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.already_pending", interpret: true}]
execute as @s[scores={jkat.tpa.receive=1..}] run return run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.already_pending", interpret: true}]

## 正常请求
tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.request", interpret: true}]
scoreboard players set @s jkat.tpa.flag.tp 0

# 标记自己
tag @s add jkat_tpa_self

# 符合id并空闲
execute as @s[scores={jkat.tpa=1..}] as @a[gamemode=!spectator] if score @s jkat.id = @p[tag=jkat_tpa_self] jkat.tpa unless score @s jkat.tpa.receive matches 1.. unless score @s jkat.mode matches 8..9 run tag @s add jkat_tpa_target
execute as @s[scores={jkat.tpahere=1..}] as @a[gamemode=!spectator] if score @s jkat.id = @p[tag=jkat_tpa_self] jkat.tpahere unless score @s jkat.tpa.receive matches 1.. unless score @s jkat.mode matches 8..9 run tag @s add jkat_tpa_target

# 符合id并忙碌
execute as @s[scores={jkat.tpa=1..}] as @a[gamemode=!spectator] if score @s[scores={jkat.mode=8..9}] jkat.id = @p[tag=jkat_tpa_self] jkat.tpa run tag @s add jkat_tpa_busy
execute as @s[scores={jkat.tpahere=1..}] as @a[gamemode=!spectator] if score @s[scores={jkat.mode=8..9}] jkat.id = @p[tag=jkat_tpa_self] jkat.tpahere run tag @s add jkat_tpa_busy
execute as @s[scores={jkat.tpa=1..}] as @a[gamemode=!spectator] if score @s[scores={jkat.tpa.receive=1..}] jkat.id = @p[tag=jkat_tpa_self] jkat.tpa run tag @s add jkat_tpa_busy
execute as @s[scores={jkat.tpahere=1..}] as @a[gamemode=!spectator] if score @s[scores={jkat.tpa.receive=1..}] jkat.id = @p[tag=jkat_tpa_self] jkat.tpahere run tag @s add jkat_tpa_busy

# 修改其接受id
scoreboard players operation @p[tag=jkat_tpa_target] jkat.tpa.receive = @s jkat.id

# 去 / 来
execute as @s[scores={jkat.tpa=1..}] run function jkat:trigger/run/tpa/check/tellraw {type: 'tpa', mode: 8}
execute as @s[scores={jkat.tpahere=1..}] run function jkat:trigger/run/tpa/check/tellraw {type: 'tpahere', mode: 9}

# 对方忙碌/离线
execute if entity @p[tag=jkat_tpa_busy] run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.target_busy", interpret: true}]
execute unless entity @p[tag=jkat_tpa_target] unless entity @p[tag=jkat_tpa_busy] run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.tpa.cannot.offline", interpret: true}]

# 真正
scoreboard players operation @s[scores={jkat.mode=8..9}] jkat.wait.tpa = #CD.wait_tpa jkat.int

# 重置
tag @s remove jkat_tpa_self
tag @a remove jkat_tpa_target
tag @a remove jkat_tpa_busy
