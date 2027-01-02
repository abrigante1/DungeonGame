extends Node

@onready var pressure_plate: PressurePlate = $"../PressurePlate";
@onready var obelisk: Obelisk = $"../Obelisk";

func _ready() -> void:
	pressure_plate.activated.connect(obelisk.activate);
	pressure_plate.deactivated.connect(obelisk.deactivate);