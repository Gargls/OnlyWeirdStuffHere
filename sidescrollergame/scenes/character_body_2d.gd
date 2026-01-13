class_name Player
extends CharacterBody2D

signal invul_ended


##------------ Grappling Hook Module
@onready var grappling_hook: GrapplingHook = $grappling_hook
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
##------------ Health
@export var life: int = 3
@export var max_life: int = 10
##------------Player_Stats
@export var speed:float = 300.0
@export var jump_velocity = -400.0

@export var acceleration:float = 0.2
@export var deceleration:float = 0.2
var weight:float = 0.1
##------------Invul_Timer
@onready var inv_timer: Timer = $Inv_Timer
@export var Invul_time: float = 1.5
var invul_flicker: bool = false
@onready var flicker_timer: Timer = $flicker_timer
@export var flicker_time:float = 0.1
@onready var mat = sprite_2d.material as ShaderMaterial
##------------HUD
@onready var hud: HUD = $Camera2D/HUD
##------------HurtStop
@onready var camera: Camera2D = $Camera2D
var time:float = 0

var double_jumped:bool = false

func _ready() -> void:
	hurtstop(true)
	PlayerStats.max_health = max_life
	PlayerStats.health = life
	PlayerStats.speed = speed
	PlayerStats.invul_time = Invul_time
	for child in get_children():
		if child.is_in_group("debug_heart"):
			child.queue_free()
	hud.setup_hearts(max_life)

func _physics_process(delta: float) -> void:

	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if is_on_floor() or grappling_hook.launched:
		double_jumped = false
	# Handle jump.
	
	if Input.is_action_just_pressed("jump") and (is_on_floor() || grappling_hook.launched || !double_jumped):
		velocity.y = jump_velocity
		grappling_hook.release()
		if !is_on_floor():
			double_jumped = true
			
	var direction := Input.get_axis("left", "right")
	
	if direction:
		velocity.x = lerp(velocity.x, speed * direction, acceleration)
		if velocity.x > 0: sprite_2d.play("walk"); sprite_2d.flip_h = false
		else: sprite_2d.play("walk"); sprite_2d.flip_h = true
		
	elif is_on_floor() == true:
		velocity.x = lerp(velocity.x, 0.0, deceleration)
		sprite_2d.play("idle")
	else:
		velocity.x = lerp(velocity.x, 0.0, deceleration * weight)
		
	#
	if velocity.y != 0:
		sprite_2d.play("jump")
	
	
	
	move_and_slide()

func start_flicker(duration: float) -> void:
	invul_flicker = true
	flicker_timer.start()
	await get_tree().create_timer(duration).timeout
	flicker_timer.stop()
	visible = true
	invul_flicker = false

func on_hurt(global_position, damage:int=1):
	if inv_timer.is_stopped():
		life -= damage
		grappling_hook.release()
		inv_timer.start(PlayerStats.invul_time)
		hud.update_hearts(life)
		mat.set_shader_parameter("is_flickering", true)
		apply_knockback(global_position)
		hurtstop()
		if life <= 0:
			get_tree().reload_current_scene()
	else:
		pass

func on_heal(amount:int=1):
	life += amount
	hud.update_hearts(life)

func _on_inv_timer_timeout() -> void:
	mat.set_shader_parameter("is_flickering", false)
	print("End_Timer")
	emit_signal("invul_ended")


func _on_flicker_timer_timeout() -> void:
	visible = not visible
	
func apply_knockback(from_position: Vector2, strength: float = 300.0, up_force:float= -1) -> void:
	var direction = (global_position - from_position).normalized()
	direction.y = up_force
	velocity = direction * strength

func hurtstop(end:bool=false):
	var slowdown_factor: float = 0.05
	var duration: float = 0.3
	var zoom_factor = 1.3
	var _default_zoom = camera.zoom
	var cam = camera
	var tw = camera.create_tween()
	if !end:

		
		tw.tween_property(cam, "zoom", Vector2(zoom_factor, zoom_factor), duration * 0.05).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
		# Zoom back out
		tw.tween_property(cam, "zoom", _default_zoom, duration * 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN).set_delay(duration * 0.05)
		Engine.time_scale = slowdown_factor
		var timer = get_tree().create_timer(duration * slowdown_factor)
		await timer.timeout
		Engine.time_scale = 1.0
	else:
		tw.tween_property(cam, "zoom", _default_zoom, duration * 0.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN).set_delay(duration * 0.05)
		Engine.time_scale = slowdown_factor
		var timer = get_tree().create_timer(duration * slowdown_factor)
		await timer.timeout
		Engine.time_scale = 1.0


	
	
func key_pickup():
	PlayerStats.keys += 1
	spawn_orbiting_key()
	
	
func spawn_orbiting_key():
	var key_orb = preload("res://scenes/collectibles/key_orb.tscn").instantiate()
	add_child(key_orb)
	key_orb.global_position = self.global_position
	key_orb.start_orbit(self)
