extends Node
"""
GroupManager & Group System – Type-safe node grouping for Godot
(c) Pioneer Games
v 1.0

DESCRIPTION:
The Group System provides a robust, type-safe alternative to Godot's built-in group system. 
It allows you to organize nodes into named groups with enforced type constraints, 
making it ideal for gameplay systems that need to track, query, and operate on 
collections of objects (enemies, items, interactive objects, etc.).
Unlike Godot's native groups, this system offers:
	Type validation – ensure only expected node types join a group
	Rich API – filter, call methods, and query groups efficiently
	Lifecycle awareness – automatic registration via GroupAware base class
	Centralized management – all groups accessible through GroupManager
	
REQUIREMENTS:
	GroupManager must be added as an autoload (singleton)
	For auto-registration: nodes should inherit from GroupAware
	
CLASSES OVERVIEW:
GroupManager: Central registry – create, retrieve, and manage all groups
TypedGroup: Base class providing group name and ID
Group: Actual group container with members and type validation
GroupAware:	Base class for nodes that auto-register/unregister

SIGNALS:
GroupManager Signals:
	group_created(group_name: String, type_name: String) – emitted when a new group is created
Group Signals:
	member_added(member: Variant) – emitted when a member joins the group
	member_removed(member: Variant) – emitted when a member leaves the group
	
USAGE:
1. Setup GroupManager as Autoload:
	Project → Project Settings → Autoload
	Add "GroupManager.gd" with name "GroupManager"
	
2. Create a Group:
	var enemy_group = GroupManager.create_group("enemies", "Enemy")
	
3. Register Nodes Manually:
	GroupManager.register($Enemy, "enemies", "Enemy")
	
	# Check if node is in group
	if GroupManager.group_contains("enemies", $Enemy):
		print("Enemy is registered")
		
	# Unregister when done
	GroupManager.unregister($Enemy, "enemies")
	
4. Auto-Registration with GroupAware:
	# Enemy.gd
	extends GroupAware

	func register_in_groups():
		# Automatically called when node enters tree
		GroupManager.register(self, "enemies", "Enemy")
		GroupManager.register(self, "combatants", "Combatant")

	func unregister_from_groups():
		# Automatically called when node exits tree
		GroupManager.unregister(self, "enemies")
		GroupManager.unregister(self, "combatants")

5. Working with Groups:
	# Get a group
	var enemies = GroupManager.get_group("enemies")
	if enemies:
		# Get all members
		var all_enemies = enemies.get_all()
	    
		# Call a method on all members
		enemies.call_method("take_damage", [10])
	    
		# Filter members
		var alive = enemies.filter(func(e): return e.health > 0)
	    
		# Check size
		print("Enemy count: ", enemies.size())

6. Type Validation:
	# Create type-enforced group
	GroupManager.create_group("magic_items", "MagicItem")

	# Empty type string accepts any node
	GroupManager.create_group("misc", "")  # Accepts anything

7. Query Groups:
	# Get all group names
	var group_names = GroupManager.get_all_group_names()

	# Get groups by type
	var combat_groups = GroupManager.get_groups_by_type("Combatant")
	for group in combat_groups:
		print("Combat group: ", group.group_name, " has ", group.size(), " members")

	# Check if group exists
	if GroupManager.has_group("enemies"):
		print("Enemy group exists")

8. Clean Up Groups:
	# Remove all members but keep group
	GroupManager.clear_group("enemies")

	# Delete group entirely
	GroupManager.delete_group("enemies")

9. Debugging:
	# Print all groups to console
	GroupManager.print_all_groups()
"""
var _groups: Dictionary[String, Group] = {}

signal group_created(group_name: String, type_name: String)
signal member_registered(node: Node, group_name: String)
signal member_unregistered(node: Node, group_name: String)


func create_group(group_name: String, type_name: String) -> Group:
	if _groups.has(group_name):
		push_warning("Group %s already exists" % group_name)
		return _groups[group_name]
	
	var group = Group.new(group_name, type_name)
	_groups[group_name] = group
	group_created.emit(group_name, type_name)
	return group


func get_group(group_name: String) -> Group:
	return _groups.get(group_name, null)


func get_group_or_create(group_name: String, type_name: String) -> Group:
	var group = get_group(group_name)
	if not group:
		group = create_group(group_name, type_name)
	return group



func register(node: Node, group_name: String, type_name: String) -> bool:
	var group = get_group_or_create(group_name, type_name)
	var success = group.add(node)
	if success:
		if not node.tree_exiting.is_connected(_on_node_tree_exiting):
			node.tree_exiting.connect(_on_node_tree_exiting.bind(node))
		
		member_registered.emit(node, group_name)
	return success


func unregister(node: Node, group_name: String) -> bool:
	var group = get_group(group_name)
	if group and group.remove(node):
		member_unregistered.emit(node, group_name)
		return true
	return false


func has_group(group_name: String) -> bool:
	return _groups.has(group_name)


func get_all_group_names() -> Array:
	return _groups.keys()


func clear_group(group_name: String) -> void:
	var group = get_group(group_name)
	if group:
		for member in group.get_all():
			group.remove(member)


func delete_group(group_name: String) -> void:
	if _groups.has(group_name):
		clear_group(group_name)
		_groups.erase(group_name)


func get_group_type(group_name: String) -> String:
	var group = get_group(group_name)
	return group._expected_type_name if group else ""


func group_contains(group_name: String, node: Node) -> bool:
	var group = get_group(group_name)
	return group and group.has(node)


func get_all_groups() -> Array:
	return _groups.values()


func get_groups_by_type(type_name: String) -> Array:
	var result: Array = []
	for group in _groups.values():
		if group._expected_type_name == type_name:
			result.append(group)
	return result


func print_all_groups() -> void:
	print("=== Groups ===")
	for group_name in _groups.keys():
		var group = _groups[group_name]
		print("%s (%s): %d members" % [group_name, group._expected_type_name, group.size()])
		
		
func _on_node_tree_exiting(node: Node) -> void:
	for group_name in _groups.keys():
		if group_contains(group_name, node):
			unregister(node, group_name)
