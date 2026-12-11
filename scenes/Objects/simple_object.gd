@tool
extends StaticBody2D

@export_range(0, 3, 1) var size: int:
	set(value):
		size = value
		_update_appearance()

@export_enum('Bush', 'Rock') var style: int:
	set(value):
		style = value
		_update_appearance()

@export var random: bool
@export_tool_button('Randomize', "Callable") var randomizer = randomize


func _ready() -> void:
	if random:
		randomize()
	else:
		_update_appearance()


func randomize() -> void:
	size = randi_range(0, $Sprite2D.hframes - 1)
	style = [0, 1].pick_random()


func _update_appearance() -> void:
	var sprite := get_node_or_null("Sprite2D")
	var collision := get_node_or_null("CollisionShape2D")
	if not sprite or not collision:
		return
	sprite.frame_coords = Vector2i(size, style)
	collision.disabled = size < 2
	z_index = -1 if size < 2 else 0
