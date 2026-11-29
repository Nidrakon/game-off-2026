class_name TimeShifterPanel
extends CanvasLayer
## Bedienfeld des Time Shifters ("Kupplung", Doku 2.2/2.3).
## Solange Shift gehalten wird, ist das Bedienfeld sichtbar und das Spiel
## pausiert. Laeuft auch waehrend der Pause (process_mode = Always).


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	# Hinweise auf neue Steuerelemente nach einem Upgrade (seit v0.86).
	var controls := get_node_or_null("Controls")
	if controls:
		var tips := UpgradeTips.new()
		tips.name = "UpgradeTips"
		controls.add_child(tips)
	_set_open(false)


func _process(_delta: float) -> void:
	# Nicht, solange das Spielmenue (Esc) offen ist.
	var pause_menu := get_node_or_null("/root/PauseMenu")
	var want_open: bool = Input.is_action_pressed("time_shifter_panel") and not (pause_menu and pause_menu.is_open) and is_unlocked()
	if want_open != visible:
		_set_open(want_open)


## Ist der Time Shifter schon eingebaut (Upgrade TIME_SHIFTER, Level 3)?
## Vorher oeffnet Shift nichts. Ohne Autoload (Tests) immer.
func is_unlocked() -> bool:
	var upgrades := get_node_or_null("/root/Upgrades")
	return upgrades == null or upgrades.has(TimeShifterUpgrades.Upgrade.TIME_SHIFTER)


func _input(event: InputEvent) -> void:
	# Mausrad bei gehaltener Shift-Taste (Bedienfeld offen): hoch = eine Stufe
	# schneller, runter = eine Stufe langsamer. Wirkt ueberall im Fenster.
	if not visible:
		return
	var step := stage_step(event)
	if step == 0:
		return
	var bubble := get_tree().get_first_node_in_group(TimeBubble.GROUP) as TimeBubble
	if bubble:
		# Stufen: 0 = langsam, 1 = normal, 2 = schnell; am Ende bleibt sie stehen.
		bubble.stage = clampi(bubble.stage + step, TimeBubble.Stage.SLOW, TimeBubble.Stage.FAST) as TimeBubble.Stage
	get_viewport().set_input_as_handled()


## Welche Stufenaenderung loest dieses Ereignis aus? +1 = schneller,
## -1 = langsamer, 0 = keine. (seit v0.84)
## - Mausrad hoch/runter.
## - Mausrad waagrecht: Browser melden Shift + Mausrad oft als waagrechtes
##   Scrollen (hoch = links, runter = rechts).
## - Tasten fuer Touchpads: W / Pfeil hoch = schneller, S / Pfeil runter =
##   langsamer (physische Tasten, gleiche Lage auf jeder Tastatur).
static func stage_step(event: InputEvent) -> int:
	var button := event as InputEventMouseButton
	if button and button.pressed:
		match button.button_index:
			MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_LEFT:
				return 1
			MOUSE_BUTTON_WHEEL_DOWN, MOUSE_BUTTON_WHEEL_RIGHT:
				return -1
		return 0
	var key := event as InputEventKey
	if key and key.pressed and not key.echo:
		match key.physical_keycode:
			KEY_W, KEY_UP:
				return 1
			KEY_S, KEY_DOWN:
				return -1
	return 0


func _notification(what: int) -> void:
	# Fenster verliert den Fokus (z. B. Alt+Tab mit gehaltener Shift-Taste):
	# Bedienfeld schliessen, damit das Spiel nicht pausiert haengen bleibt.
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT and visible:
		_set_open(false)


func _set_open(open: bool) -> void:
	if open != visible:
		Sound.play("panel_open" if open else "panel_close")
	visible = open
	get_tree().paused = open
	Sound.set_music_muffled(open)
