# 返回自身携带的指定ID实体指针的目标是否存在
#
# id - 此实体指针的ID
#
# 返回值: 是否存在

$return run function util:entity_pointer/as_pointer_target_execute {id:"$(id)", subcommand:"if entity @s"}