class_name GroupRegisterer extends Node

@export var groups: Array[String] = []
@export var type_override: String = ""


func _enter_tree() -> void:
	register_parent()


func _exit_tree() -> void:
	unregister_parent()


func register_parent() -> void:
	var parent = get_parent()
	if not parent or parent.is_queued_for_deletion(): 
		return
	
	var type_name = type_override
	if type_name == "":
		type_name = get_best_class_name(parent)
		
	for group_name in groups:
		if not group_name.is_empty():
			GroupManager.register(parent, group_name, type_name)


func unregister_parent() -> void:
	var parent = get_parent()
	if not parent: return
	
	for group_name in groups:
		GroupManager.unregister(parent, group_name)


static func get_best_class_name(node: Node) -> String:
	var script = node.get_script()
	if script and script is GDScript:
		var global_name = script.get_global_name()
		if not global_name.is_empty():
			return global_name
	return node.get_class()
