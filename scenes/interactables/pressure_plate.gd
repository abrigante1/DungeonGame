class_name PressurePlate
extends Node2D

@export var is_pressed: bool = false;
@export var set_once: bool = false;

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D;
@onready var area_2d: Area2D = $Area2D;

var was_triggered: bool = false; 

signal activated;
signal deactivated;

func _ready() -> void:
	# Initialize Animation Data
	if is_pressed:
		animated_sprite.play("pressed");
	else:
		animated_sprite.play("unpressed");
		
	# Signal Connection
	area_2d.body_entered.connect(on_pressed);
	area_2d.body_exited.connect(on_unpressed);

	
func on_pressed(body: Node2D) -> void:
	if body is not Player:
		return;
		
	if not is_pressed:
		is_pressed = true;
		animated_sprite.play("pressing");
		activated.emit();

func on_unpressed(body: Node2D) -> void:
	if body is not Player:
		return;

	if is_pressed:
		is_pressed = false;
		animated_sprite.play_backwards("pressing");
		deactivated.emit();
		