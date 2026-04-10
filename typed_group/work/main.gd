extends Node2D

@onready var enemy: Enemy = %Enemy
@onready var enemy_1: Enemy = %Enemy1
@onready var enemy_2: Enemy = %Enemy2

func _ready() -> void:
	#GroupManager.register(enemy, "enemies", GroupRegisterer.get_best_class_name(enemy))
	#GroupManager.register(enemy, "hostiles", GroupRegisterer.get_best_class_name(enemy))
	#
	#GroupManager.register(enemy_1, "enemies", "Enemy")
	#GroupManager.register(enemy_1, "enemies_1", GroupRegisterer.get_best_class_name(enemy_1))
	
	GroupManager.print_all_groups()
	print()
	alert_all_enemies()
	alert_all_hostiles()
	alert_all_enemies_1()
	
	#print(GroupManager.has_group("enemies"))
	#print(GroupManager.get_all_group_names())
	#print(GroupManager.get_all_groups())
	#print(GroupManager.get_groups_by_type("Enemy"))
	
	var enemies = GroupManager.get_group("enemies")
	if enemies:
		#print(enemies.is_empty())
		#print(enemies.size())
		#print(enemies.get_all())
		#print(enemies.filter(func(member: Enemy) -> bool:
			#return member.life <= 50))
		pass
	
	var enemies_1 = GroupManager.get_group("enemies_1")
	if enemies_1:
		#GroupManager.clear_group("enemies_1")
		#GroupManager.delete_group("enemies_1")
		#print(GroupManager.has_group("enemies_1"))
		#print(GroupManager.get_group_type("enemies_1"))
		#print(GroupManager.group_contains("enemies_1", enemy_1))
		
		#print(enemies_1.is_empty())
		#print(enemies_1.size())
		#print(enemies_1.has(enemy_2))
		#print(enemies_1.get_all())
		#print(enemies_1.filter(func(member: Enemy) -> bool:
			#return member.life < 50))
		pass
	pass
	
	
func alert_all_enemies():
	var enemies = GroupManager.get_group("enemies")
	if enemies:
		enemies.call_method("alert_enemy")
	else:
		print("No enemies group")
		
		
func alert_all_hostiles():
	var hostiles = GroupManager.get_group("hostiles")
	if hostiles:
		hostiles.call_method("alert_hostile")
	else:
		print("No hostiles group")
		
		
func alert_all_enemies_1():
	var enemies_1 = GroupManager.get_group("enemies_1")
	if enemies_1:
		enemies_1.call_method("alert_enemy_1")
	else:
		print("No enemies_1 group")
