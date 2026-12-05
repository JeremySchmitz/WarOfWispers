extends Control

var positionScn = preload("res://Scenes/position.tscn")

@onready var wrapper: HBoxContainer = %HBoxContainer
@onready var nameLabel: Label = %LabelName

@export var country: CountryResource = null

func _ready() -> void:
	nameLabel.text = country.name
	addPosition(country.position1)
	addPosition(country.position2)
	addPosition(country.position3)
	addPosition(country.position4)
		
		
func addPosition(positionRsc:PositionResource):
	if positionRsc:
		var position: Position = positionScn.instantiate()
		position.role = positionRsc
		wrapper.add_child(position)
