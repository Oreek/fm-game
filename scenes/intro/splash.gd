extends Control

@export var next_scene_path: String = "res://scenes/intro/intro_vid.tscn"
@export var fade_in_duration: float = 1.0
@export var pause_duration: float = 1.5
@export var fade_out_duration: float = 1.0
@export var allow_skip: bool = true

@onready var logo: TextureRect = $Logo

var _tween: Tween

func _ready() -> void:
	logo.modulate.a = 0.0
	_play_splash()

func _play_splash() -> void:
	_tween = create_tween()
	
	_tween.tween_property(logo, "modulate:a", 1.0, fade_in_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	_tween.tween_interval(pause_duration)
	
	_tween.tween_property(logo, "modulate:a", 0.0, fade_out_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	
	_tween.tween_callback(_load_next_scene)

func _unhandled_input(event: InputEvent) -> void:
	if not allow_skip:
		return
		
	if (event is InputEventKey or event is InputEventMouseButton or event is InputEventScreenTouch) and event.is_pressed():
		if _tween and _tween.is_valid():
			_tween.kill()
		_load_next_scene()

func _load_next_scene() -> void:
	get_tree().change_scene_to_file(next_scene_path)
