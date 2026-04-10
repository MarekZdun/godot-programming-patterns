class_name TypedGroup extends RefCounted

#signal group_added(group_name: String)
#signal group_removed(group_name: String)

var group_name: String
var group_id: int


func _init(name: String):
	group_name = name
	group_id = name.hash()
