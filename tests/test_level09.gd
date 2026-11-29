extends SceneTree
# Automatischer Test: Level 9, die Lichtschranke oeffnet die Tuer.
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func _initialize() -> void:
	await process_frame
	root.get_node("SaveGame").test_mode = true
	change_scene_to_file("res://scenes/levels/level_09.tscn")
	await process_frame
	while current_scene == null or not current_scene.is_in_group("level"): await process_frame
	var door = current_scene.get_node("Door")
	var barrier = current_scene.get_node("LightBarrier")
	for i in 30: await physics_frame
	var closed: Vector2 = door.position
	check("Lichtschranke ist mit der Tuer verbunden", barrier.targets.has(door))
	SignalSender.send(barrier.targets, barrier.action, barrier)
	for i in 60: await physics_frame
	check("Tuer geht auf", door.position.distance_to(closed) > 40.0, "%s -> %s" % [closed, door.position])
	SignalSender.send(barrier.targets, barrier.action, barrier)
	for i in 60: await physics_frame
	check("Zweites Durchqueren laesst sie offen", door.position.distance_to(closed) > 40.0)
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
