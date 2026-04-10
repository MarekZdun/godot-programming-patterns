@tool
extends EditorPlugin

const GROUP_MANAGER_PATH = "res://addons/group_manager/group_manager.gd"
const GROUP_MANAGER_AUTLOAD_NAME = "GroupManager"


func _enable_plugin() -> void:
	add_autoload_singleton(GROUP_MANAGER_AUTLOAD_NAME, GROUP_MANAGER_PATH)


func _disable_plugin() -> void:
	remove_autoload_singleton(GROUP_MANAGER_AUTLOAD_NAME)


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	pass


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	pass
