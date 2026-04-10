# simple node that turns input into movement, or moves towards a mouse position

extends Node

@export var speed: int = 600
@export var mouse_enabled: bool = true
@export var use_physics: bool = false

var input: Vector2
var target: Vector2
var using_mouse: bool = false

@onready var parent = get_parent()

func _physics_process(delta: float) -> void:
	if not using_mouse:
		if use_physics:
			parent.move_parent_physics(input * speed * delta)
		else:
			parent.move_parent(input * speed * delta)
	else:
		if use_physics:
			parent.move_parent_physics_toward(target, speed * delta)
		else:
			parent.move_parent_toward(target, speed * delta)

func _ready() -> void:
	parent.move.connect(_on_move)
	parent.move_to.connect(_on_move_to)

func _on_move(direction: Vector2) -> void:
	input = direction
	if direction != Vector2.ZERO:
		using_mouse = false

func _on_move_to(mouse_pos: Vector2) -> void:
	if mouse_enabled:
		target = mouse_pos
		using_mouse = true
