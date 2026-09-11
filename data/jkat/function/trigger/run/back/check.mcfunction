scoreboard players reset @s jkat.back
execute if score #BAN.back jkat.int matches 1 run return run tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.button.back", interpret: true, color: "yellow"}, {storage: "jk:at", nbt: "txt.tellraw.module_banned", interpret: true}]
tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.back.ing", interpret: true}]
scoreboard players set @s jkat.mode 5
function jkat:trigger/cd

# 是否为死亡后返回，死后必有 LastDeathLocation
execute unless score @s jkat.death.record matches 1 run return 0
execute store result score @s jkat.death.x run data get entity @s LastDeathLocation.pos[0] 1
execute store result score @s jkat.death.y run data get entity @s LastDeathLocation.pos[1] 1
execute store result score @s jkat.death.z run data get entity @s LastDeathLocation.pos[2] 1
execute store result score @s jkat.death.rx run data get entity @s Rotation[0] 1
execute store result score @s jkat.death.ry run data get entity @s Rotation[1] 1
