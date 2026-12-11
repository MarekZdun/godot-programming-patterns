class_name PlayerControllerComponent
extends ControllerComponent

@export var velocity_component: VelocityComponent

@export_group("Input Actions")
@export var move_left_action: StringName = &"move_left"
@export var move_right_action: StringName = &"move_right"
@export var jump_action: StringName = &"jump"


func _ready() -> void:
	super()
	assert(velocity_component != null, "PlayerControllerComponent: velocity_component is not assigned.")
	assert(InputMap.has_action(move_left_action), "Missing action in Input Map: %s" % move_left_action)
	assert(InputMap.has_action(move_right_action), "Missing action in Input Map: %s" % move_right_action)
	assert(InputMap.has_action(jump_action), "Missing action in Input Map: %s" % jump_action)


func update_control() -> void:
	if velocity_component == null:
		return

	if is_locked:
		velocity_component.accelerate_in_horizontal_direction(0.0)
		return

	if Input.is_action_just_pressed(jump_action):
		velocity_component.jump_request()

	velocity_component.accelerate_in_horizontal_direction(
		Input.get_axis(move_left_action, move_right_action)
	)
