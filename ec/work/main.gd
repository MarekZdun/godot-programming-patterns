extends Node
# NEW! https://www.reddit.com/r/godot/comments/1ahsajh/question_about_best_practice/
# COMPONENTS + STATE MACHINE
# actor's brain owns array of references to all components or all components are grouped under common node named "components"
# actor's brain has state machine
# each component emits events when important things happen
# actor's brain connects to above events
# actor's brain has the resources or dictionary composed of references to states or state's names, pointing to arrays of components
# in the on_enter method of the new state, it iterates over all components, checks if the current component is in the array, 
# and if so, calls the component's enable(true)/enable method; otherwise, it calls the enable(false)/disable method.
# actor's brain has the resources of conditions that has to be met to change from one state to another
var _bullet_start_pos: Vector2
var _bullet_start_rot: float

@onready var actor := $Actor
@onready var danger_zone = $DangerZone
@onready var health_display = $HealthDisplay
@onready var floor = $Floor
@onready var bullet: Bullet = $Bullet
@onready var hud = $HUD


func _ready():
	health_display.target = actor
	actor.health_component.health_changed.connect(func(health_update: HealthUpdate): health_display.label_text = "%s" % health_update.current_health)
	_bullet_start_pos = bullet.global_position
	_bullet_start_rot = bullet.global_rotation
	
	
func _unhandled_input(event):
	if event is InputEventKey and !event.is_echo():
		if event.is_pressed() and event.keycode == KEY_F:
			bullet.fire(_bullet_start_pos, _bullet_start_rot)
