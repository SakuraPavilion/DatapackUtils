# 生成一个全局实体指针
#
# id - 此实体指针的ID
# target - NBT目标来源(entity/block/storage) 目标值需为UUID

$return run execute positioned 100000 0 100000 run function util:global_entity_pointer/_internal/create_entity {id:"$(id)", target:"$(target)"}