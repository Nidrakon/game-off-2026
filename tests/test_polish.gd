extends SceneTree
# Automatischer Test: Feinschliff v0.84 (Review-Massnahmen).
# - Zeitstufe auch per waagrechtem Mausrad (Browser) und Tasten W/S, Pfeile.
# - Etagenanzeige beim Levelwechsel mit Klonen des geschafften Levels.
# - Respawn-Spruch kommt sofort und bleibt beim Losrennen kurz stehen.
# - Level 3 und 4 ohne Warnstreifen auf der Rueckwand.
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func wait(seconds: float) -> void:
	for i in roundi(seconds * 60.0): await physics_frame


func wheel(index: MouseButton) -> InputEventMouseButton:
	var e := InputEventMouseButton.new()
	e.button_index = index
	e.pressed = true
	return e


func key(code: Key) -> InputEventKey:
	var e := InputEventKey.new()
	e.physical_keycode = code
	e.pressed = true
	return e


func load_level(path: String) -> Node:
	var old = current_scene
	change_scene_to_file(path)
	await process_frame
	while current_scene == null or current_scene == old or not current_scene.is_in_group("level"): await process_frame
	return current_scene


func stripe_count(level: Node) -> int:
	var wall := level.get_node("BackWall") as TileMapLayer
	var n := 0
	for cell in wall.get_used_cells():
		var c := wall.get_cell_atlas_coords(cell)
		if c.x % 4 == 3 and c.y == 1: n += 1
	return n


func _initialize() -> void:
	await process_frame
	var save = root.get_node("SaveGame")
	save.test_mode = true

	# Zeitstufe: Mausrad, waagrechtes Mausrad, Tasten
	check("Rad hoch = schneller", TimeShifterPanel.stage_step(wheel(MOUSE_BUTTON_WHEEL_UP)) == 1)
	check("Rad runter = langsamer", TimeShifterPanel.stage_step(wheel(MOUSE_BUTTON_WHEEL_DOWN)) == -1)
	check("Rad links (Browser: Shift + Rad hoch) = schneller", TimeShifterPanel.stage_step(wheel(MOUSE_BUTTON_WHEEL_LEFT)) == 1)
	check("Rad rechts (Browser: Shift + Rad runter) = langsamer", TimeShifterPanel.stage_step(wheel(MOUSE_BUTTON_WHEEL_RIGHT)) == -1)
	check("W und Pfeil hoch = schneller", TimeShifterPanel.stage_step(key(KEY_W)) == 1 and TimeShifterPanel.stage_step(key(KEY_UP)) == 1)
	check("S und Pfeil runter = langsamer", TimeShifterPanel.stage_step(key(KEY_S)) == -1 and TimeShifterPanel.stage_step(key(KEY_DOWN)) == -1)
	check("Andere Taste aendert nichts", TimeShifterPanel.stage_step(key(KEY_A)) == 0)

	# Etagen: erstes Level am tiefsten, letztes auf B1
	var flow = root.get_node("LevelFlow")
	var levels: Array = flow.get_levels()
	check("Erstes Level = tiefste Etage", FloorCard.floor_of(0, levels.size()) == levels.size())
	check("Letztes Level = B1", FloorCard.floor_of(levels.size() - 1, levels.size()) == 1)
	var card := FloorCard.new()
	card.setup(1, 2, 0)
	var lines := card.get_lines()
	check("Texte B1 ohne Klone", lines[0] == "B2 cleared. No clones needed!" and lines[1] == "FLOOR B1" and lines[2] == "Pizza: 1 floor up", str(lines))
	card.setup(5, 6, 3)
	lines = card.get_lines()
	check("Texte mit Klonen", lines[0] == "B6 cleared. Clones used: 3" and lines[2] == "Pizza: 5 floors up", str(lines))
	card.setup(9)
	check("Spielbeginn ohne 'cleared'", card.get_lines()[0] == "", str(card.get_lines()))
	card.free()

	# Klone je Level: zaehlen ab dem ersten Betreten, Neustart setzt nicht zurueck
	save.apply_data({})
	var level := await load_level(levels[1])
	check("Neues Level: 0 Klone", save.clones_this_level() == 0)
	save.register_death()
	save.register_death()
	level = await load_level(levels[1])
	check("Neustart nach Tod: Klone bleiben", save.clones_this_level() == 2, str(save.clones_this_level()))
	var data: Dictionary = save.get_data()
	save.apply_data(data)
	check("Klone je Level ueberstehen Laden", save.clones_this_level() == 2)

	# Respawn-Spruch: sofort da und bleibt beim Losrennen kurz stehen
	save.register_death()
	level = await load_level(levels[1])
	var p = level.get_node("Professor")
	await wait(0.6)
	var bubble: SpeechBubble = null
	for c in p.get_children():
		if c is SpeechBubble and not c.is_queued_for_deletion(): bubble = c
	check("Respawn-Spruch kommt sofort", bubble != null)
	Input.action_press("move_right")
	await wait(0.4)
	check("Bleibt beim Losrennen kurz stehen", is_instance_valid(bubble) and not bubble.is_queued_for_deletion())
	await wait(1.5)
	check("... und verschwindet danach", not is_instance_valid(bubble) or bubble.is_queued_for_deletion())
	Input.action_release("move_right")

	# Level 3 und 4: keine Warnstreifen auf der Rueckwand
	for path in ["res://scenes/levels/level_03.tscn", "res://scenes/levels/level_04.tscn"]:
		level = await load_level(path)
		check("Keine Warnstreifen: " + path.get_file(), stripe_count(level) == 0, str(stripe_count(level)))
	level = await load_level("res://scenes/levels/level_05.tscn")
	check("Andere Level behalten sie", stripe_count(level) > 0)

	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
