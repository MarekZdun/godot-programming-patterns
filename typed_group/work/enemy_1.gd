class_name Enemy1 extends Enemy


func alert_enemy():
	print("Enemy alerted! [overriding] %s" % self )


func alert_hostile():
	print("Hostile alerted! [overriding] %s" % self)
	
	
func alert_enemy_1():
	print("Enemy_1 alerted! %s" % self)
