extends Node
@export var spawn_z_start := -50.0
@export var spawn_rate := 1.2
@export var speed := 20.0
var timer := 0.0
var rng := RandomNumberGenerator.new()
var score := 0
var quips := []
var game_over := false
func _ready():
    rng.randomize()
    quips = load("res://quip_lines.json").data
func _process(delta):
    if game_over: return
    timer -= delta
    if timer <= 0.0:
        timer = spawn_rate
        _spawn_ai()
    _scroll_road(delta)
    _check_passes()
func _spawn_ai():
    var lanes = [-2.5, 0, 2.5]
    var lane = lanes[rng.randi_range(0,2)]
    var m := MeshInstance3D.new()
    m.mesh = BoxMesh.new()
    m.transform.origin = Vector3(lane, 0.5, spawn_z_start)
    m.name = "ECar_%d" % randi()
    var col := CollisionShape3D.new()
    col.shape = BoxShape3D.new()
    var body := CharacterBody3D.new()
    body.add_child(m); body.add_child(col)
    body.set_script(load("res://ai_car.gd"))
    get_parent().add_child(body)
func _scroll_road(delta):
    for c in get_tree().get_nodes_in_group("traffic"):
        c.translate(Vector3(0, 0, speed*delta))
        if c.global_position.z > 10: c.queue_free()
func _check_passes():
    var player := get_parent().get_node("Player")
    for c in get_tree().get_nodes_in_group("traffic"):
        if c.global_position.z > player.global_position.z and not c.has_meta("counted"):
            c.set_meta("counted", true)
            score += 1
            _quip()
            var hud = get_parent().get_node("HUD")
            hud.call("set_score", score)
func _quip():
    if quips.size() == 0: return
    var q = quips[rng.randi_range(0, quips.size()-1)]
    get_parent().get_node("HUD").call("show_quip", q)
