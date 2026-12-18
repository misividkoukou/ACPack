execute if score @s can_use_nether_portal_summon matches 1 run setblock ~ ~ ~ nether_portal
execute unless score @s can_use_nether_portal_summon matches 1 run tellraw @a [{"text":"@s 没有生成传送门的权限,但是他想生成一个...",color:red}]
