extends SceneTree
# Automatischer Test: Einschlag-Effekt der Rakete (seit v0.88).
# Trifft eine Rakete ein Hindernis, fliegen Funken (DustPuff.burst) an der
# Trefferstelle vom Hindernis weg.
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func _initialize() -> void:
	await process_frame
	root.get_node("SaveGame").test_mode = true
	# Effekt direkt: Richtung folgt der Normalen, nur Palettenfarben.
	var holder := Node2D.new()
	root.add_child(holder)
	var puff := DustPuff.burst(holder, Vector2(100, 50), Vector2.LEFT, 12)
	var away := true
	var sparks := 0
	for p in puff._parts:
		if p.vel.x >= 0.0: away = false
		if p.color in DustPuff.BURST_SPARKS: sparks += 1
	check("12 Teilchen", puff._parts.size() == 12)
	check("Fliegen vom Hindernis weg", away)
	check("Funken und Rauch gemischt", sparks > 0 and sparks < 12, str(sparks))
	holder.free()

	# Im Level: eine Rakete schlaegt ein und hinterlaesst den Effekt.
	change_scene_to_file("res://scenes/levels/level_02.tscn")
	while current_scene == null or not current_scene.is_in_group("level"): await process_frame
	var found := false
	for i in 60 * 15:
		await physics_frame
		for c in current_scene.find_children("*", "Node2D", true, false):
			if c is DustPuff:
				for p in c._parts:
					if p.color in DustPuff.BURST_SPARKS: found = true
		if found: break
	check("Rakete hinterlaesst Einschlag im Level", found)
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
