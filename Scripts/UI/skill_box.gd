extends Control

@export var battle: Node3D

@export var back_button : Button
@export var action_box : Control

var attack_or_spell : String 

func set_texts(node_name : String) -> void :
	
	attack_or_spell = node_name
	
	var attacks_spells : Variant = SaveData.player_data.get("character" + str(battle.char_attacking.get_index()) + "_data").get(node_name)
	
	var n : int = 0
	
	for i in self.get_child(0).get_children() :
		
		if attacks_spells.size() > n :
			
			var attack_spell_resource : Resource = ResourceLoader.load("res://AttacksResources/" + node_name + "/" + attacks_spells[n] + ".tres")
			
			i.disabled = false
			i.flat = false
			i.text = "   " + attacks_spells[n]
			i.get_child(1).text = "(" + str(attack_spell_resource.type) + ")"
			i.get_child(1).add_theme_color_override("font_color", back_button.get_theme_color("font_color"))
		
		else :
			
			i.disabled = true
			i.flat = true
		
		n += 1


# Tween in and take action chosen
func fade_in_left_right() :
	
	self.visible = true
	back_button.visible = true
	back_button.disabled = false
	
	var t1 = get_tree().create_tween()
	var t2 = get_tree().create_tween()
	
	t1.tween_property(self, "size", Vector2(400, 180), 0.25)
	t1.set_parallel()
	t1.tween_property(back_button, "size", Vector2(96, 53), 0.25)
	
	t2.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.25)
	t2.set_parallel()
	t2.tween_property(back_button, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.25)
	
	await t2.finished


# Tween out
func fade_out_right_left() :
	
	action_box.disable_buttons(false)
	
	var t1 = get_tree().create_tween()
	var t2 = get_tree().create_tween()
	
	t1.tween_property(self, "size", Vector2(0, 0), 0.25)
	t1.set_parallel()
	t1.tween_property(back_button, "size", Vector2(0, 0), 0.25)
	
	t2.tween_property(self, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.30)
	t2.set_parallel()
	t2.tween_property(back_button, "modulate", Color(1.0, 1.0, 1.0, 0.0), 0.30)
	
	await t2.finished
	self.visible = false
	back_button.visible = false


func _on_attack_or_spell_chosen(source: BaseButton) -> void :
	
	var attack_res : String = source.text.erase(0,3)
	
	battle.char_attacking.choose_enemy(attack_or_spell, attack_res)
	
	for i in self.get_child(0).get_children() :
		
		i.disabled = true
		
		i.get_child(1).add_theme_color_override("font_color", back_button.get_theme_color("font_disabled_color"))
	
	back_button.disabled = true
