extends PanelContainer

@export var battle: Node3D

@export var offset : Vector2
@export var camera_3d : Camera3D
@export var skill_box: PanelContainer


# Change position to current turn's character
func _on_visibility_changed() -> void :
	
	disable_buttons(false)
	
	if battle.char_attacking.class_name_ == "Character" :
		get_parent().position = camera_3d.unproject_position(battle.char_attacking.position) + offset
		
	await fade_in_left_right()


# Attack or Spells pressed 
func _on_attack_spell_pressed(source: BaseButton) -> void:
	
	skill_box.fade_in_left_right()
	skill_box.set_texts(str(source.name))
	disable_buttons(true)


# Defend button
func _on_defend_button_up() -> void :
	
	battle.char_attacking.defend()
	
	disable_buttons(true)


# Use item button
func _on_item_button_up() -> void :
	
	disable_buttons(true)


# Spare enemy button
func _on_spare_button_up() -> void :
	
	disable_buttons(true)


# Run away button
func _on_run_button_up() -> void :
	
	battle.char_attacking.run()
	
	disable_buttons(true)


# Toggle buttons state
func disable_buttons(state : bool) -> void :
	
	for i in get_child(0).get_children() :
		
		i.disabled = state


# Tween in 
func fade_in_left_right() :
	
	var t1 = get_tree().create_tween()
	var t2 = get_tree().create_tween()
	
	t1.tween_property(self, "size", Vector2(225, 0), 0.3)
	t2.tween_property(self, "modulate", Color(1.0, 1.0, 1.0), 0.3)
	
	await t2.finished


# Tween out
func fade_out_right_left() :
	
	if skill_box.visible :
		
		await skill_box.fade_out_right_left()
	
	var t1 = get_tree().create_tween()
	var t2 = get_tree().create_tween()
	
	t1.tween_property(self, "size", Vector2(0, 0), 0.3)
	t2.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.3)
	
	await t2.finished
	self.visible = false
