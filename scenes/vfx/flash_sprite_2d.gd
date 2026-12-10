extends Sprite2D

func flash(start_duration: float = 0.2, end_duration: float = 0.2):
	var tween = create_tween()
	tween.tween_property(material, 'shader_parameter/Progress', 1.0, start_duration)
	tween.tween_property(material, 'shader_parameter/Progress', 0.0, end_duration)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
