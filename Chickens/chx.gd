@tool
class_name Chx
extends CharacterBody2D

signal state_changed(old_state:State, new_state:State)
signal egg_laid(at: Vector2, mother:ChxData)
signal hunger_critical(chicken:Chx)
signal period_change(current_state:State)

enum State{IDLE,WANDER,PECK,SLEEP,BREED}

@export var ticks:int = 50000

@export var data:ChxData:
	set(value):
		data = value
		_apply_data()
		
## Keyed by AnimationPlayer:0 = standing, 1 = pecking
@export_range(0,1) var pose: int = 0:
	set(value):
		pose=value
		_apply_data()
	
@onready var _sprite:Sprite2D = %Sprite2D
@onready var _anim: AnimationPlayer = %AnimationPlayer
@onready var _timer: Timer = %BehaviorTimer

var state:State = State.IDLE

func _ready() -> void:
	_apply_data()
	if Engine.is_editor_hint():
		return
	GameClock.period_change.connect(_on_period_changed)
	_timer.timeout.connect(_choose_next_action)
	_enter_state(State.IDLE)
	
func _update_frame() -> void:
	if is_node_ready() and data:
		_sprite.frame = data.color * 2 + pose

func _apply_data() -> void:
	if is_node_ready() and data:
		position = data.position
		_update_frame()
		
func _enter_state(new_state:State) -> void:
	var old := state
	state = new_state
	match new_state:
		State.IDLE: _anim.play(&"idle")
		State.PECK: _anim.play(&"peck")
		State.WANDER: _anim.play(&"walk")
		State.SLEEP: _anim.lay(&"sleep")
	_timer.start(randf_range(2.0,6.0))
	state_changed.emit(old, new_state)
	
func _on_period_changed(seconds:int) -> void:
	_choose_next_action()


func _process(delta):
	if delta % ticks:
		emit_signal("period_change")

func _choose_next_action() -> void:
	if state == State.SLEEP:
		return
	_enter_state([State.IDLE, State.WANDER, State.PECK].pick_random())
