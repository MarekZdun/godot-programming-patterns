class_name InteractorArea2dComponent
extends Area2D

@export var agent: Node2D
@export var interaction_action: StringName = &"interact"
@export var guide_interaction_action: GUIDEAction

var _selected_interactable_component: InteractableArea2dComponent
var _active_interactable_components: Array[InteractableArea2dComponent] = []


func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)
	
	if guide_interaction_action:
		guide_interaction_action.just_triggered.connect(_try_interact)
		set_process_unhandled_input(false)
	elif not interaction_action.is_empty():
		set_process_unhandled_input(true)
	else:
		set_process_unhandled_input(false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(interaction_action):
		_try_interact()
		get_viewport().set_input_as_handled()


func is_interactable_component_selected(interactable_component: InteractableArea2dComponent) -> bool:
	return interactable_component == _selected_interactable_component


func _try_interact() -> void:
	if is_instance_valid(_selected_interactable_component):
		_selected_interactable_component.interact(self)


func _select(component: InteractableArea2dComponent) -> void:
	if component == _selected_interactable_component:
		return

	if is_instance_valid(_selected_interactable_component):
		_selected_interactable_component.unregister_interaction(self)

	_selected_interactable_component = component

	if _selected_interactable_component:
		_selected_interactable_component.register_interaction(self)


func _on_area_entered(area: Area2D) -> void:
	var interactable := area as InteractableArea2dComponent
	if interactable == null:
		return

	_active_interactable_components.push_back(interactable)
	if _selected_interactable_component == null:
		_select(_active_interactable_components.front())


func _on_area_exited(area: Area2D) -> void:
	var interactable := area as InteractableArea2dComponent
	if interactable == null:
		return

	_active_interactable_components.erase(interactable)
	if interactable == _selected_interactable_component:
		_select(null if _active_interactable_components.is_empty() else _active_interactable_components.front())