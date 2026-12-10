extends Node2D

const MISS_RANGE = 0.5
const PERFECT_RANGE = 0.15
const GOOD_RANGE = 0.25
const OK_RANGE = 0.4

const RATING_PATH = preload("res://rating_sprite.tscn")

@onready var RatingLabel = $Rating
@onready var ScoreLabel = $Score
@onready var ComboLabel = $Combo

var score := 0
var combos := 0
#lane, beat, time length
#var sheet = [
	#[0,4,0],
	#[1,5,0],
	#
	#
	#
	#
	#[2],
	#[3]
#]

var notes = [
	[4, 5.5, 8, 12, 13.5, 16],
	[5, 6.5, 13, 14.5],
	[7, 15,],
	[7.5, 15.5]
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:

	queue_redraw()
	for i in 4:
		var lane = notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if note < $Conductor.beat - MISS_RANGE:
				print("miss")
				RatingSpriteSpawn("MISS",i)
				lane.pop_front()
				combos = 0
			else:
				break
	ComboLabel.text = str(combos)


func _draw() -> void:
	for i in 5:
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100 * i + 200, 720)
		draw_line(start, end, Color.WHITE)
		if i < 4:
			var label_pos = Vector2(100 * (i+0.5) + 200, 620 + 30)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER)
	
	var judge_start = Vector2(200, 620)
	var judge_end = Vector2(100 * 4 + 200, 620)
	draw_line(judge_start, judge_end, Color.WHITE)
	
	for i in 4:
		for note in notes[i]:
			var y = 620 + 100 * ($Conductor.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.WHITE, 5)
	
	draw_string(ThemeDB.fallback_font, Vector2(60, 60), "Score: " + str(score))


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed('1'):
		_handle_lane_press(0)
	elif event.is_action_pressed("2"):
		_handle_lane_press(1)
	elif event.is_action_pressed("3"):
		_handle_lane_press(2)
	elif event.is_action_pressed("4"):
		_handle_lane_press(3)


func _handle_lane_press(lane: int) -> void:
	var lane_notes = notes[lane]
	if lane_notes.is_empty():
		return
	
	var note = lane_notes[0]
	var timing = abs($Conductor.beat - note)
	
	if timing <= PERFECT_RANGE:
		print("PERFECT")
		RatingLabel.RatingText("PERFECT")
		lane_notes.pop_front()
		score += 100
		combos += 1
	elif timing <= GOOD_RANGE:
		print("GOOD")
		RatingLabel.RatingText("GOOD")
		lane_notes.pop_front()
		score += 50
		combos += 1
	elif timing <= OK_RANGE:
		print("OK")
		RatingLabel.RatingText("OK")
		lane_notes.pop_front()
		score += 25
		combos += 1
	ScoreLabel.text = str(score)

func RatingSpriteSpawn(Rating,Lane):
	if Rating == "MISS":
		var new_rating = RATING_PATH.instantiate()
		match Lane:
			0:
				new_rating.position = Vector2(250,620)
			1:
				new_rating.position = Vector2(350,620)
			2:
				new_rating.position = Vector2(450,620)
			3:
				new_rating.position = Vector2(550,620)
		add_child(new_rating)
