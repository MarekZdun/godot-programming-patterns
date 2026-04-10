class_name Enemy extends Node2D

@export var life: int = 100


func die():
	queue_free()


func alert_enemy():
	print("Enemy alerted! %s" % self)
	
	
func alert_hostile():
	print("Hostile alerted! %s" % self)
