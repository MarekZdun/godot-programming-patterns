extends Node

var _groups: Dictionary = {}  # name -> Group

signal group_created(group_name: String, type_name: String)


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
	return group.add(node)


func unregister(node: Node, group_name: String) -> bool:
	var group = get_group(group_name)
	return group and group.remove(node)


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
