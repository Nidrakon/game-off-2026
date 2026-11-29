extends Control
## Zeitregler im Bedienfeld, gestaltet wie eine Tankanzeige: drei feste
## Stufen (links langsam, Mitte normal, rechts schnell). Mit der Maus auf
## einen Bereich klicken oder die Nadel ziehen, um die Stufe zu waehlen.
## Solange "schnell" nicht freigeschaltet ist (Upgrade FAST), fehlt dessen
## Bogenstueck; ueber dem Symbol sitzt eine kleine verschraubte Platte.
## Gezeichnet im Code, nur Farben der Palette (Doku 1.7).

const ICONS := preload("res://graphics/ui/ui_time_stage_icons.png")

## Masse bei der urspruenglichen Groesse 224 x 144 (Pixel, bezogen auf die
## linke obere Ecke). Bei anderer Groesse wird alles mitskaliert (siehe
## _layout), damit der Regler z. B. in das Fenster des Gehaeusebilds passt.
const BASE_SIZE := Vector2(224, 144)
const BASE_PIVOT_FROM_BOTTOM := 32.0
const BASE_ARC_RADIUS := 60.0
const BASE_ARC_WIDTH := 10.0
const BASE_ICON_RADIUS := 84.0
const BASE_NEEDLE_LENGTH := 54.0
## Wie schnell die Nadel zur neuen Stufe schwenkt (Grad pro Sekunde).
const NEEDLE_SPEED := 720.0
## Winkel der Nadel je Stufe in Grad (270 = senkrecht nach oben).
const STAGE_ANGLES := [210.0, 270.0, 330.0]

# Farben aus der Palette.
const COLOR_OUTLINE := Color("2e222f")
const COLOR_BODY := Color("9babb2")
const COLOR_LIGHT := Color("c7dcd0")
const COLOR_SHADOW := Color("7f708a")
const COLOR_FACE := Color("3e3546")
const COLOR_NEEDLE := Color("e83b3b")
## Farbe je Stufe: hell = gewaehlt, dunkel = nicht gewaehlt.
const STAGE_BRIGHT := [Color("4d9be6"), Color("c7dcd0"), Color("fb6b1d")]
const STAGE_DIM := [Color("484a77"), Color("7f708a"), Color("9e4539")]

## Eigenes Gehaeuse und Anzeigefenster zeichnen. Aus, wenn das Bedienfeld
## ein Gehaeusebild hat und dessen Fenster schon zu sehen ist.
@export var draw_frame := true

var _bubble: TimeBubble
var _needle_angle := 270.0
var _dragging := false

# Aktuelle Masse (aus der Groesse berechnet, siehe _layout).
var _pivot := Vector2(112, 112)
var _arc_radius := BASE_ARC_RADIUS
var _arc_width := BASE_ARC_WIDTH
var _icon_radius := BASE_ICON_RADIUS
var _needle_length := BASE_NEEDLE_LENGTH
var _hub := 6.0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	resized.connect(_layout)
	_layout()


## Skaliert die Masse auf die aktuelle Groesse; die Symbole bleiben 16 x 16.
## Massgeblich ist das Anzeigefenster: mit eigenem Gehaeuse 10 px Rand
## ringsum, ohne Gehaeuse der ganze Node.
func _layout() -> void:
	var margin := 10.0 if draw_frame else 0.0
	var area := Rect2(Vector2(margin, margin), size - Vector2(margin, margin) * 2.0)
	var base := BASE_SIZE - Vector2(20, 20)
	var k := minf(area.size.x / base.x, area.size.y / base.y)
	_pivot = Vector2(roundf(area.get_center().x), roundf(area.end.y - (BASE_PIVOT_FROM_BOTTOM - 10.0) * k))
	_arc_radius = roundf(BASE_ARC_RADIUS * k)
	_arc_width = maxf(2.0, roundf(BASE_ARC_WIDTH * k))
	_icon_radius = roundf(BASE_ICON_RADIUS * k)
	_needle_length = roundf(BASE_NEEDLE_LENGTH * k)
	_hub = maxf(3.0, roundf(6.0 * k))


func _process(delta: float) -> void:
	var bubble := _find_bubble()
	if bubble == null:
		return
	var target: float = STAGE_ANGLES[bubble.stage]
	if not is_equal_approx(_needle_angle, target):
		_needle_angle = move_toward(_needle_angle, target, NEEDLE_SPEED * delta)
	queue_redraw()


func _gui_input(event: InputEvent) -> void:
	var button := event as InputEventMouseButton
	if button and button.button_index == MOUSE_BUTTON_LEFT:
		_dragging = button.pressed
		if button.pressed:
			_select_at(button.position)
		accept_event()
	elif event is InputEventMouseMotion and _dragging:
		_select_at((event as InputEventMouseMotion).position)
		accept_event()


