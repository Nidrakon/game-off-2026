@tool
extends Area2D
## Ausgang eines Levels (Doku 2.9): Schiebetuer mit blinkendem Pfeil nach
## oben (das naechste Level liegt eine Etage hoeher). Laeuft der Professor
## hinein, geht die Tuer auf, er verschwindet darin und das naechste Level
## aus data/level_order.tres wird geladen.
## Der Node liegt unten in der Mitte der Tuer (auf den Boden stellen).

## Wird gesendet, wenn der Professor durch den Ausgang geht.
signal entered_exit

## Optional: statt des naechsten Levels aus der Reihenfolge diese Szene
## laden (z. B. fuer Abzweigungen oder Tests). Leer = Reihenfolge.
@export_file("*.tscn") var target_level := ""

const TEXTURE := preload("res://graphics/sprites/objects/object_level_exit_placeholder.png")
const SIZE := Vector2(32, 64)
## Ausloesebereich: Mitte der Tuer, etwas schmaler als die Oeffnung.
const TRIGGER_SIZE := Vector2(12, 48)
## Blinktakt des Pfeils (Sekunden).
const BLINK_TIME := 0.4
# Farben aus der Palette: Pfeil hell und dunkel.
const COLOR_ARROW := Color("1ebc73")
const COLOR_ARROW_DARK := Color("165a4c")
## Leuchtschild "EXIT" ueber der Tuer (seit v0.84), damit man den Ausgang
## nicht mit dem kaputten Fahrstuhl verwechselt. Buchstaben 3 x 5 Pixel,
## doppelt gross gemalt (scharf, nur Palettenfarben).
const SIGN_SCALE := 2.0
const SIGN_LETTERS := ["111100110100111", "101101010101101", "111010010010111", "111010010010010"]
const COLOR_SIGN_BACK := Color("2e222f")
const COLOR_SIGN_EDGE := Color("625565")

var _used := false
var _blink_left := BLINK_TIME
var _blink_on := true


func _ready() -> void:
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = TRIGGER_SIZE
	shape.shape = rect
	shape.position = Vector2(0, -TRIGGER_SIZE.y * 0.5)
	add_child(shape)
	if Engine.is_editor_hint():
		return
	body_entered.connect(_on_body_entered)


## Ist der Professor schon hindurchgegangen?
func is_used() -> bool:
	return _used


func _on_body_entered(body: Node2D) -> void:
	if _used or not body.is_in_group("player") or body.is_dead:
		return
	_used = true
	queue_redraw()
	body.leave_level()
	Sound.play("exit_door")
	entered_exit.emit()
	if target_level != "":
		LevelFlow.go_to(target_level)
	else:
		LevelFlow.go_to_next()


func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	_blink_left -= delta
	if _blink_left <= 0.0:
		_blink_left = BLINK_TIME
		_blink_on = not _blink_on
		queue_redraw()


func _draw() -> void:
	var frame := 1 if _used else 0
	draw_texture_rect_region(TEXTURE, Rect2(-SIZE.x * 0.5, -SIZE.y, SIZE.x, SIZE.y), Rect2(frame * SIZE.x, 0, SIZE.x, SIZE.y))
	# Pfeil nach oben im Lampenfeld (Mitte bei x = 0, y = -57)
	var color := COLOR_ARROW if (_blink_on or _used or Engine.is_editor_hint()) else COLOR_ARROW_DARK
	draw_rect(Rect2(-1, -60, 2, 1), color)
	draw_rect(Rect2(-2, -59, 4, 1), color)
	draw_rect(Rect2(-3, -58, 6, 1), color)
	draw_rect(Rect2(-1, -57, 2, 3), color)
	_draw_sign()


## Leuchtschild "EXIT" mittig ueber der Tuer.
func _draw_sign() -> void:
	var letter_w := 3.0 * SIGN_SCALE
	var gap := SIGN_SCALE
	var text_w := SIGN_LETTERS.size() * letter_w + (SIGN_LETTERS.size() - 1) * gap
	var text_h := 5.0 * SIGN_SCALE
	var pad := 2.0
	var box := Rect2(-floorf(text_w * 0.5) - pad - 1, -SIZE.y - 4 - text_h - pad * 2 - 2, text_w + pad * 2 + 2, text_h + pad * 2 + 2)
	draw_rect(box, COLOR_SIGN_EDGE)
	draw_rect(box.grow(-1), COLOR_SIGN_BACK)
	var x := box.position.x + 1 + pad
	var y := box.position.y + 1 + pad
	for letter in SIGN_LETTERS:
		for i in 15:
			if letter[i] == "1":
				draw_rect(Rect2(x + (i % 3) * SIGN_SCALE, y + (i / 3) * SIGN_SCALE, SIGN_SCALE, SIGN_SCALE), COLOR_ARROW)
		x += letter_w + gap
