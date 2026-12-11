class_name FocusableComponent
extends Node

signal focusable_was_created(focusable: Node)

const FOCUSABLE_METHODS: Array[StringName] = [&"focus", &"unfocus", &"get_intended_parent"]
const FOCUSABLE_SIGNALS: Array[StringName] = [&"unfocused"]

@export var focusable_packed_scene: PackedScene
@export var focusable_parent: Node

var _focusable: Node


func _exit_tree():
	remove_focusable()


func focus(interactor_component: Node, interactable_component: Node) -> void:
	assert(focusable_packed_scene, "focusable packed scene not found!")
	if not is_instance_valid(_focusable) or _focusable.is_queued_for_deletion():
		_focusable = focusable_packed_scene.instantiate()
		var missing := Contract.missing(_focusable, FOCUSABLE_METHODS, FOCUSABLE_SIGNALS)
		assert(missing.is_empty(), "Focusable scene root is missing: %s" % ", ".join(missing))
		
		var intended_parent: Node = focusable_parent

		if not is_instance_valid(intended_parent):
			intended_parent = _focusable.get_intended_parent()
			
		if not is_instance_valid(intended_parent) and is_instance_valid(interactable_component.agent):
			intended_parent = interactable_component.agent.get_node_or_null("FocusableAnchor")
		
		if not is_instance_valid(intended_parent) and is_instance_valid(interactable_component.agent):
			intended_parent = interactable_component.agent
			
		assert(is_instance_valid(intended_parent), "FocusableComponent: Could not resolve a valid intended parent.")
			
		intended_parent.add_child(_focusable)
		_focusable.unfocused.connect(_on_focusable_unfocused)
		focusable_was_created.emit(_focusable)
		
	_focusable.focus(interactor_component, interactable_component)
	
	
func unfocus(interactor_component: Node, interactable_component: Node) -> void:
	if is_instance_valid(_focusable):
		_focusable.unfocus(interactor_component, interactable_component)


func remove_focusable() -> void:
	if not is_instance_valid(_focusable):
		return

	if _focusable.unfocused.is_connected(_on_focusable_unfocused):
		_focusable.unfocused.disconnect(_on_focusable_unfocused)

	var current_parent := _focusable.get_parent()
	if current_parent:
		current_parent.remove_child(_focusable)
		
	_focusable.queue_free()
	_focusable = null


func _on_focusable_unfocused() -> void:
	remove_focusable()