## Waehlt die Stufe, in deren Richtung die Maus vom Drehpunkt aus zeigt.
func _select_at(local_position: Vector2) -> void:
	var bubble := _find_bubble()
	if bubble == null:
		return
	var offset := local_position - _pivot
	var degrees := fposmod(rad_to_deg(offset.angle()), 360.0)
	# Unterhalb des Drehpunkts: links = langsam, rechts = schnell.
	if offset.y > 0.0:
		degrees = 180.0 if offset.x < 0.0 else 360.0
	if degrees < 240.0:
		bubble.stage = TimeBubble.Stage.SLOW
	elif degrees < 300.0:
		bubble.stage = TimeBubble.Stage.NORMAL
	else:
		bubble.stage = TimeBubble.Stage.FAST


func _find_bubble() -> TimeBubble:
	if not is_instance_valid(_bubble):
		_bubble = get_tree().get_first_node_in_group(TimeBubble.GROUP) as TimeBubble
	return _bubble


func _draw() -> void:
	if draw_frame:
		var rect := Rect2(Vector2.ZERO, size)
		# Gehaeuse mit Umriss, Lichtkante oben/links und Schatten unten/rechts.
		draw_rect(rect, COLOR_OUTLINE)
		draw_rect(rect.grow(-2), COLOR_SHADOW)
		draw_rect(Rect2(2, 2, size.x - 6, size.y - 6), COLOR_LIGHT)
		draw_rect(Rect2(4, 4, size.x - 8, size.y - 8), COLOR_BODY)
		# Anzeigefenster
		var face := Rect2(10, 10, size.x - 20, size.y - 20)
		draw_rect(face, COLOR_OUTLINE)
		draw_rect(face.grow(-1), COLOR_FACE)

	var selected := -1
	var bubble := _find_bubble()
	if bubble:
		selected = bubble.stage
	for i in 3:
		if bubble and not bubble.is_stage_unlocked(i):
			_draw_cover(i)
			continue
		var color: Color = STAGE_BRIGHT[i] if i == selected else STAGE_DIM[i]
		# Bogenstueck je Stufe (je 60 Grad, mit kleiner Luecke dazwischen).
		var start := deg_to_rad(180.0 + i * 60.0 + 2.0)
		var end := deg_to_rad(180.0 + (i + 1) * 60.0 - 2.0)
		draw_arc(_pivot, _arc_radius, start, end, 24, color, _arc_width, false)
		# Symbol der Stufe aussen am Bogen
		var dir := Vector2.from_angle(deg_to_rad(STAGE_ANGLES[i]))
		var icon_center := (_pivot + dir * _icon_radius).round()
		draw_texture_rect_region(ICONS, Rect2(icon_center - Vector2(8, 8), Vector2(16, 16)),
				Rect2(i * 16, 0, 16, 16), color)

	# Nadel und Drehpunkt
	var tip := _pivot + Vector2.from_angle(deg_to_rad(_needle_angle)) * _needle_length
	draw_line(_pivot, tip, COLOR_NEEDLE, 2.0, false)
	draw_circle(_pivot, _hub, COLOR_OUTLINE, true, -1.0, false)
	draw_circle(_pivot, roundf(_hub * 0.5), COLOR_BODY, true, -1.0, false)


## Abdeckplatte fuer eine noch gesperrte Stufe: Platte mit zwei Schrauben
## ueber dem Symbol, das Bogenstueck bleibt leer (nur eine dunkle Rille).
func _draw_cover(i: int) -> void:
	var start := deg_to_rad(180.0 + i * 60.0 + 2.0)
	var end := deg_to_rad(180.0 + (i + 1) * 60.0 - 2.0)
	draw_arc(_pivot, _arc_radius, start, end, 24, COLOR_OUTLINE, _arc_width, false)
	var dir := Vector2.from_angle(deg_to_rad(STAGE_ANGLES[i]))
	var center := (_pivot + dir * _icon_radius).round()
	var plate := Rect2(center - Vector2(10, 7), Vector2(20, 14))
	draw_rect(plate, COLOR_OUTLINE)
	draw_rect(plate.grow(-1), COLOR_SHADOW)
	draw_rect(Rect2(plate.position + Vector2(1, 1), plate.size - Vector2(3, 3)), COLOR_BODY)
	for x in [plate.position.x + 3, plate.end.x - 5]:
		draw_rect(Rect2(x, center.y - 1, 2, 2), COLOR_OUTLINE)
