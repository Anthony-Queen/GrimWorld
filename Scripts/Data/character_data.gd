extends Resource

class_name CharacterData

# Sprite
@export var character_sprite : Texture2D

# Character's stats
@export var max_health : float = 100
@export var health : float = 100
@export var max_mana : float = 100
@export var mana : float = 100
@export var max_exp : float = 100
@export var current_exp : float = 0

@export var damage : float = 50
@export var speed : int = 100

# Character's levels2ndCharacter
@export var resistance : float = 1
@export var attack : float = 1
@export var wisdom : float = 1
@export var luck : float = 1


# Character's skills 
@export var attacks : Array[String] = ["Slash", "Cut"]
@export var spells : Array[String] = ["Burn", "Fireball"]
