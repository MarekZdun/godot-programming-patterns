class_name Enemy1 extends Enemy

func register_in_groups():
	super.register_in_groups()
	GroupManager.register(self, "enemies_1", get_my_class_name())


func die():
	super.die()
	GroupManager.unregister(self, "enemies_1")


func alert_enemy():
	print("Enemy alerted! [overriding] %s" % self )


func alert_hostile():
	print("Hostile alerted! [overriding] %s" % self)
	
	
func alert_enemy_1():
	print("Enemy_1 alerted! %s" % self)
