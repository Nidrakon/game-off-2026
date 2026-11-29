class_name SpeechBubble
extends Node2D
## Sprechblase ueber einer Figur (Doku 2.8): leicht durchscheinender weisser
## Kasten mit Umriss und Spitze nach unten, Text aus dialogues/speech.json. Haengt an der Figur
## (folgt ihr) und verschwindet nach einer Zeit, die sich nach der Textlaenge
## richtet (data/speech_settings.tres). Das Spiel laeuft dabei weiter. Die
## Sprueche des Professors steuert scripts/player/professor_quips.gd.
## Nur Palettenfarben; die Flaeche ist halbtransparent (Ausnahme in Doku 1.7,
## Deckkraft bubble_fill_alpha in data/speech_settings.tres).

## Groesste Breite des Kastens (Pixel), danach wird umgebrochen. Klein
## gehalten (seit v0.77), damit die Blase moeglichst wenig vom Level
## verdeckt; dazu ist die Flaeche seit v0.87 leicht durchscheinend.
const MAX_WIDTH := 140.0
const FONT_SIZE := 10
## Beiplaudereien ("dismiss_on_move") verschwinden, sobald die Figur laeuft
## oder springt, aber fruehestens nach dieser Zeit (Sekunden).
const DISMISS_GRACE := 0.2
## Ab dieser Geschwindigkeit (Pixel pro Sekunde) gilt die Figur als bewegt.
const MOVE_SPEED := 20.0
# Farben aus der Palette.
const COLOR_FILL := Color("ffffff")
const COLOR_EDGE := Color("2e222f")

var _time_left := 0.0
var _panel: PanelContainer
var _dismiss_on_move := false
var _age := 0.0
## Mindestzeit vor dem Verschwinden beim Laufen (Sekunden); Standard
## DISMISS_GRACE, der Respawn-Spruch setzt sie hoeher.
var dismiss_grace := DISMISS_GRACE


## Einstellungen (Lesezeit), gemeinsam mit den Spruechen des Professors.
const SETTINGS := preload("res://data/speech_settings.tres")


## Laesst "speaker" den Text mit dieser Kennung sagen. "height" = Abstand der
## Blasenspitze ueber dem Node der Figur (beim Professor ueber dem Kopf).
## Eine vorherige Blase derselben Figur verschwindet.
static func say(speaker: Node2D, text_id: String, height := 64.0) -> SpeechBubble:
	return say_text(speaker, GameTexts.get_text("speech", text_id), height)


## Wie say(), aber mit fertigem Text (z. B. Spruch mit Klon-Nummer).
## "dismiss_on_move": Blase verschwindet, sobald die Figur laeuft oder
## springt (fuer Sprueche nebenbei, damit sie das Springen nicht stoeren).
static func say_text(speaker: Node2D, text: String, height := 64.0, dismiss_on_move := false) -> SpeechBubble:
	for child in speaker.get_children():
		if child is SpeechBubble:
			child.queue_free()
	var bubble := SpeechBubble.new()
	bubble._build(text, height)
	bubble._dismiss_on_move = dismiss_on_move
	speaker.add_child(bubble)
	bubble._chatter(clampi(text.length() / 12, 2, 6))
	return bubble


## Kurzes Plappern beim Erscheinen (einige Silben).
func _chatter(syllables: int) -> void:
	for i in syllables:
		if not is_inside_tree():
			return
		Sound.play("speech_blip")
		await get_tree().create_timer(0.07, false).timeout


## Hat die Figur gerade eine Sprechblase?
static func is_speaking(speaker: Node) -> bool:
	for child in speaker.get_children():
		if child is SpeechBubble and not child.is_queued_for_deletion():
			return true
	return false


## Text der Blase (fuer Tests).
func get_text() -> String:
	return (_panel.get_child(0) as Label).text


