extends Control

@export var next_scene_path: String = "res://scenes/ch1/ch1_begin.tscn"
@export var fade_out_duration: float = 0.5
var _is_transitioning: bool = false
@onready var video_player: VideoStreamPlayer = $VideoStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	if _is_transitioning:
		return
	_is_transitioning = true

	var tween := create_tween()
	tween.tween_property(video_player, "modulate:a", 0.0, fade_out_duration)
	tween.tween_property($HBoxContainer, "modulate:a", 0.0, fade_out_duration)
	tween.tween_property($Logo, "modulate:a", 0.0, fade_out_duration)
	tween.tween_callback(_start_game)
	

func _start_game() -> void:
	get_tree().change_scene_to_file(next_scene_path)
