class_name Group extends TypedGroup

var _members: Array = []
var _member_set: Dictionary[Node, bool] = {}
var _expected_type_name: String

signal member_added(member: Variant)
signal member_removed(member: Variant)


func _init(name: String, expected_type_name: String):
	super(name)
	_expected_type_name = expected_type_name


func add(member: Variant) -> bool:
	if not _validate_type(member):
		return false
		
	if _member_set.has(member):
		return false
		
	_members.append(member)
	_member_set[member] = true
	member_added.emit(member)
	return true


func remove(member: Variant) -> bool:
	if not _member_set.has(member):
		return false
		
	_members.erase(member)
	_member_set.erase(member)
	member_removed.emit(member)
	return true


func has(member: Variant) -> bool:
	return _member_set.has(member)


func get_all() -> Array:
	return _members.duplicate()


func call_method(method: String, args: Array = []):
	for i in range(_members.size() - 1, -1, -1):
		var member = _members[i]
		if member.has_method(method):
			member.callv(method, args)
		else:
			push_warning("%s doesn't have method %s" % [member, method])


func filter(predicate: Callable) -> Array:
	var result: Array = []
	for member in _members:
		if predicate.call(member):
			result.append(member)
	return result


func size() -> int:
	return _members.size()


func is_empty() -> bool:
	return _members.is_empty()
	
	
func _validate_type(member: Variant) -> bool:
	if not _matches_expected_type(member):
		push_error("Cannot add %s to group %s: expected type %s" % [member, group_name, _expected_type_name])
		return false
	
	return true


func _matches_expected_type(member: Variant) -> bool:
	if _expected_type_name.is_empty():
		return true
	
	if not (member is Object):
		return false
	
	var obj := member as Object
	
	if obj.is_class(_expected_type_name):
		return true
	
	var script: GDScript = obj.get_script()
	if script:
		var current: Script = script
		while current:
			if current.get_global_name() == _expected_type_name:
				return true
			current = current.get_base_script()
	
	return false
