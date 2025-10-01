extends CharacterBody3D
const LANES = [-2.5, 0.0, 2.5]
var lane := 1
var speed := 20.0
var base_speed := 20.0
var boost := 0.0
var boost_max := 100.0
var boosting := false
func _ready():
    position = Vector3(LANES[lane], 0.5, 0)
func _physics_process(delta):
    speed = lerp(speed, base_speed + (boosting ? 20.0 : 0.0), 2.0*delta)
    if Input.is_action_just_pressed("ui_left"):
        lane = max(0, lane-1); _haptics(20)
    if Input.is_action_just_pressed("ui_right"):
        lane = min(2, lane+1); _haptics(20)
    boosting = Input.is_action_pressed("boost") and boost > 0.0
    if boosting:
        boost = max(0.0, boost - 25.0*delta)
        if int(Time.get_ticks_msec()/150)%2==0: _haptics(5)
    else:
        boost = min(boost_max, boost + 10.0*delta)
    var target_x = LANES[lane]
    global_position.x = lerp(global_position.x, target_x, 10.0*delta)
func _haptics(ms: int):
    if OS.has_feature("mobile"): OS.vibrate_ms(ms)
