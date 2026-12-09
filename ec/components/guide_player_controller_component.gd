class_name GuidePlayerControllerComponent
extends ControllerComponent

@export var velocity_component: VelocityComponent

@export_group("GUIDE Actions")
@export var move_action: GUIDEAction
@export var jump_action: GUIDEAction

var _jump_requested: bool = false


func _ready() -> void:
	super()
	assert(velocity_component != null, "GuidePlayerControllerComponent: velocity_component is not assigned.")
	assert(move_action != null, "GuidePlayerControllerComponent: move_action is not assigned.")
	assert(jump_action != null, "GuidePlayerControllerComponent: jump_action is not assigned.")
	jump_action.just_triggered.connect(_on_jump_just_triggered)


func update_control() -> void:
	if velocity_component == null:
		return

	var jump_requested := _jump_requested
	_jump_requested = false

	if is_locked:
		velocity_component.accelerate_in_horizontal_direction(0.0)
		return

	if jump_requested:
		velocity_component.jump_request()

	velocity_component.accelerate_in_horizontal_direction(move_action.value_axis_1d)


func _on_jump_just_triggered() -> void:
	_jump_requested = true