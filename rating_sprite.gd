extends AnimatedSprite2D

var tween = create_tween()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tween.tween_property($".","modulate",Color(1.0, 1.0, 1.0, 0.0),0.5)
	tween.tween_property($".","position",Vector2(position.x,position.y-250),0.5).set_trans(Tween.TRANS_BOUNCE)
	await tween.finished
	queue_free()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
