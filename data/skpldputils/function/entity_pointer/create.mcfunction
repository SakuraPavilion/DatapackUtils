# 生成一个实体指针，其会骑乘在执行者头上
#
# id - 此实体指针的ID
# target - NBT目标来源(entity/block/storage) 目标值需为UUID

$summon armor_stand ~ ~ ~ {Marker:true, Invisible:true, NoBasePlate:true, NoGravity:true, Small:true, ShowArms:true, Tags:["util.entity_pointer", "util.entity_pointer.initializing", "util.entity_pointer.$(id)"], equipment:{saddle:{id:"apple", components:{enchantments:{"util:technical/entity_pointer":1}}}}, Passengers:[ \
    {id:"snowball", NoGravity:true, Item:{id:"snowball", components:{"!item_model":{}}}, Tags:["util.entity_pointer.pointer"]} \
]}
    
$execute as @n[type=armor_stand, tag=util.entity_pointer.initializing, distance=..1] on passengers run data modify entity @s Owner set from $(target)
execute unless function util:entity_pointer/_internal/try_ride_executor as @n[type=armor_stand, tag=util.entity_pointer.initializing, distance=..1] run function util:entity_pointer/_internal/discard
tag @n[type=armor_stand, tag=util.entity_pointer.initializing, distance=..1] remove util.entity_pointer.initializing