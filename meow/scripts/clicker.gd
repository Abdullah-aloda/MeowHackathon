class_name Clicker
extends Control

@export var label : Label

var meow_sound : AudioStreamPlayer2D      # normal click sound (MeowClick)
var sound67 : AudioStreamPlayer2D         # special 67 sound
var label67 : Label                       # special 67 label

var meow : int = 0
var click_value : int = 1
var auto_unlocked : bool = false

var auto_timer : Timer
var cat_button : Button

func _ready() -> void:
	# Main label
	label = $Label

	# Sounds
	meow_sound = $MeowClick       # normal click sound
	sound67 = $"67mp3"             # special 67 sound

	# Special label
	label67 = $"67"
	label67.visible = false

	# Timer and cat button
	auto_timer = $AutoTimer
	cat_button = $Button

	update_label_text()


func create_meow() -> void:
	meow += click_value
	meow_sound.play()
	animate_button()
	update_label_text()


func update_label_text() -> void:
	label.text = "Meow Counter: %s" % meow

	# Special 67 event
	if meow == 67:
		label67.visible = true
		sound67.play()
	else:
		label67.visible = false


func _on_button_pressed() -> void:
	# Cat button clicked
	create_meow()


func _on_upgrade_pressed() -> void:
	# Double-click upgrade, costs 100
	if meow >= 100:
		meow -= 100
		click_value *= 2
		update_label_text()


func _on_autoclick_pressed() -> void:
	# Auto-click upgrade, costs 200
	if not auto_unlocked and meow >= 200:
		meow -= 200
		auto_unlocked = true
		auto_timer.start()      # starts 1-second looping timer (check AutoTimer wait_time)
		update_label_text()


func _on_auto_timer_timeout() -> void:
	# Called every second by AutoTimer
	if auto_unlocked:
		# auto-click without animating the button (optional)
		meow += click_value
		meow_sound.play()
		update_label_text()


func animate_button() -> void:
	var tween = create_tween()
	tween.tween_property(cat_button, "scale", Vector2(1.1, 1.1), 0.1)
	tween.tween_property(cat_button, "scale", Vector2(1, 1), 0.1)
