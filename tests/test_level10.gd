extends SceneTree
# Automatischer Test: Level 10, der Laser geht nur aus, wenn beide Raketen
# gleichzeitig die Trefferflaechen treffen, und nach 10 s wieder an (v0.89).
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func wait(seconds: float) -> void:
	for i in roundi(seconds * 60.0): await physics_frame


func _initialize() -> void:
	await process_frame
	root.get_node("SaveGame").test_mode = true
	change_scene_to_file("res://scenes/levels/level_10.tscn")
	while current_scene == null or not current_scene.is_in_group("level"): await process_frame
	var level := current_scene
	# Werfer weg, damit nur die Treffer des Tests zaehlen.
	for n in ["ProjectileLauncher", "ProjectileLauncher2"]:
		level.get_node(n).queue_free()
	var laser = level.get_node("DeadlyLaser")
	var a = level.get_node("ImpactSwitch")
	var b = level.get_node("ImpactSwitch2")
	var gate = level.get_node("SyncGate")
	check("Gleichzeitig-Schalter verbunden", gate.sources.has(a) and gate.sources.has(b) and gate.targets.has(laser))
	await wait(4.0)
	check("Laser dauerhaft an (kein Takt)", laser.is_on())
	a.on_projectile_hit()
	await wait(0.2)
	check("Ein Treffer allein: Laser bleibt an", laser.is_on())
	await wait(1.0)
	b.on_projectile_hit()
	await wait(0.2)
	check("Zwei Treffer nacheinander (1,2 s): Laser bleibt an", laser.is_on())
	await wait(1.0)
	a.on_projectile_hit()
	await wait(0.1)
	b.on_projectile_hit()
	await wait(0.2)
	check("Beide gleichzeitig: Laser aus", not laser.is_on() and laser.get_state() == 0)
	await wait(9.0)
	check("Nach 9 s noch aus", laser.get_state() == 0)
	await wait(1.6)
	check("Nach 10 s wieder an", laser.is_on(), str(laser.get_state()))
	a.on_projectile_hit()
	b.on_projectile_hit()
	await wait(0.2)
	check("Klappt auch ein zweites Mal", not laser.is_on())

	# Tuer: verschwindet beim Oeffnen oben in der Wand, frei fuer die Raketen.
	var door = level.get_node("Door")
	door.activate()
	await wait(1.5)
	var top: float = door.position.y - 40.0
	var bottom: float = door.position.y + 40.0
	var lanes_top := 312.0 - 16.0
	check("Offene Tuer liegt ueber beiden Raketenbahnen", bottom <= lanes_top, "Tuer %d..%d, Bahnen ab %d" % [top, bottom, lanes_top])
	var pocket = level.get_node("DoorPocket")
	var pocket_rect := Rect2(pocket.position, Vector2(pocket.size_tiles) * 16.0)
	check("Offene Tuer steckt in der Wand", pocket_rect.encloses(Rect2(door.position - Vector2(8, 40), Vector2(16, 80))), str(pocket_rect))
	check("Wand reicht nicht in die Raketenbahnen", pocket_rect.end.y <= lanes_top)
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
