class_name Enemy extends GroupAware

@export var life: int = 100


func register_in_groups():
	GroupManager.register(self, "enemies", get_my_class_name())
	GroupManager.register(self, "hostiles", get_my_class_name())


func die():
	GroupManager.unregister(self, "enemies")
	GroupManager.unregister(self, "hostiles")
	queue_free()


func alert_enemy():
	print("Enemy alerted! %s" % self)
	
	
func alert_hostile():
	print("Hostile alerted! %s" % self)
