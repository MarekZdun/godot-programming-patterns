class_name BulletComponent
extends Area2D

@export var gun_stats: GunStats

var _hit_hurtboxes: Array[HurtboxComponent] = []


func _ready():
	area_entered.connect(_on_area_entered)


func get_attack() -> AttackUpdate:
	var attack := AttackUpdate.new()
	attack.attack_element = gun_stats.attack_element
	attack.attack_damage = gun_stats.damage_per_bullet
	attack.knockback_force = gun_stats.knockback_force
	attack.attack_position = global_position # Poprawka błędu z owner
	attack.stun_time = gun_stats.stun_time
	return attack
	
	
func _on_area_entered(other_area: Area2D) -> void:
	var hurtbox_component := other_area as HurtboxComponent
	if not hurtbox_component:
		return
		
	if hurtbox_component in _hit_hurtboxes:
		return
		
	_hit_hurtboxes.append(hurtbox_component)
	hurtbox_component.handle_bullet_collision(self)