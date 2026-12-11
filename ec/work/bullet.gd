class_name Bullet
extends Node2D


@export var speed: float = 10.0

var _run: bool = false

@onready var timer: Timer = $Timer
@onready var bullet_component: BulletComponent = $BulletComponent


func _ready():
	timer.timeout.connect(_on_Timer_timeout)
	hide()
	bullet_component.set_deferred("monitoring", false)


func _physics_process(delta):
	if _run:
		transform = transform.translated_local(Vector2(delta * speed, 0))


func fire(pos: Vector2, rot: float) -> void:
	global_position = pos
	global_rotation = rot
	
	bullet_component._hit_hurtboxes.clear()
	show()
	bullet_component.set_deferred("monitoring", true)
	
	timer.start()
	_run = true
	
	
func _on_Timer_timeout() -> void:
	_run = false
	hide()
	bullet_component.set_deferred("monitoring", false)
	bullet_component._hit_hurtboxes.clear()