# 普通返回走维度表，死亡返回走nbt
$execute unless score @s jkat.death.record matches 1 store result storage jk:at score.id int 1 run scoreboard players get @s jkat.$(type).d
execute unless score @s jkat.death.record matches 1 run function jkat:trigger/dim/load with storage jk:at score
execute unless score @s jkat.death.record matches 1 run data modify storage jk:at pos.d set from storage jk:at dim.d
execute as @s[scores={jkat.death.record=1}] run data modify storage jk:at pos.d set from entity @s LastDeathLocation.dimension

$execute store result storage jk:at pos.x int 1 run scoreboard players get @s jkat.$(type).x
$execute store result storage jk:at pos.y int 1 run scoreboard players get @s jkat.$(type).y
$execute store result storage jk:at pos.z int 1 run scoreboard players get @s jkat.$(type).z
$execute store result storage jk:at pos.rx int 1 run scoreboard players get @s jkat.$(type).rx
$execute store result storage jk:at pos.ry int 1 run scoreboard players get @s jkat.$(type).ry
