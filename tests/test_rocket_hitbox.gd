extends SceneTree
# Automatischer Test: Waagrechte Rakete ist nur an der Spitze toedlich, nicht
# am Heck (Wunsch des Nutzers, v0.86). Senkrechte Raketen bleiben rundum
# toedlich.
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


var _died := false


func run_into(dir: float, from_front: bool) -> bool:
	var old = current_scene
	change_scene_to_file("res://scenes/levels/level_base.tscn")
	await process_frame
	while current_scene == null or current_scene == old or not current_scene.is_in_group("level"): await process_frame
	var level = current_scene
	var p = level.get_node("Professor")
	_died = false
	p.died.connect(func(): _died = true)
	for i in 20: await physics_frame
	var rocket = load("res://scenes/objects/projectile.tscn").instantiate()
	rocket.speed = 0.0
	rocket.direction = dir
	rocket.position = Vector2(480, 480)
	level.add_child(rocket)
	# Spitze zeigt in Flugrichtung; von dort bzw. vom Heck heranlaufen.
	var side := dir if from_front else -dir
	p.global_position = Vector2(480 + side * 70, 496)
	for i in 10: await physics_frame
	var action := "move_left" if side > 0 else "move_right"
	Input.action_press(action)
	for i in 60: await physics_frame
	Input.action_release(action)
	return _died


func _initialize() -> void:
	await process_frame
	root.get_node("SaveGame").test_mode = true
	for dir in [1.0, -1.0]:
		var name := "nach rechts" if dir > 0 else "nach links"
		check("Rakete %s: Heck harmlos" % name, not await run_into(dir, false))
		await create_timer(1.0).timeout
		check("Rakete %s: Spitze toedlich" % name, await run_into(dir, true))
		await create_timer(1.0).timeout
	var v = load("res://scenes/objects/projectile.tscn").instantiate()
	v.rotation = PI / 2
	current_scene.add_child(v)
	await physics_frame
	var vs: Vector2 = (v.get_node("SideHazard/Collision").shape as RectangleShape2D).size
	check("Senkrechte Rakete rundum toedlich", vs.x > 64 and vs.y > 32, str(vs))
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
