extends CanvasLayer
@onready var tip := $Panel/VBox/Tip
@onready var pause_rect := $PauseRect
@onready var subtitle := $Panel/VBox/Subtitle
func set_tip(t: String) -> void: tip.text = t
func set_pause(p: bool) -> void: pause_rect.visible = p
func set_subtitle(t: String) -> void: subtitle.text = t
