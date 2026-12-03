extends Resource
class_name EnemyStats

@export_range(1, 1000, 1, "prefer_slider") var health:int = 0
@export_range(1, 1000, 1, "prefer_slider") var damage:int = 0
@export_range(1, 1000, 1, "prefer_slider") var knockback:float
@export_range(0, 1, 0.01, "prefer_slider") var knockback_resistance:float = 1
