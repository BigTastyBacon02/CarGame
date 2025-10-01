extends CanvasLayer
@onready var score_label := $Score
@onready var quip_label := $Quip
@onready var left_btn := $Buttons/Left
@onready var right_btn := $Buttons/Right
@onready var boost_btn := $Buttons/Boost
@onready var pause_btn := $Buttons/Pause
func _ready():
    left_btn.pressed.connect(func(): Input.action_press("ui_left"); await get_tree().process_frame(); Input.action_release("ui_left"))
    right_btn.pressed.connect(func(): Input.action_press("ui_right"); await get_tree().process_frame(); Input.action_release("ui_right"))
    boost_btn.button_down.connect(func(): Input.action_press("boost"))
    boost_btn.button_up.connect(func(): Input.action_release("boost"))
    pause_btn.pressed.connect(_toggle_pause)
func set_score(s: int): score_label.text = "Score: %d" % s
func show_quip(t: String):
    quip_label.text = t
    await get_tree().create_timer(2.0).timeout
    if quip_label.text == t: quip_label.text = ""
func _toggle_pause(): get_tree().paused = not get_tree().paused
