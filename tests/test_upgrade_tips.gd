extends SceneTree
# Automatischer Test: Nach einem Upgrade zeigt das Bedienfeld einen Hinweis
# auf das neue Steuerelement, bis es das erste Mal benutzt wurde (v0.86).
var fails := 0
func check(name: String, ok: bool, info := "") -> void:
	print(("PASS " if ok else "FAIL ") + name + "  (" + info + ")")
	if not ok: fails += 1


func frames(n: int) -> void:
	for i in n: await process_frame


func _initialize() -> void:
	await process_frame
	var save = root.get_node("SaveGame")
	save.test_mode = true
	save.apply_data({})
	var upgrades = root.get_node("Upgrades")
	upgrades.reset()
	change_scene_to_file("res://scenes/levels/level_04.tscn")
	await process_frame
	while current_scene == null or not current_scene.is_in_group("level"): await process_frame
	var level = current_scene
	var panel = level.get_node("TimeShifterPanel")
	var tips = panel.get_node("Controls/UpgradeTips")
	var bubble = level.get_node("Professor/TimeBubble")
	check("Level 4: Hinweis auf den Zeitregler offen", tips.get_pending() == ["upgrade_time_shifter"], str(tips.get_pending()))
	Input.action_press("time_shifter_panel")
	await frames(3)
	check("Bedienfeld offen, Hinweis sichtbar", panel.visible and tips.is_visible_in_tree())
	bubble.stage = 0
	await frames(2)
	check("Erste Nutzung (langsam): Hinweis weg", not ("upgrade_time_shifter" in tips.get_pending()), str(tips.get_pending()))
	check("Als erledigt im Spielstand", save.has_flag("tip_done_upgrade_time_shifter"))
	bubble.stage = 1
	Input.action_release("time_shifter_panel")
	await frames(3)
	# Radius: Aenderung bei geschlossenem Bedienfeld zaehlt nicht
	upgrades.unlock(0)
	await frames(2)
	check("Nach dem Radius-Upgrade: Hinweis auf den Drehknopf", "upgrade_radius" in tips.get_pending(), str(tips.get_pending()))
	bubble.radius = 60.0
	await frames(2)
	Input.action_press("time_shifter_panel")
	await frames(3)
	check("Aenderung ohne Bedienfeld zaehlt nicht", "upgrade_radius" in tips.get_pending())
	bubble.radius = 70.0
	await frames(2)
	check("Drehknopf benutzt: Hinweis weg", not ("upgrade_radius" in tips.get_pending()), str(tips.get_pending()))
	upgrades.unlock(1)
	await frames(2)
	bubble.stretch = Vector2(0.5, 0)
	await frames(2)
	check("Cursor benutzt: Form-Hinweis weg", not ("upgrade_shape" in tips.get_pending()), str(tips.get_pending()))
	Input.action_release("time_shifter_panel")
	await frames(2)
	upgrades.reset()
	save.apply_data({})
	DirAccess.remove_absolute("user://savegame_test.json")
	print("Fehler: %d" % fails)
	quit(1 if fails else 0)
