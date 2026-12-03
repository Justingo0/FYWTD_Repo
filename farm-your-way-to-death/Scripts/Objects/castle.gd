extends StaticBody2D

@onready var health_bar = $HealthBar
@onready var health_bar_label = $HealthBar/Label
@onready var animator = $AnimationPlayer

@export_range(1, 1000, 1, "prefer_slider") var max_health:int
var health:int

var init

func _ready() -> void:
	health = max_health
	init = position

func _process(_delta: float) -> void:
	health = max(health, 0)
	health_bar.max_value = max_health
	health_bar.value = health
	health_bar_label.text = str(health) + "/" + str(max_health)

func take_damage(damage_dealt:int):
	health -= damage_dealt
	animator.play("damage")
	for i in range(10):
		position = GameManager.get_shake_pos(6, init)
		await get_tree().process_frame
	position = init
