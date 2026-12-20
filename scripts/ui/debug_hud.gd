extends CanvasLayer

@onready var status_label: Label = $Status

func _ready() -> void:
	var player := get_tree().get_first_node_in_group("player") as PlayerController
	if player:
		player.camera_mode_changed.connect(_on_camera_mode_changed)
		_on_camera_mode_changed(player.get_camera_mode_name())

func _on_camera_mode_changed(mode_name: String) -> void:
	status_label.text = "EVERYDAY LIFE SIMULATOR\n%s\nWASD Déplacer  •  Souris Regarder\nShift Courir  •  Espace Sauter  •  V Caméra\nÉchap Libérer la souris" % mode_name
