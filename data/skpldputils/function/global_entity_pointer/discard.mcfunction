# 移除指定ID的全局实体指针
#
# id - 即将移除的全局实体指针的ID

$return run kill @e[x=100000, y=0, z=100000, type=area_effect_cloud, distance=..1, tag=util.global_entity_pointer.$(id)]