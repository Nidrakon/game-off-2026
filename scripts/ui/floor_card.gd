class_name FloorCard
extends Control
## Etagenanzeige beim Levelwechsel (Doku 2.9, seit v0.84): erscheint auf dem
## dunklen Bild zwischen zwei Leveln. Zeigt die Etage des neuen Levels
## ("FLOOR B8"), wie weit es noch bis zur Pizza ist, und fuer das gerade
## geschaffte Level, wie viele Klone es gekostet hat.
## Etagen: Das erste Level der Reihenfolge liegt am tiefsten (B = Anzahl der
## Level), das letzte auf B1; die Pizza wartet im Erdgeschoss.
## Texte in dialogues/floors.json, nur Palettenfarben.

const TEXT_FILE := "floors"
const COLOR_TITLE := Color("f9c22b")
const COLOR_TEXT := Color("c7dcd0")
const COLOR_DIM := Color("9babb2")

var _cleared: Label
var _title: Label
var _pizza: Label


func _init() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 10)
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(box)
	_cleared = _make_label(box, 16, COLOR_DIM)
	_title = _make_label(box, 40, COLOR_TITLE)
	_pizza = _make_label(box, 18, COLOR_TEXT)
	visible = false


func _make_label(parent: Node, size: int, color: Color) -> Label:
	var label := Label.new()
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	parent.add_child(label)
	return label


## Etage (Zahl hinter dem B) eines Levels: index 0 = tiefste Etage.
static func floor_of(index: int, level_count: int) -> int:
	return level_count - index


## Texte setzen. "floor_number" = Etage des neuen Levels; "cleared_floor" =
## Etage des geschafften Levels (0 = keins, z. B. Spielbeginn), "clones" =
## Klone, die es gekostet hat.
func setup(floor_number: int, cleared_floor := 0, clones := 0) -> void:
	_title.text = GameTexts.get_text(TEXT_FILE, "floor_title").replace("{n}", str(floor_number))
	if floor_number == 1:
		_pizza.text = GameTexts.get_text(TEXT_FILE, "floor_pizza_one")
	else:
		_pizza.text = GameTexts.get_text(TEXT_FILE, "floor_pizza").replace("{n}", str(floor_number))
	_cleared.visible = cleared_floor > 0
	if cleared_floor > 0:
		var id := "floor_cleared_flawless" if clones == 0 else "floor_cleared"
		_cleared.text = GameTexts.get_text(TEXT_FILE, id).replace("{n}", str(cleared_floor)).replace("{c}", str(clones))


## Texte zum Pruefen (Tests).
func get_lines() -> PackedStringArray:
	return PackedStringArray([_cleared.text if _cleared.visible else "", _title.text, _pizza.text])
