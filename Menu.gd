extends Node
@onready var start_btn := get_parent().get_node("Start")
@onready var level_select := get_parent().get_node("LevelSelect")
@onready var music := get_parent().get_node("Music")
var levels = ["Tag", "Nacht", "Nebel", "Baustelle"]
func _ready():
    for l in levels: level_select.add_item(l)
    start_btn.pressed.connect(_on_start)
func _on_start():
    var idx = level_select.get_selected()
    var level_name = levels[idx]
    ProjectSettings.set_setting("game/level_preset", level_name)
    get_tree().change_scene_to_file("res://Game.tscn")
