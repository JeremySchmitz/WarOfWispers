extends BoxContainer
class_name Action

@onready var recieve: HBoxContainer = %container_recieve
@onready var requirement: HBoxContainer = %container_requirement
@onready var per: TextureRect = %per

@export var action: ActionResource


func _ready() -> void:
	if !action: return
	
	addTextures(action.type, action.count, recieve)
	
	if (action.subType != global_enums.SUB_TYPES.FIXED &&
		action.subType != global_enums.SUB_TYPES.NONE): 
		addTextures(action.subType, action.perCount, requirement, true)
		per.visible = true


func addRecieveTextures() -> void:
	var receieveTexture: Array[TextureRect] = []
	var textureRect = TextureRect.new()
	var texture

func addTextures(type, count: int, wrapper:HBoxContainer, subtype = false) -> void:
	var receieveTexture: Array[TextureRect] = []
	var textureRect = TextureRect.new()
	var texture
	
	if count == 0: count = 1
	
	if !subtype:
		match type:
			global_enums.ACTIONS.RALLY:
				texture = load('res://Assets/Sprites/banner.png')
			global_enums.ACTIONS.ATTACK:
				texture = load('res://Assets/Sprites/attack.png')
			global_enums.ACTIONS.DRAW:
				texture = load('res://Assets/Sprites/card.png')
			global_enums.ACTIONS.SWITCH:
				texture = load('res://Assets/Sprites/switch.png')
	else:
		match type:
			global_enums.SUB_TYPES.FIXED:
				texture = load('res://Assets/Sprites/banner.png')
			global_enums.SUB_TYPES.VILLAGE:
				texture = load('res://Assets/Sprites/village.png')
			global_enums.SUB_TYPES.TOWER:
				texture = load('res://Assets/Sprites/tower.png')
	
	textureRect.texture = texture
	for i in count:
		wrapper.add_child(textureRect.duplicate())
