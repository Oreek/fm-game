extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Dialogic.current_timeline != null:
		return
	else:
		Dialogic.start('chapter1-begin')
		get_viewport().set_input_as_handled()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
