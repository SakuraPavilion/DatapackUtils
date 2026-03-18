$summon area_effect_cloud ~ ~ ~ {WaitTime:2147483647, Radius:0.0f, Tags:["util.global_entity_pointer", "util.global_entity_pointer.$(id)", "util.global_entity_pointer.initializing"]}
$data modify entity @n[type=area_effect_cloud, tag=util.global_entity_pointer.initializing, distance=..1] Owner set from $(target)
tag @n[type=area_effect_cloud, tag=util.global_entity_pointer.initializing, distance=..1] remove util.global_entity_pointer.initializing
return 1