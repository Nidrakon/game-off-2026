extends SceneTree
# Automatischer Test: Level 9 und 10, die Lichtschranke oeffnet die Tuer.
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func _initialize() -> void:
	await process_frame
	root.get_node("SaveGame").test_mode = true
	for path in ["res://scenes/levels/level_09.tscn", "res://scenes/levels/level_10.tscn"]:
		await check_level(path)
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)


func check_level(path: String) -> void:
	var old = current_scene
	change_scene_to_file(path)
	await process_frame
	while current_scene == null or current_scene == old or not current_scene.is_in_group("level"): await process_frame
	var n := path.get_file().get_basename() + ": "
	var door = current_scene.get_node("Door")
	var barrier = current_scene.get_node("LightBarrier")
	for i in 30: await physics_frame
	var closed: Vector2 = door.position
	check(n + "Lichtschranke ist mit der Tuer verbunden", barrier.targets.has(door))
	SignalSender.send(barrier.targets, barrier.action, barrier)
	for i in 60: await physics_frame
	check(n + "Tuer geht auf", door.position.distance_to(closed) > 40.0, "%s -> %s" % [closed, door.position])
	# Der Weg dreht sich mit der Tuer (v0.89): gedreht nach rechts, sonst nach oben.
	var expected: Vector2 = door.travel.rotated(door.rotation)
	check(n + "Tuer oeffnet in ihre gedrehte Richtung", (door.position - closed).dot(expected) > 0.9 * expected.length_squared(), "%s, erwartet %s" % [door.position - closed, expected])
	if path.ends_with("level_09.tscn"):
		check(n + "Gedrehte Tuer gleitet nach rechts", door.position.x - closed.x > 40.0 and absf(door.position.y - closed.y) < 1.0)
	SignalSender.send(barrier.targets, barrier.action, barrier)
	for i in 60: await physics_frame
	check(n + "Zweites Durchqueren laesst sie offen", door.position.distance_to(closed) > 40.0)