func _build(text: String, height: float) -> void:
	z_index = 50
	_time_left = SETTINGS.bubble_base_time + SETTINGS.bubble_time_per_char * text.length()
	position = Vector2(0, -height)
	# Der Kasten selbst ist unsichtbar (nur 3 px Platz um den Text, der Rand
	# liegt darin); Flaeche, Rand und Spitze zeichnet _draw(), damit die
	# halbtransparente Flaeche nirgends ueber dem Rand liegt.
	_panel = PanelContainer.new()
	var style := StyleBoxEmpty.new()
	style.set_content_margin_all(3)
	_panel.add_theme_stylebox_override("panel", style)
	_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_color_override("font_color", COLOR_EDGE)
	label.add_theme_font_size_override("font_size", FONT_SIZE)
	var font := ThemeDB.fallback_font
	var natural := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x
	label.custom_minimum_size.x = minf(ceilf(natural) + 1.0, MAX_WIDTH)
	_panel.add_child(label)
	add_child(_panel)
	_panel.resized.connect(_place_panel)
	_place_panel()


## Kasten mittig ueber der Spitze ausrichten, aber im sichtbaren Bild
## halten (steht die Figur am Rand, rutscht der Kasten zur Mitte; die Spitze
## zeigt weiter auf die Figur).
func _place_panel() -> void:
	var x := -floorf(_panel.size.x * 0.5)
	if is_inside_tree():
		var view := get_viewport().get_canvas_transform().affine_inverse() * get_viewport().get_visible_rect()
		var margin := 4.0
		var left := view.position.x + margin - global_position.x
		var right := view.end.x - margin - global_position.x - _panel.size.x
		x = clampf(x, minf(left, right), maxf(left, right))
		# Die Spitze muss unter dem Kasten bleiben.
		x = clampf(x, -_panel.size.x + 8.0, -8.0)
	_panel.position = Vector2(roundf(x), -_panel.size.y - 5.0)
	queue_redraw()


func _process(delta: float) -> void:
	_time_left -= delta
	_age += delta
	_place_panel()
	if _time_left <= 0.0 or (_dismiss_on_move and _age >= dismiss_grace and is_speaker_moving(get_parent())):
		queue_free()


## Laeuft, springt oder faellt die Figur gerade?
static func is_speaker_moving(speaker: Node) -> bool:
	var body := speaker as CharacterBody2D
	if body == null:
		return false
	return body.velocity.length() > MOVE_SPEED or not body.is_on_floor()


## Flaechenfarbe mit der eingestellten Deckkraft.
static func fill_color() -> Color:
	return Color(COLOR_FILL, SETTINGS.bubble_fill_alpha)


func _draw() -> void:
	# Kasten (Text liegt als Kind darueber) und Spitze nach unten zur Figur.
	# Jedes Pixel wird nur einmal gezeichnet: Die halbtransparente Flaeche
	# liegt nie ueber dem Rand. Die Spitze unterbricht den unteren Rand.
	var fill := fill_color()
	var r := Rect2(_panel.position, _panel.size)
	var bottom := r.end.y - 1.0
	draw_rect(Rect2(r.position + Vector2.ONE, r.size - Vector2(2, 2)), fill)
	draw_rect(Rect2(r.position, Vector2(r.size.x, 1)), COLOR_EDGE)
	draw_rect(Rect2(r.position.x, r.position.y + 1, 1, r.size.y - 2), COLOR_EDGE)
	draw_rect(Rect2(r.end.x - 1, r.position.y + 1, 1, r.size.y - 2), COLOR_EDGE)
	draw_rect(Rect2(r.position.x, bottom, maxf(0.0, -6.0 - r.position.x), 1), COLOR_EDGE)
	draw_rect(Rect2(7, bottom, maxf(0.0, r.end.x - 7.0), 1), COLOR_EDGE)
	for i in 6:
		var half := 5 - i
		var y := bottom + i
		if half > 0:
			draw_rect(Rect2(-half - 1, y, 1, 1), COLOR_EDGE)
			draw_rect(Rect2(-half, y, half * 2 + 1, 1), fill)
			draw_rect(Rect2(half + 1, y, 1, 1), COLOR_EDGE)
		else:
			draw_rect(Rect2(-1, y, 3, 1), COLOR_EDGE)
