class_name GroupAware extends Node


func _enter_tree():
	register_in_groups()


func _exit_tree():
	unregister_from_groups()


func register_in_groups():
	# Do override:
	# GroupManager.register(self, "interactive", InteractiveObject)
	pass


func unregister_from_groups():
	# Do override:
	# GroupManager.unregister(self, "interactive")
	pass
	
	
func get_my_class_name() -> String:
	var script = get_script()
	if script and script is GDScript:
		return script.get_global_name()
	return ""
