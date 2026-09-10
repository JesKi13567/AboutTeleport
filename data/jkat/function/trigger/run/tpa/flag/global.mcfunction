scoreboard players remove @s jkat.wait.tpa 1

# 等待回复
execute as @s[scores={jkat.tpa.flag.tp=0}] run function jkat:trigger/run/tpa/flag/waiting

# 等待传送
execute as @s[scores={jkat.tpa.flag.tp=1, jkat.mode=8}] run function jkat:trigger/move/check

# 真正传送
execute as @s[scores={jkat.tpa.flag.tp=1, jkat.wait.tpa=0, jkat.mode=8}] run function jkat:trigger/run/tpa/tp

scoreboard players set @s[scores={jkat.wait.tpa=0}] jkat.mode 0
