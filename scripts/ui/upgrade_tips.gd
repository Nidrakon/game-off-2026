class_name UpgradeTips
extends Control
## Hinweise auf neue Steuerelemente im Bedienfeld des Time Shifters (seit
## v0.86, Wunsch des Nutzers): Nach einem Upgrade zeigt ein gelber Kasten mit
## blinkendem Pfeil auf das neue Element (Zeitregler, Oszilloskop-Cursor,
## Drehknopf). Er bleibt, bis das Element das erste Mal benutzt wurde:
## - Time Shifter: Zeitstufe zum ersten Mal auf "langsam"
## - Schnell: Zeitstufe zum ersten Mal auf "schnell"
## - Form: Cursor zum ersten Mal bewegt (Streckung der Blase aendert sich)
## - Radius: Drehknopf zum ersten Mal gedreht
## Erledigte Hinweise stehen als Fortschrittsmarke "tip_done_<kennung>" im
## Spielstand. Texte in dialogues/upgrades.json ("tip_<kennung>").
## Liegt im Node "Controls" des Bedienfelds (gleiche Koordinaten).

const TIPS := [
	{"upgrade": TimeShifterUpgrades.Upgrade.TIME_SHIFTER, "node": "Gauge", "id": "upgrade_time_shifter"},
	{"upgrade": TimeShifterUpgrades.Upgrade.FAST, "node": "Gauge", "id": "upgrade_fast"},
	{"upgrade": TimeShifterUpgrades.Upgrade.SHAPE, "node": "Oscilloscope", "id": "upgrade_shape"},
	{"upgrade": TimeShifterUpgrades.Upgrade.RADIUS, "node": "RadiusKnob", "id": "upgrade_radius"},
]
const FONT_SIZE := 12
const PAD := Vector2(6, 3)
## Abstand Kasten -> Steuerelement (Platz fuer den Pfeil).
const ARROW := 8.0
const BLINK_TIME := 0.4
# Farben aus der Palette.
const COLOR_BOX := Color("f9c22b")
const COLOR_EDGE := Color("2e222f")
const COLOR_TEXT := Color("2e222f")

var _blink := 0.0
var _baseline := false
var _last_radius := 0.0
var _last_stretch := Vector2.ZERO


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_preset(Control.PRESET_FULL_RECT)


## Kennungen der Hinweise, die gerade angezeigt werden sollen.
func get_pending() -> Array:
	var result := []
	for tip in TIPS:
		if _is_pending(tip):
			result.append(tip.id)
	return result


func _is_pending(tip: Dictionary) -> bool:
	var upgrades := get_node_or_null("/root/Upgrades")
	var save := get_node_or_null("/root/SaveGame")
	if upgrades == null or save == null:
		return false
	return upgrades.has(tip.upgrade) and not save.has_flag("tip_done_" + tip.id)


## Hinweis als erledigt merken.
func mark_done(id: String) -> void:
	var save := get_node_or_null("/root/SaveGame")
	if save and not save.has_flag("tip_done_" + id):
		save.set_flag("tip_done_" + id)
		queue_redraw()


func _notification(what: int) -> void:
	if what == NOTIFICATION_VISIBILITY_CHANGED:
		_baseline = false


func _process(delta: float) -> void:
	if not is_visible_in_tree():
		return
	var bubble := get_tree().get_first_node_in_group(TimeBubble.GROUP) as TimeBubble
	if bubble == null:
		return
	# Nur Bedienung bei offenem Bedienfeld zaehlt (Ausgangswerte beim Oeffnen).
	if not _baseline:
		_baseline = true
		_last_radius = bubble.radius
		_last_stretch = bubble.stretch
	if bubble.stage == TimeBubble.Stage.SLOW:
		mark_done("upgrade_time_shifter")
	elif bubble.stage == TimeBubble.Stage.FAST:
		mark_done("upgrade_fast")
	if not is_equal_approx(bubble.radius, _last_radius):
		mark_done("upgrade_radius")
	if not bubble.stretch.is_equal_approx(_last_stretch):
		mark_done("upgrade_shape")
	_last_radius = bubble.radius
	_last_stretch = bubble.stretch
	_blink += delta
	queue_redraw()


func _draw() -> void:
	var font := ThemeDB.fallback_font
	# Immer nur ein Hinweis auf einmal (der erste offene), sonst ueberlappen
	# die Kaesten; ist er erledigt, kommt der naechste.
	for tip in TIPS:
		if not _is_pending(tip):
			continue
		var target := get_parent().get_node_or_null(String(tip.node)) as Control
		if target == null:
			continue
		var text := GameTexts.get_text("upgrades", "tip_" + tip.id)
		var text_size := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE)
		var box_size := (text_size + PAD * 2.0).ceil()
		var rect := Rect2(target.position, target.size)
		# Kasten ueber dem Steuerelement, mittig; Pfeil zeigt nach unten.
		var tip_point := Vector2(rect.get_center().x, rect.position.y - 2.0).round()
		var box := Rect2(Vector2(tip_point.x - floorf(box_size.x * 0.5), tip_point.y - ARROW - box_size.y), box_size)
		draw_rect(box.grow(1), COLOR_EDGE)
		draw_rect(box, COLOR_BOX)
		draw_string(font, box.position + Vector2(PAD.x, PAD.y + text_size.y - 3.0), text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, COLOR_TEXT)
		# Blinkender Pfeil
		if int(_blink / BLINK_TIME) % 2 == 0:
			for i in int(ARROW) - 1:
				var half := (ARROW - 2.0 - i) * 0.6
				draw_rect(Rect2(tip_point.x - half - 1, box.end.y + 1 + i, half * 2.0 + 2.0, 1), COLOR_EDGE)
				if half > 0.5:
					draw_rect(Rect2(tip_point.x - half, box.end.y + 1 + i, half * 2.0, 1), COLOR_BOX)
		break
