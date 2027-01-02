class_name Obelisk
extends Node2D

var is_active: bool = false;

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D;

signal activated;
signal deactivated;

func _on_active() -> void:
	animated_sprite.play("active")

func activate() -> void:
	if not is_active:
		is_active = true;
		animated_sprite.play("rising");
		animated_sprite.animation_finished.connect(_on_active, CONNECT_ONE_SHOT);
		activated.emit();
				
func deactivate() -> void:
	if is_active:
		is_active = false;
		animated_sprite.animation_finished.disconnect(_on_active);
		animated_sprite.play_backwards("rising");
		deactivated.emit();
		