extends BoxContainer
class_name Position
var actionScn = preload('res://Scenes/action.tscn')

@onready var wrapper: VBoxContainer = %VBoxContainer
@onready var color: ColorRect = %ColorRect

@export var role: PositionResource

var playerloyalty: global_enums.PLAYER_LOYALTIES:
	set(value):
		playerloyalty = value
		color.color = global_enums.PLAYER_COLORS[value]
var filled = false

func _ready() -> void:
	addAction(role.action1)
	addAction(role.action2)

func addAction(action: ActionResource):
	if (action):
		var actionNode: Action = actionScn.instantiate()
		actionNode.action = action
		wrapper.add_child(actionNode)
