extends Node3D


@export var battle: Node3D

# Load scenes to instantiate
var MainMenu : PackedScene = load("res://Scenes/UI/main_menu.tscn")
var Battle : PackedScene = load("res://Scenes/Battle/battle.tscn") 
var World : PackedScene = load("res://Scenes/World/world.tscn")


var player : Player


func _ready() -> void :
	
	Globals.audio_stream_player = $AudioStreamPlayer
	Globals.world_environment = $CanvasEnvironment.get_environment()
	
	# Connect to battle signal
	Globals.connect("entered_battle", _on_battle_entered)
	
	# Check for setting's files
	if FileAccess.file_exists("user://settings.tres") :
		
		SaveData.settings = ResourceLoader.load("user://settings.tres")
	
	# Set brightness and sound settings
	Globals.world_environment.adjustment_brightness = SaveData.settings.brightness
	
	Globals.audio_stream_player.volume_linear = SaveData.settings.master_sound
	
	add_child.call_deferred(MainMenu.instantiate())


# Called when battle is entered, to instiantiate the battle scene and save the player's current position
func _on_battle_entered() -> void :
	
	SaveData.player_data.position = player.position
	
	get_child(2).queue_free()
	
	add_child(Battle.instantiate())
	
	battle.in_battle = true


# Called when battle is won, to instiantiate the world scene, load the player's previous position and reset enemies
func _on_battle_won() -> void :
	
	get_child(2).queue_free()
	
	add_child.call_deferred(World.instantiate())
	
	player.position = SaveData.player_data.position
	
	Globals.reset_enemies()

# Need to add loosing conditions
func _on_battle_lost() -> void : 
	
	pass
