extends Control

@onready var health_fill: TextureProgressBar = $HealthBar/Fill

var _signals_connected := false

func _enter_tree() -> void:
	if _signals_connected:
		return
	if EventSystem and EventSystem.PLA_health_updated:
		EventSystem.PLA_health_updated.connect(_on_health_updated)
	_signals_connected = true

func _on_health_updated(max_health: float, current_health: float) -> void:
	if not health_fill:
		return
	health_fill.max_value = max_health
	health_fill.value = current_health
