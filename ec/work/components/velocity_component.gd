class_name VelocityComponent
extends Node

@export var max_speed: float = 300.0
@export var jump_force: float = -400.0
@export var friction: float = 2000.0

var velocity: Vector2 = Vector2.ZERO
var _direction_horizontal: float = 0.0
var _jump_requested: bool = false
var _knockback_force: float = 0.0
var _knockback_from: Vector2 = Vector2.ZERO
var _knockback_requested: bool = false
var _knockback_duration: float = 0.0
var _knockbacking: bool = false

@onready var _knockback_timer: Timer = $KnockbackTimer
@onready var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity", 980.0)


func _ready() -> void:
	_knockback_timer.timeout.connect(_on_knockback_timer_timeout)


func _on_knockback_timer_timeout() -> void:
	_knockbacking = false


func accelerate_in_horizontal_direction(p_direction_horizontal: float) -> void:
	_direction_horizontal = p_direction_horizontal


func jump_request() -> void:
	_jump_requested = true


func knockback_request(attack_update: AttackUpdate) -> void:
	_knockback_from = attack_update.attack_position
	_knockback_force = attack_update.knockback_force
	_knockback_duration = attack_update.stun_time
	_knockback_requested = true


func move(actor: CharacterBody2D, delta: float) -> void:
	if _knockback_requested:
		_knockback_requested = false
		_knockbacking = true
		velocity = _knockback_from.direction_to(actor.global_position) * _knockback_force
		
		_knockback_timer.start(maxf(_knockback_duration, 0.01))
	
	if not actor.is_on_floor():
		velocity.y += gravity * delta
		
	if _jump_requested:
		if actor.is_on_floor():
			velocity.y = jump_force
		_jump_requested = false
		
	if _knockbacking:
		pass
	elif not is_zero_approx(_direction_horizontal):
		velocity.x = _direction_horizontal * max_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, friction * delta)
	
	actor.velocity = velocity
	actor.move_and_slide()