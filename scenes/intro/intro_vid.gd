extends Control

@export var next_scene_path: String = "res://scenes/menu/main_menu.tscn"
@export var allow_skip: bool = true
@export var fade_out_duration: float = 0.5

@onready var video_player: VideoStreamPlayer = $VideoStreamPlayer

var _is_transitioning: bool = false

func _ready() -> void:
	video_player.finished.connect(_on_video_finished)
	video_player.play()

func _unhandled_input(event: InputEvent) -> void:
	if not allow_skip or _is_transitioning:
		return
		
	if (event is InputEventKey or event is InputEventMouseButton or event is InputEventScreenTouch) and event.is_pressed():
		video_player.stop()
		_on_video_finished()

func _on_video_finished() -> void:
	if _is_transitioning:
		return
	_is_transitioning = true
	
	var tween := create_tween()
	tween.tween_property(video_player, "modulate:a", 0.0, fade_out_duration)
	tween.tween_callback(_load_main_menu)

func _load_main_menu() -> void:
	get_tree().change_scene_to_file(next_scene_path)
